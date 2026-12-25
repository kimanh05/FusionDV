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
li x13, 0xe811a1a1f07c7a73
li x14, 0xd58518265acc0213
li x15, 0xb8758d2c2965ac6e
li x16, 0x4b555030315d661
li x17, 0x2ecb9a4e91cdf2b0
li x18, 0xaf3940e8afc3348f
li x19, 0xa57a4740db1293f9
li x20, 0x202e8664e01890c1
li x8, 0x4875364386094bed
fmv.d.x f13, x8
li x8, 0xcbe2fbbd6940c8dc
fmv.d.x f14, x8
li x8, 0xc96439e5f7c0bdc0
fmv.d.x f15, x8
li x8, 0x96305cd341c9e6d4
fmv.d.x f16, x8
li x8, 0xfcffec1a872422f
fmv.d.x f17, x8
li x8, 0xa8d6d5d4ed2c784f
fmv.d.x f18, x8
li x8, 0xb0b777a5325e288c
fmv.d.x f19, x8
li x8, 0x70cfb4a948f39dca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58c75e30bc02fb52
sd x10, 0(x9)
li x10, 0x3e97bc91fe1aa429
sd x10, 8(x9)
li x10, 0x649b05b1d6a731a3
sd x10, 16(x9)
li x10, 0xecc7f885e4226b7
sd x10, 24(x9)
li x10, 0x73acb9a154b0dd9
sd x10, 32(x9)
li x10, 0x7f059cfeea0fbcfc
sd x10, 40(x9)
li x10, 0x6acb54000ba21c2a
sd x10, 48(x9)
li x10, 0x4eb4a4ce9a6616a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x19, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f13, f18, f18, f15, rtz
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 48
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x20, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x16, x15
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x19, 1598
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x19, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
c.lui x17, 0x1a
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 17
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x16, x20, -65
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x15, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x17
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x17, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x13, 4
csrrsi x13, dscratch0, 31
li x8, 2415919070
li x18, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x13
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 2(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 13(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x18, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmsub.s f20, f19, f19, f16, rne
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x17, -1104
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x15, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x13, x16, 39
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x17, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x18
fmaxm.d f20, f18, f15
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -199
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x18, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
and x15, x18, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x16, 1162
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 44
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, -1014
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x16, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x20
li x8, 2415919063
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x19, (x8)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 7(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f17, f17, f17
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x11)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
fence.i
fltq.d x19, f13, f16
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x14, 16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x19, x16, (x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f15, f14, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence io, rw
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x20, x17, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 55
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x11)
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x15, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x13, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x20, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
fli.d f14, 0x1.0p-3
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 2
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x16, (x12)
flt.d x17, f15, f15
csrrs x14, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 0(x12)
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x19, fflags, x0
c.lui x20, 0xffffb
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x20, 77
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x20, 21
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x16, 1761
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 22
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fmaxm.d f15, f13, f15
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x20, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x17, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x16, x19, 33
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919062
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x16, (x10)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 10(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x13, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x17, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f14, f16, f17
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x13, (x9)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
c.lui x19, 0x2
li x13, 0 # SDModel boundary_value: integer boundary operand
and x19, x13, x19
fli.s f14, 0x1.0p-8
csrrs x20, fflags, x0
fnmadd.s f13, f13, f14, f14, rmm
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 11(x11)
fli.d f15, 0.3125
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 36
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x20
fence.i
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x16, 8
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x14
fdiv.s f17, f18, f18, dyn
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x18, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x14, f19, f20
csrrs x15, fflags, x0
fli.s f16, 0x1.0p-16
csrrs x20, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x18, 1968
li x20, -5618080016063425436
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x20
fli.s f17, 0.4375
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x13
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 12(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x19, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 21
fli.s f18, 16.0
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8517367224875973676 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6952706706374525156 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -1886
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x14, x18, -906
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 8
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x19
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 26
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 1(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f14, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x14, f13, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x13, fflags, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x16, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
fmul.d f15, f19, f19, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x16, x18
li x10, 2415919051
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x16, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x18
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x18, x18, -444
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x19
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 4(x12)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919049
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x14, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 0(x9)
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
or x13, x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x16, x13
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 6(x12)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x14, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x13, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x16, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 7(x11)
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 7
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 2(x10)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x15
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f19, f17, f17, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x18
li x10, 2415919045
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rmm
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
c.nop
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x18, (x12)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x16, x13
li x13, -3218943014189309269
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x18, x20
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 0(x12)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x18, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f16, f20, f15
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 3(x12)
csrrs x13, fflags, x0
fminm.s f13, f16, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -354
lui x19, 356352
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 763322847 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x14, f14, f19
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 10
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x14
c.ebreak
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 0
li x11, 2415919041
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x18, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x15, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x20, x18, x15
li x11, 2415919050
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x19, (x11)
fmaxm.d f15, f16, f15
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x13, fflags, x0
c.li x19, 29
fminm.s f15, f16, f16
csrrs x19, fflags, x0
fnmsub.d f19, f16, f19, f19, rtz
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x20, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 55
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x13, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x14
c.lui x16, 0x15
csrrwi x17, fflags, 4
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x17
li x10, 2415919067
li x16, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x14, (x10)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
c.li x17, 29
li x12, 2415919039
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -18
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x18, x17, -503
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f15, 8.0
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f13, f17
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x14, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x16
fli.d f20, 1.25
csrrs x18, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 5(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, -1629
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x13
fence.tso
fmaxm.d f17, f13, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919048
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x14, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x14
fsgnjx.s f19, f18, f18
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x17, fflags, x0
c.li x14, 20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x20
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x15, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x20, 110
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x16, -1351
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x9)
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x13
fmaxm.d f17, f13, f15
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 7(x12)
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 4(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
lui x15, 172032
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x16
fltq.s x17, f19, f15
csrrs x14, fflags, x0
fnmadd.s f20, f17, f19, f19, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 281429207 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3323662711 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x15, 218
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 23
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x18, f16, f14
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rne
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x13, x18, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 11(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3130453408 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3564094215 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x19
lui x13, 339968
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 37
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rtz
csrrs x15, fflags, x0
c.lui x14, 0x1e
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x16, x15, -2005
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x14, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x19, 0xfffe3
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rtz
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x19, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 18
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x16, x13, 54
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x18
fleq.s x20, f14, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x16, x19, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5935313346194154830 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 488702238853288047 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x15, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
lui x17, 225280
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x18, x15
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x14, x20, x20
fsgnjx.s f15, f16, f16
csrrs x16, fflags, x0
li x12, 2415919033
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2038388887594277728
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, dpc, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x18, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f20, f14, f14, dyn
csrrs x13, fflags, x0
li x17, -7036447693910299396
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, dpc, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919062
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x17, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x16, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
and x20, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fleq.s x13, f19, f15
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x13
fmaxm.d f14, f20, f19
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x15, x20, x16
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x20, (x8)
li x10, 2415919049
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x18, 728
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x17, -48
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 3(x8)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x19, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x14
fli.d f15, 4.0
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f14, f15, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f18, f14, f14, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f19, f19
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 8(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x20, x13, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 15
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x20, x19, 503
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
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