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
li x13, 0xf284c5bbb65e41e4
li x14, 0x3e340d6ad8e0b3eb
li x15, 0x849726c739c9f2b5
li x16, 0x41149b9a126c320
li x17, 0x7d8b8405d05eee27
li x18, 0xa7c03fff932de8a7
li x19, 0xfe8866b4b059c382
li x20, 0xc9f51c6a8ef43a24
li x8, 0x21aba01811895cc7
fmv.d.x f13, x8
li x8, 0xacc7bac06d5674fb
fmv.d.x f14, x8
li x8, 0xf3af9d9be1702d1c
fmv.d.x f15, x8
li x8, 0x5c073ef91bd4df75
fmv.d.x f16, x8
li x8, 0x74e06e822b2a27ff
fmv.d.x f17, x8
li x8, 0x19e42de3e1bf135a
fmv.d.x f18, x8
li x8, 0xdaeaa5dc277f29ba
fmv.d.x f19, x8
li x8, 0x7055de667c738699
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f3d608ce1e40a5e
sd x10, 0(x9)
li x10, 0xe04ea122e180b4c0
sd x10, 8(x9)
li x10, 0x6ad848eb95f7d37c
sd x10, 16(x9)
li x10, 0x28eb1b39989c2e6c
sd x10, 24(x9)
li x10, 0x6516f3a4de2252e3
sd x10, 32(x9)
li x10, 0xfcf635776cd97578
sd x10, 40(x9)
li x10, 0xc3267b76d5ba8ed8
sd x10, 48(x9)
li x10, 0x254054b5296d4a46
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bset x15, x14, x13
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 5
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 10(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 15(x12)
fsgnjn.s f17, f17, f13
csrrs x20, fflags, x0
fle.s x17, f20, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2858796516835029086 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6642388934292526835 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x17
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x8)
csrrs x15, fflags, x0
fmaxm.s f17, f20, f13
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x13, fflags, x0
fleq.d x13, f13, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 256.0
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 8(x12)
csrrs x13, fflags, x0
fence.tso
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x14, 0x18
fminm.d f19, f20, f15
csrrs x13, fflags, x0
sltu x14, x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x17
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 2(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x19, 9
fmaxm.s f13, f20, f16
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x19, fflags, x0
fcvt.l.s x17, f20, dyn
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x19, x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x15, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -29
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x18, (x11)
rem x20, x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 19
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x19, x14
li x8, 2415919056
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x19, (x8)
fminm.s f20, f19, f15
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x15, x19, (x12)
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 12(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x17, 0x4
fcvt.l.s x16, f18, rmm
csrrs x17, fflags, x0
fence i, ow
li x11, 2415919063
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x13, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x17, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -162
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x19, (x9)
li x10, 2415919038
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x18, (x10)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x18, 30
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x20, -1465
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpopw x18, x20
fmv.x.d x20, f14
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x8)
csrrs x18, fflags, x0
binv x17, x18, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x17, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x15, x16, -68
fsgnj.s f14, f13, f20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7162865749020796810 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6822881491154387613 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x13
c.ebreak
fleq.s x14, f18, f14
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x20, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
lui x15, 536576
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x20, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
c.lui x20, 0xfffe7
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f17, f13, f20
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 27
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x13, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 11
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 14(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x16, x17, 1
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
fminm.d f18, f13, f14
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 13
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 4(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x17, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x17, x19
li x10, 2415919032
amoxor.w.aq x15, x17, (x10)
li x2, 2415919049
c.sdsp x16, 0(sp)
addiw x13, x13, 2028
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 37
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x11)
fence o, io
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f14, f13, f13
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 8(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rdn
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 5
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rne
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 7
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1496
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 3(x10)
li x10, 2415919070
lhu x19, 12(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f17, f13, f20, f14, rup
csrrs x16, fflags, x0
fmv.d.x f15, x16
csrrs x18, fflags, x0
orc.b x19, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 49
li x8, 2415919035
amoxor.d.rl x14, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x20, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
c.li x15, 9
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x20, -776
fcvt.lu.d x17, f16, rup
csrrs x19, fflags, x0
and x13, x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 0(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x16, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x13, x13
fmul.s f16, f20, f19, rmm
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x19
minu x13, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x18
minu x19, x17, x19
clzw x20, x20
clz x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x20, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x15
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 57
li x10, 2415919064
amoswap.w.rl x16, x13, (x10)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x18
divuw x13, x15, x19
fleq.d x18, f16, f14
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x20, x13
li x12, 2415919035
amomax.d.aq x13, x16, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x18
fltq.s x18, f19, f16
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rmm
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x16, (x12)
sll x16, x19, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x10, 2415919052
amoswap.d.rl x20, x19, (x10)
sh2add.uw x17, x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f14, f14, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x15, (x11)
mulhu x20, x14, x13
zext.h x17, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
lui x18, 704512
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x14, (x12)
fli.s f18, 1.0
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x18, x15, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f17, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
zext.h x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x14, 0xfffee
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 63
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
clzw x20, x17
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x13
srlw x16, x20, x14
fminm.d f19, f14, f14
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x14
add x17, x16, x14
c.addiw x17, -19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x14, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x16, (x9)
fcvt.s.lu f17, x20, rdn
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 22
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x19, x14
fminm.d f13, f17, f17
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x17, x15, x19
fdiv.d f15, f19, f18, dyn
csrrs x17, fflags, x0
sh1add.uw x20, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x16, x19, x20
fli.s f19, 0x1.0p-7
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x16, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
feq.d x14, f14, f13
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x14, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x20
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x14, (x11)
li x2, 2415919044
c.swsp x15, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltiu x13, x18, -1930
fcvt.s.lu f17, x13, rtz
csrrs x13, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x14, x14
li x8, 2415919069
amoand.w.aq x13, x17, (x8)
fmul.s f18, f19, f16, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rmm
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 12(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x15
fence ior, iorw
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x16, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x14, (x8)
fnmsub.s f16, f17, f19, f14, rne
csrrs x14, fflags, x0
bset x14, x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 6
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x14, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 12
c.srai x14, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x15, (x11)
fmax.s f13, f14, f17
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x20, (x12)
xori x15, x13, -342
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x17, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
binvi x13, x15, 7
fleq.d x19, f16, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x19, -1405
divw x13, x20, x19
fcvt.wu.s x19, f20, rne
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x19, x20
li x9, 2415919068
amomin.d x16, x15, (x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x18, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x20, 1236
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 11(x11)
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 4
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x20, x16
csrrwi x19, fcsr, 7
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x12)
fnmadd.d f17, f16, f15, f15, rup
csrrs x16, fflags, x0
fsub.d f14, f20, f16, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f19, f19
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f19, f14
csrrs x18, fflags, x0
c.subw x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rdn
csrrs x15, fflags, x0
fence.tso
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x15
bclr x19, x17, x16
addi x15, x18, -331
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x8)
fmaxm.s f20, f18, f20
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919068
amoor.w.rl x19, x19, (x10)
fcvt.l.d x17, f13, rdn
csrrs x14, fflags, x0
li x8, 2415919065
sh x20, 15(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919048
fsd f16, 16(x8)
csrrs x14, fflags, x0
fsub.s f20, f15, f14, rdn
csrrs x16, fflags, x0
addi x19, x17, 968
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x13, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x20, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -5887140482876952968
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, dpc, x14
fcvt.d.l f18, x19, dyn
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x16, (x10)
c.lui x15, 0xffff9
rem x13, x16, x20
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 12(x12)
csrrs x15, fflags, x0
fmaxm.d f20, f13, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x15, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x15, f15, f19
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1758310926 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4225044060 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
mulhu x14, x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 9(x9)
fcvt.d.lu f19, x20, rne
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
fcvt.lu.d x18, f20, dyn
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
zext.h x16, x14
c.add x20, x14
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919055
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x14, (x9)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x19
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -1
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x13, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x19, -1031
flt.s x15, f16, f14
csrrs x14, fflags, x0
c.and x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f20, f20, f20, rne
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 27
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f17, f15, f15
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
fcvt.l.d x19, f17, dyn
csrrs x13, fflags, x0
sh1add.uw x13, x13, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x13, x20, x15
fle.s x17, f18, f16
csrrs x19, fflags, x0
li x10, 2415919033
lw x16, 14(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x13, x19, 1572
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x11, 2415919059
fsw f15, 11(x11)
csrrs x14, fflags, x0
fmin.s f13, f14, f14
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x20, x16, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x20, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f17, f17, f14, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x18, x13
c.ebreak
li x2, 2415919038
c.lwsp x16, 0(sp)
fmadd.s f20, f20, f17, f17, rdn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x14, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x16, x17
fcvt.d.lu f13, x19, rne
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x20, -272
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 2(x9)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 10(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x17
divuw x15, x20, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x18
li x10, 2415919043
lw x18, 5(x10)
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x16
fadd.s f13, f19, f19, dyn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x16, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 8(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f15, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x15, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x19, f16, f16
csrrs x13, fflags, x0
li x8, 2415919037
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x13, (x8)
sraw x14, x16, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x14, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x20, fflags, x0
csrrsi x15, dcsr, 4
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, -5
fmaxm.s f19, f19, f14
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
fdiv.s f14, f14, f17, dyn
csrrs x17, fflags, x0
fcvt.w.s x16, f13, rdn
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, rdn
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x20, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, dyn
csrrs x20, fflags, x0
fclass.d x20, f19
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x18, x16
xor x17, x17, x13
fmaxm.s f16, f17, f15
csrrs x16, fflags, x0
fsub.s f18, f17, f16, dyn
csrrs x20, fflags, x0
fdiv.s f13, f15, f14, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpopw x18, x14
divw x13, x19, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 29
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 16(x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
fminm.s f16, f13, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919069
li x16, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x16, (x10)
flt.s x13, f13, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x14, f17, f20
csrrs x19, fflags, x0
bseti x20, x15, 55
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
bclri x18, x17, 10
li x11, 2415919039
amoand.w.aq x15, x17, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x18, (x10)
li x2, 2415919046
c.sdsp x19, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fmsub.d f17, f13, f17, f14, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x14
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 14(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x20, (x11)
li x10, 2415919064
amomaxu.d.aq x13, x16, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x17, x17
c.andi x14, 28
fmv.w.x f20, x13
csrrs x13, fflags, x0
fminm.d f16, f18, f20
csrrs x14, fflags, x0
fmv.x.d x19, f13
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
add x19, x18, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x15, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 44
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x14, (x9)
sraiw x18, x17, 28
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 10(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x14, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f17, f16, f19, rdn
csrrs x16, fflags, x0
li x10, 2415919033
amoand.w.aqrl x17, x18, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x16, x16
fclass.d x20, f19
csrrs x19, fflags, x0
li x8, 2415919045
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x20, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
csrrsi x18, mcause, 24
fcvt.wu.d x16, f17, rtz
csrrs x14, fflags, x0
c.addi x14, -32
li x8, 2415919071
c.ld x15, 0(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x17, x13
fcvt.w.s x13, f18, dyn
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 5
li x16, 1 # SDModel boundary_value: integer boundary operand
add x16, x16, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x19, x17, 35
fclass.s x20, f18
csrrs x15, fflags, x0
fcvt.s.wu f17, x17, rmm
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919071
amoxor.d.aq x20, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f19, f15, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1812118298747794923 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 11(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x17
fclass.s x19, f14
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 9
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x16, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x20
fence iw, iow
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rmm
csrrs x17, fflags, x0
li x8, 2415919064
c.sd x14, 0(x8)
divw x17, x13, x18
li x10, 2415919062
fsd f17, 6(x10)
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x17, fflags, x0
max x19, x18, x14
sext.b x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f18, 1.5
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f18, f18, f15
csrrs x14, fflags, x0
sraw x19, x19, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x15
li x8, 2415919045
amoxor.w.rl x18, x13, (x8)
c.and x14, x14
ori x16, x14, 1973
csrrwi x17, dscratch1, 8
fle.s x17, f15, f20
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x15, x16, x20
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x15
sh2add x20, x18, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x17
fminm.d f14, f15, f14
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x19, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x14, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x17, x20, 18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -27
lui x19, 798720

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