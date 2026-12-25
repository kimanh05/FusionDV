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
li x13, 0x65b031373d6b769f
li x14, 0x804b3f24ae595ed7
li x15, 0xd0032e87ec55903e
li x16, 0x95751929ab557238
li x17, 0x1bf1557f46186f16
li x18, 0xfc8d870a1b147c5d
li x19, 0x92cde86228cc4590
li x20, 0xf96b92c562af172a
li x8, 0xb403fd58e8f3e91e
fmv.d.x f13, x8
li x8, 0xa242044a3d633a57
fmv.d.x f14, x8
li x8, 0x2d73f657e2b06b12
fmv.d.x f15, x8
li x8, 0x801361c775f362f2
fmv.d.x f16, x8
li x8, 0xf82a3dded068bb24
fmv.d.x f17, x8
li x8, 0x4fbc92bb3aa1c70e
fmv.d.x f18, x8
li x8, 0x84607c189cefc60c
fmv.d.x f19, x8
li x8, 0x3e3890eef306fa3b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3df25b173e715801
sd x10, 0(x9)
li x10, 0xfe665e982e10da8e
sd x10, 8(x9)
li x10, 0x2e92cb227dbe36fa
sd x10, 16(x9)
li x10, 0x9abdf8f600fc0407
sd x10, 24(x9)
li x10, 0x8b29ac7a4ffbcf84
sd x10, 32(x9)
li x10, 0x65aa60f0df07dd30
sd x10, 40(x9)
li x10, 0x5c482ae6ca9867d6
sd x10, 48(x9)
li x10, 0x1ad7f9c000f24127
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fleq.s x18, f17, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x15, x13, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x18, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
max x15, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x19, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 1703
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x18, f14, f16
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x15, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x17, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -31
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x20, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x13, x14
fmin.s f20, f19, f19
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x17, x14, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x13, (x11)
fleq.d x14, f19, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fltq.s x13, f14, f19
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x10)
fence.tso
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x12)
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x17, x16
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x18, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x13, x17, 60
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rtz
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 1(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x17, f15, f15
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rdn
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 13(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
max x19, x13, x15
fence orw, rw
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x16, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x18, (x9)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 7(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 43
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 9(x10)
fmaxm.d f14, f17, f14
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x18, f16, f13
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x15, fflags, x0
lui x16, 450560
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f13, f14, f14, f14, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x17, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x19, x20
fmsub.s f14, f14, f14, f16, rne
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 34
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x15, x13, 284
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -1642
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rtz
csrrs x16, fflags, x0
fadd.s f13, f17, f17, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x14, x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x13
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 2(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x19, x20, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x18, x17, x13
fltq.s x17, f20, f16
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x8)
li x8, 2415919032
li x20, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x17, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 10(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x19, -552
fli.d f20, 1.5
csrrs x19, fflags, x0
csrrwi x20, dscratch1, 5
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x16, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x17
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
or x20, x18, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 648
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x19, (x10)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 10(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x16, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -236
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 51
fmaxm.d f20, f17, f13
csrrs x20, fflags, x0
fleq.s x13, f18, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x17, 58
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x15, 62
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2302732766 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 760226285 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x13, x17, 5
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 26
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x13, 56
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x19
fminm.s f14, f19, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x15, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 17
li x10, 2415919057
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x16, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 0(x11)
fnmsub.s f19, f15, f16, f16, rup
csrrs x16, fflags, x0
csrrsi x18, cycle, 20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 6
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 21
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 8(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 1
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x18, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x18
fli.s f13, 3.0
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x20, -1088
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x17
fli.s f17, 1.25
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 55
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x14, (x9)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 7(x8)
c.nop
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 12(x12)
fadd.s f15, f18, f18, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
min x15, x16, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x13, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x20, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x14, f16, f15
csrrs x16, fflags, x0
fli.s f16, 0x1.0p-15
csrrs x16, fflags, x0
fence.i
li x11, 2415919070
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1400
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 25
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x13, x19, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x14, x13, 50
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 12
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f16, 0x1.0p-4
csrrs x15, fflags, x0
fadd.s f16, f18, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 57
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x17, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, dyn
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 4(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x18, x17, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -31
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 21
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x20, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3121277383 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f16, f20, f20
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x18, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x17
li x11, 2415919044
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8771239267019036841 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5507515310802560206 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 3(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x13, x17, 31
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 13(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x19, (x12)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x13, -678
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x18, -162
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x14, 48
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f20, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x18, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 26
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x18, x16, (x9)
fsgnjn.s f19, f13, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f14, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x18, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x19, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 13(x11)
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x17, x18, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x19, x19
li x12, 2415919035
li x18, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x13, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x15, 15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x13, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 52
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x18, x17
fmaxm.s f20, f17, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f19, f18
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 12
lui x15, 483328
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x20, 17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 17
fltq.d x19, f20, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.ebreak
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x18
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x8)
li x12, 2415919065
li x13, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f16, 3.0
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x13, 37
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x20, 54
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x15, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x20, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x18
csrrci x15, dscratch1, 13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f17, 0x1.0p-16
csrrs x16, fflags, x0
c.lui x19, 0xffff8
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f18, f19, f19
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x15, fflags, x0
fli.s f18, 1.5
csrrs x16, fflags, x0
fdiv.s f13, f18, f18, rmm
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 19
li x10, 2415919068
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x14, (x10)
fle.d x14, f13, f13
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919071
li x13, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x20, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919057
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x14, (x11)
fli.s f19, 0.5
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 13(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 11
li x10, 2415919036
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x18, (x10)
fli.d f17, inf
csrrs x16, fflags, x0
fminm.s f15, f13, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x16, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f13, 0x1.0p-16
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x16, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x14, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x14, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x15, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x14, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
fli.d f16, 32768.0
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f13, f16
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x12, 2415919040
li x19, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x18, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rne
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x13, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, dyn
csrrs x13, fflags, x0
csrrwi x15, dscratch0, 8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 15(x8)
fadd.d f14, f13, f13, rne
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x18, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 16(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x15, -134
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x18, x15, 6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
fltq.s x19, f18, f15
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x17, x18, -750
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x20, x15
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
and x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x20
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x13
fence w, iow
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x17, 901120
fence.i
fleq.s x14, f17, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x19, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x16
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 5(x11)
csrrs x13, fflags, x0
fence iw, iow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 12(x11)
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x16
li x9, 2415919063
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x14, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x16
lui x16, 618496
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x15
li x15, 8
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, fflags, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x14
fmaxm.d f15, f16, f18
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rtz
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 8(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x18, 24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 8(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x16, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rmm
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3822256806097733674 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -220944981716069120 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x13, x18, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x14, x15, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x20
fminm.s f13, f20, f18
csrrs x15, fflags, x0
c.ebreak
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x20, x19, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x15, x18
fmsub.d f20, f18, f20, f20, rdn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fence irw, iw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x10)
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x14, x14
li x12, 2415919050
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 17
fadd.s f20, f14, f14, dyn
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x15, (x9)
fltq.d x14, f13, f14
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -791
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x17, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rtz
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x18, (x10)
fleq.d x20, f13, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x15
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x14, x19
csrrsi x18, dscratch0, 10
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x18, x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x18
fleq.s x19, f19, f15
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x8)
fmin.s f19, f19, f19
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x19, x15
fence.i
c.ebreak
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x20, f20, f20
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x20, (x9)
fleq.s x17, f18, f13
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x19, x17
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 10(x11)
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x14, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -24
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x17
fminm.d f14, f20, f18
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence i, ir
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x13
csrrsi x15, dcsr, 27
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x15, (x10)
li x12, 2415919037
li x16, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x14, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 9
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x20
li x19, -6289797702188986145
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x19
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x19
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x13, -337
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x16, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x13
li x11, 2415919037
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x15, (x11)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x17, 608
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 42
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x20, x15, 140
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x9)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x18
fleq.d x16, f13, f16
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13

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