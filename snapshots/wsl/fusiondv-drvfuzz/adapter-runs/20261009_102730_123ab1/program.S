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
li x13, 0xac603da0725b7425
li x14, 0x9ea76693382c6c90
li x15, 0xd36f0591e14221d2
li x16, 0x562877204f03016e
li x17, 0x75786a3765bfea4c
li x18, 0x243959fa14630183
li x19, 0x72ba3f9ae15d0512
li x20, 0x13394b3d4b2eaab6
li x8, 0x152356c474c9a920
fmv.d.x f13, x8
li x8, 0x54e52ccdeafb7e5b
fmv.d.x f14, x8
li x8, 0xc5450cdf40aaa04f
fmv.d.x f15, x8
li x8, 0xf9ec284e9e1e7b84
fmv.d.x f16, x8
li x8, 0x4ca2cbcc9d74c5f4
fmv.d.x f17, x8
li x8, 0x3a241fe1f4f819e5
fmv.d.x f18, x8
li x8, 0xa0715d4132d99234
fmv.d.x f19, x8
li x8, 0x66f2ae7b7a3e35aa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x42dbbfde5180dacb
sd x10, 0(x9)
li x10, 0x4b27a24ba0897807
sd x10, 8(x9)
li x10, 0xe8ba830a559a0f18
sd x10, 16(x9)
li x10, 0x4f7d6610383770dc
sd x10, 24(x9)
li x10, 0x728d4ff7e166fead
sd x10, 32(x9)
li x10, 0xeac6ade222062c4c
sd x10, 40(x9)
li x10, 0x847df863401c2a9b
sd x10, 48(x9)
li x10, 0x68c08ea9dbf7e9fd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 8(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x17, x14, x17
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x12)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 636394430 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1035320661 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x13, 111
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x14, 1
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x17, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x13, 240
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 4(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x8)
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 6
fence.tso
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 14(x9)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x20, f13, f19
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x18, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 11
c.lui x13, 0xfffed
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f16, 256.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x20, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f13, f18, f13
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 7
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 14(x8)
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 12(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x15, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x20, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x15, 7
li x19, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x18, fflags, 20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x13
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x17, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 42
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 12
li x20, 3
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x19, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x17
fence.tso
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 34
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x18, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 8(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -1433
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x13, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x18, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x19, x15, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x19, 430080
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x14, x19, x20
fence ior, iorw
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x20, x18, 5
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x18, (x9)
fence.i
fli.d f16, 1.0
csrrs x20, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x20, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2067886708031082228 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3606694659933692590 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x14, x19
li x12, 2415919055
li x18, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x20, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x13, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 13
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
fence.i
fltq.s x16, f17, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x19, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x14, -1395
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 4(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
fsgnj.s f19, f16, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
li x10, 2415919034
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 20
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
add x13, x16, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 31
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
fmadd.d f16, f20, f16, f16, rmm
csrrs x13, fflags, x0
fltq.s x18, f14, f20
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 11(x11)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x19, fflags, x0
li x18, 1141410588
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
c.lui x13, 0x1a
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x16, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x16, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 1291
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f15, f18
csrrs x15, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 14(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x16
li x10, 2415919067
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x10)
li x9, 2415919056
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x14, (x9)
li x10, 2415919070
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x18, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x20, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x13, x20, 1822
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 7(x8)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3659617778 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x15, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 52
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
c.ebreak
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x14
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x11)
fence.i
c.li x16, -23
fsub.s f13, f15, f15, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x17
fltq.d x15, f18, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x15, x14
fltq.d x18, f18, f18
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x19, (x8)
fminm.d f14, f19, f16
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x13, x19, -1337
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6642365412067900368 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5689461914480143656 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f19, f16, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 53
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x13, (x11)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 6(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x18, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -1750
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 60
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x17, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x13, (x12)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, dyn
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 9
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x14, x17, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x17, (x12)
fsub.s f19, f15, f15, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence o, iorw
li x16, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
fmsub.s f13, f20, f18, f18, rmm
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x15
li x11, 2415919048
li x20, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x15, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 3
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 21
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 60
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x15, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x14, (x8)
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x20, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x19, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x12)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x12)
csrrs x16, fflags, x0
fnmadd.s f20, f16, f16, f14, rmm
csrrs x14, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 1(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x16, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 0(x11)
c.li x15, 6
lui x20, 905216
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x16, (x9)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 4(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x20
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 5(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x18, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -8290457518078328257
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch1, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
li x13, 7287046496464020288
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, dpc, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x16, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -2
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f17, f14, f14, dyn
csrrs x19, fflags, x0
fmaxm.d f17, f19, f15
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x18, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x18, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x19, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x13, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 23
li x8, 2415919037
li x17, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x14, (x8)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 14(x9)
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, dyn
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x20, 887
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x13, fflags, x0
fmaxm.s f13, f13, f17
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x15, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x17, x13, -255
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 60
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f17, f16, f16, f13, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 16(x9)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 25
fmaxm.d f19, f16, f15
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x16, x15, x13
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 7(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x19, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x15, 36
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x19, 1951
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 9(x11)
csrrs x16, fflags, x0
c.lui x17, 0xa
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, dyn
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -726
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x14, (x10)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 6(x11)
csrrs x13, fflags, x0
fmaxm.d f19, f19, f16
csrrs x13, fflags, x0
li x12, 2415919043
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x18, (x12)
li x12, 2415919043
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x19, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x16, x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x13, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 3(x12)
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x20, (x11)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 1(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 11
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x15, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
fli.d f16, min
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 16(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x14, x18, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x17, x14, -1443
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x16, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x18, x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x14, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x12, 2415919069
li x19, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x17, (x12)
fmax.d f15, f14, f14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 2(x12)
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x19, x20, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x19, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x15, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x18, x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fli.s f20, min
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x16, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x15, fflags, x0
fence ir, rw
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x17, -439
fltq.s x13, f17, f20
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x14, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x15, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x18, x16
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, time, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x19, (x8)
fli.d f14, -1.0
csrrs x19, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 9(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x19, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
fleq.s x14, f14, f18
csrrs x19, fflags, x0
fence orw, ir
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 41
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x14
fsgnjx.d f17, f14, f14
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 42
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 10(x12)
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x16, 1035
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 13
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 4(x9)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 1(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 3
fmaxm.s f17, f14, f15
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x19, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x19, x13
fminm.s f13, f13, f18
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x19, x15
fminm.d f16, f16, f14
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x15, -331
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
min x15, x17, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 5
li x17, 1448076469679054392
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x17
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x15
fence.i
fmaxm.d f20, f14, f18
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x10)
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x13, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x17
c.ebreak
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rne
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rup
csrrs x15, fflags, x0
li x10, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x17, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3397380048 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3180791599 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x17, (x12)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x17, x17, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x16, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x16, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x20, 52
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
fli.d f18, 256.0
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f15, f19, f13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x17, -1394
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x14, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 11(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x19, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
li x12, 2415919051
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x20, (x12)
csrrsi x19, dcsr, 1
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x17, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 273
fli.s f15, 0.625
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x13, 257
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x15, x15
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 11(x9)
csrrs x18, fflags, x0
fltq.s x14, f17, f18
csrrs x13, fflags, x0
fmaxm.s f15, f14, f16
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 39
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x13, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x17, x15, (x9)
c.ebreak
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x14, -6334800205092013530
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x14
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 2(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x13, 843
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x14, x16, -1305
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 52
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x20, x14
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x15, x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x19, 18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 2(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x17, x16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 10(x9)
fmaxm.d f16, f17, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x19, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rdn # Post data-sensitive cleanup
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