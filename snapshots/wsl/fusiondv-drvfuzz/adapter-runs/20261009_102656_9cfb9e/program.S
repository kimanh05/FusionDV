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
li x13, 0xe4eeae199661e477
li x14, 0xdf2ad090ff1c82a9
li x15, 0x379170cd11186c23
li x16, 0xf7bcbb0b482524b1
li x17, 0x197cf6426a02dc3
li x18, 0x7c8bbf3bcc631371
li x19, 0xece9d5674b702f5a
li x20, 0x93bdbe5177b00f1
li x8, 0x5349478fe6cbf2c9
fmv.d.x f13, x8
li x8, 0xb4960dfc774bc788
fmv.d.x f14, x8
li x8, 0x9517c8524c86adb5
fmv.d.x f15, x8
li x8, 0xbb5c63661cdf7d8b
fmv.d.x f16, x8
li x8, 0x17c14969eb6f86c8
fmv.d.x f17, x8
li x8, 0x86f52c78c85e86b7
fmv.d.x f18, x8
li x8, 0x11c2bc988583afed
fmv.d.x f19, x8
li x8, 0xcff9c8b6a571caa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x74d9f53bad76fe1d
sd x10, 0(x9)
li x10, 0x8c1f400573d84f76
sd x10, 8(x9)
li x10, 0xf0522532adc6a260
sd x10, 16(x9)
li x10, 0xaa06c8824c9fff1f
sd x10, 24(x9)
li x10, 0x852b06ea54f8d77c
sd x10, 32(x9)
li x10, 0x6374df9395bc03f5
sd x10, 40(x9)
li x10, 0x3916c1354b29cb0f
sd x10, 48(x9)
li x10, 0xad654b272b051213
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addiw x13, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 15(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x20
fnmsub.d f19, f20, f17, f15, dyn
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 14(x11)
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x15, x14, x15
li x12, 2415919047
lb x13, 14(x12)
mulh x18, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x15
fmsub.d f14, f13, f17, f15, rtz
csrrs x19, fflags, x0
li x12, 2415919038
flw f20, 15(x12)
csrrs x13, fflags, x0
divw x18, x19, x19
sext.b x20, x13
c.subw x13, x15
froundnx.s f19, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x15, (x10)
remw x17, x16, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 1439
li x2, 2415919061
c.sdsp x13, 0(sp)
li x12, 2415919048
amominu.w.rl x19, x13, (x12)
mulh x19, x14, x15
c.xor x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f13, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x15, 0
fmaxm.s f14, f17, f15
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 59
fence.i
fcvt.l.s x14, f19, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x13
c.xor x14, x15
fround.s f18, f14, rmm
csrrs x16, fflags, x0
fcvt.l.s x14, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 12(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x19, x13
li x10, 2415919037
lwu x16, 3(x10)
fence.i
and x20, x18, x16
fence ow, iow
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
fmaxm.d f20, f13, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919051
sh x19, 2(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x19
fsgnjn.d f20, f13, f20
csrrs x14, fflags, x0
fsgnjn.d f15, f19, f15
csrrs x19, fflags, x0
fmul.d f20, f15, f15, rmm
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 8(x12)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x16, (x12)
li x10, 2415919048
c.sd x14, 16(x10)
add x20, x15, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 51
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 3(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x19, (x10)
mulh x18, x18, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x19, x16
li x10, 2415919063
amomin.w.aqrl x20, x16, (x10)
fsgnj.s f18, f17, f20
csrrs x15, fflags, x0
fsgnj.s f19, f16, f20
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x16, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x18
fmax.s f15, f19, f20
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add x18, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 29
fcvt.w.s x15, f16, rne
csrrs x14, fflags, x0
fround.s f17, f16, dyn
csrrs x13, fflags, x0
fsgnj.s f19, f20, f18
csrrs x17, fflags, x0
fsgnjx.d f16, f15, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f13, x18
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x19, (x9)
ori x20, x19, 1337
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x11)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 3(x9)
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x14
fltq.d x14, f16, f19
csrrs x17, fflags, x0
bseti x19, x18, 50
fcvt.d.wu f15, x19
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f17, 128.0
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x12)
slliw x20, x19, 11
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x12, 2415919072
amomaxu.d.aq x16, x15, (x12)
remw x15, x19, x14
fmaxm.d f17, f18, f14
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.d.l f19, x17, rup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x15
mulhu x16, x14, x16
fle.d x13, f16, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f14, x14, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x15
fmaxm.d f19, f14, f15
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 10
li x8, 2415919065
lw x14, 4(x8)
li x2, 2415919067
c.ldsp x17, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x16, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x16, fflags, x0
fmv.x.w x13, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x14, x19, x18
fcvt.s.lu f19, x19, rtz
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x17, (x12)
fmadd.d f20, f16, f14, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x17, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x13
fence.i
li x9, 2415919052
lw x19, 14(x9)
bclr x18, x13, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
binvi x19, x16, 33
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x15, x15
li x10, 2415919062
amomin.w x14, x20, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -29
li x16, -925079190647677928
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x16
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 7(x11)
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 38
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919045
amoor.d.aq x13, x19, (x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919052
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x13, (x11)
binvi x13, x15, 11
flt.d x13, f16, f14
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x12, 2415919067
amomaxu.d.aq x17, x14, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x18, x17
slliw x17, x18, 3
fmax.d f17, f20, f19
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f14, x15, rup
csrrs x15, fflags, x0
li x10, 2415919071
flw f18, 7(x10)
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
slli.uw x13, x20, 38
fcvt.d.s f19, f17
csrrs x13, fflags, x0
c.mv x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x19, (x10)
sub x17, x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x18
fence.tso
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x16, f20, f17
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x20, x16, -2016
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x13
li x9, 2415919068
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x15, (x9)
fmaxm.d f13, f15, f19
csrrs x13, fflags, x0
c.lui x19, 0xfffe4
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 59
c.and x15, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x12, 2415919043
amoxor.w x20, x18, (x12)
fsgnj.d f16, f16, f16
csrrs x19, fflags, x0
cpopw x14, x19
maxu x20, x18, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, rtz
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x20, f14
csrrs x19, fflags, x0
li x8, 2415919035
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x13, (x8)
sext.b x17, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
minu x15, x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x10, 2415919032
lw x14, 15(x10)
fence irw, i
addw x16, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x13, 55
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x16, x15
sltu x13, x18, x19
sext.h x15, x14
sraw x14, x20, x14
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x12)
fltq.d x14, f17, f13
csrrs x15, fflags, x0
sh2add.uw x13, x19, x19
zext.h x19, x13
sh3add x14, x17, x20
fence.i
sra x17, x20, x15
li x9, 2415919064
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x20, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
clz x19, x15
fcvt.d.s f15, f20
csrrs x16, fflags, x0
addw x16, x16, x18
li x10, 2415919064
sw x13, 0(x10)
li x10, 2415919057
fld f16, 6(x10)
csrrs x14, fflags, x0
li x12, 2415919048
amoadd.d.rl x18, x19, (x12)
fmax.s f14, f14, f19
csrrs x15, fflags, x0
li x8, 2415919054
amomaxu.w x13, x17, (x8)
srl x14, x16, x17
c.addw x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x20, f20, rmm
csrrs x20, fflags, x0
li x11, 2415919063
flw f20, 5(x11)
csrrs x20, fflags, x0
fltq.d x18, f20, f15
csrrs x16, fflags, x0
zext.h x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
fence.tso
c.nop
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x19, fflags, x0
fsqrt.s f20, f14, rtz
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x15, -737
fcvt.s.w f17, x18, rne
csrrs x17, fflags, x0
fcvt.s.d f19, f18, rdn
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x17, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x13, x13
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 4
csrrs x14, frm, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x13, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f13, f14, f14, dyn
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 4(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x11, 2415919040
lb x18, 13(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rtz
csrrs x20, fflags, x0
fle.d x19, f19, f15
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x13
fnmadd.d f18, f20, f15, f19, dyn
csrrs x19, fflags, x0
fmaxm.d f17, f14, f13
csrrs x14, fflags, x0
fadd.d f16, f15, f18, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f18, x17, rne
csrrs x16, fflags, x0
fmsub.s f14, f20, f14, f15, rtz
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
div x20, x19, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x20, (x12)
li x9, 2415919055
amoadd.d x13, x18, (x9)
feq.s x18, f17, f13
csrrs x15, fflags, x0
srl x15, x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x16, (x10)
li x12, 2415919034
lb x15, 1(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919062
amoand.w.aqrl x13, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x14
li x8, 2415919049
lw x14, 16(x8)
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x9, 2415919047
sd x20, 6(x9)
fle.s x18, f16, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x9)
fmul.d f15, f15, f20, rup
csrrs x14, fflags, x0
li x10, 2415919040
lbu x18, 6(x10)
c.xor x15, x14
fclass.d x13, f19
csrrs x18, fflags, x0
fsqrt.s f14, f16, rdn
csrrs x15, fflags, x0
sext.b x18, x20
fnmadd.d f17, f18, f18, f20, dyn
csrrs x17, fflags, x0
li x12, 2415919039
amoor.d x20, x19, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x17
fence.i
sllw x18, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x17, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x15, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
fcvt.d.lu f19, x16, rup
csrrs x20, fflags, x0
sraw x18, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x20, f18, f17
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
addiw x18, x13, 1563
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rmm
csrrs x16, fflags, x0
bext x19, x13, x15
sh1add x19, x14, x17
fle.d x16, f14, f20
csrrs x13, fflags, x0
li x11, 2415919053
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x17, (x11)
fclass.d x19, f16
csrrs x14, fflags, x0
csrrci x17, cycle, 13
remu x20, x13, x19
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 16(x12)
li x11, 2415919051
lw x14, 16(x11)
sltu x18, x14, x19
c.xor x14, x14
addi x13, x19, 1228
li x10, 2415919054
lb x16, 9(x10)
sraiw x15, x19, 8
li x9, 2415919061
amoor.d.aq x15, x17, (x9)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x13, (x10)
fmul.s f19, f16, f19, rtz
csrrs x17, fflags, x0
c.nop
bclri x18, x18, 50
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 9(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919053
c.lwsp x18, 0(sp)
divuw x20, x19, x13
fmv.d.x f13, x17
csrrs x15, fflags, x0
fsgnjn.d f14, f13, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f20, f13, f13
csrrs x20, fflags, x0
fdiv.s f15, f13, f19, rup
csrrs x20, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 1(x12)
rem x14, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919049
sw x19, 10(x10)
fcvt.l.d x20, f15, rne
csrrs x19, fflags, x0
fcvt.s.w f13, x14, rne
csrrs x15, fflags, x0
fclass.s x18, f18
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x14, (x10)
fleq.d x13, f18, f18
csrrs x17, fflags, x0
li x2, 2415919050
c.ldsp x18, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x14, x20
clz x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x18, x16, 4
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x17, f20, f20
csrrs x20, fflags, x0
c.and x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x20
li x17, 4140903588965126752
csrrw x16, dpc, x17
fcvt.lu.d x20, f19, rne
csrrs x13, fflags, x0
li x2, 2415919070
c.sdsp x14, 0(sp)
fcvt.s.wu f18, x19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f15, f15, f15
csrrs x16, fflags, x0
fsub.s f18, f18, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919052
amoxor.w x17, x19, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
add x18, x14, x16
mulh x18, x18, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 19
rem x20, x19, x17
fmv.w.x f15, x20
csrrs x14, fflags, x0
fcvt.wu.s x14, f15, dyn
csrrs x13, fflags, x0
c.li x17, -32
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x16, 8
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 6(x8)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x16, (x11)
c.addiw x13, 24
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x13, (x12)
srli x16, x15, 35
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 16(x12)
fsub.d f20, f14, f20, rmm
csrrs x13, fflags, x0
ori x14, x17, -90
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 16(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x14
or x13, x18, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bext x16, x17, x17
fcvt.s.d f19, f13, dyn
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 7
fmaxm.s f17, f20, f16
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmul.s f18, f16, f20, dyn
csrrs x17, fflags, x0
srai x14, x18, 31
fli.d f18, 1.25
csrrs x18, fflags, x0
fadd.s f17, f20, f15, rtz
csrrs x20, fflags, x0
srli x16, x16, 26
sh1add.uw x20, x18, x17
add x16, x17, x18
fmin.s f16, f19, f20
csrrs x18, fflags, x0
csrrci x17, dpc, 24
sra x13, x15, x17
li x8, 2415919049
lwu x16, 5(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x16, (x8)
fnmsub.d f18, f15, f18, f20, dyn
csrrs x14, fflags, x0
sll x14, x17, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x19, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x9)
addi x16, x17, 1756
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x19, 14
srli x14, x20, 23
li x2, 2415919036
c.ldsp x20, 0(sp)
fnmsub.d f16, f18, f15, f15, rtz
csrrs x14, fflags, x0
fdiv.d f15, f15, f17, rup
csrrs x17, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x19, (x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 5(x11)
fle.d x15, f20, f14
csrrs x15, fflags, x0
and x15, x17, x20
xor x16, x19, x16
c.addi x15, -21
fltq.d x16, f15, f15
csrrs x20, fflags, x0
li x9, 2415919034
lwu x20, 15(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
max x19, x20, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x13
li x8, 2415919049
sb x16, 9(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x16, x18
remu x13, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x19, 0xfffe7
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 3
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 7(x12)
flt.s x16, f15, f15
csrrs x15, fflags, x0
divw x17, x20, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x19, fflags, x0
fsqrt.s f18, f14, dyn
csrrs x20, fflags, x0
bexti x16, x15, 7
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x20, f14, f15
csrrs x20, fflags, x0
li x17, 8845754747922975076
csrrs x13, mscratch, x17
addiw x17, x15, -464
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 0
bset x13, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919051
fsw f20, 15(x12)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f15, f19, f13
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvtmod.w.d x19, f19, rtz
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x14
fsgnj.s f13, f18, f19
csrrs x19, fflags, x0
addw x17, x14, x14
lui x13, 528384
fdiv.s f15, f17, f15, rup
csrrs x20, fflags, x0
cpopw x20, x19
fltq.d x19, f20, f15
csrrs x14, fflags, x0
sh2add.uw x14, x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x17, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x13, -1238
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x17
andi x13, x18, 1708
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -27
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 1
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 2
li x2, 2415919068
c.sdsp x20, 0(sp)
fcvt.d.s f15, f16
csrrs x17, fflags, x0
fmsub.s f13, f13, f18, f20, rdn
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 12(x8)
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 16(x10)
csrrs x18, fflags, x0
li x2, 2415919072
c.swsp x15, 4(sp)
remuw x20, x14, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rtz
csrrs x16, fflags, x0
li x8, 2415919047
amomin.w x14, x19, (x8)
bset x17, x20, x14
remw x17, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x15, x15
c.li x14, 23
fnmadd.d f18, f16, f18, f19, rtz
csrrs x17, fflags, x0
subw x15, x15, x13
fence.i
binvi x19, x14, 36
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2632579665 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2818560113 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x20
srli x18, x20, 10
fcvt.lu.s x18, f18, dyn
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x13, x17, x14
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
binv x16, x13, x16
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fdiv.d f16, f13, f14, rmm
csrrs x19, fflags, x0
c.or x13, x13
li x8, 2415919071
fsw f15, 10(x8)
csrrs x20, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x17
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x9)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x13
sext.b x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919068
amoxor.d x14, x20, (x12)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 9(x10)
srliw x20, x18, 18
fnmadd.d f20, f19, f16, f20, rmm
csrrs x18, fflags, x0
cpop x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 6
fcvt.d.w f17, x14
csrrs x16, fflags, x0
c.srai x14, 25
remu x19, x13, x19
fsgnjx.d f17, f17, f17
csrrs x14, fflags, x0
fcvt.s.w f20, x19, rup
csrrs x14, fflags, x0
c.lui x16, 0xfffe0
fcvt.w.d x19, f19, rne
csrrs x17, fflags, x0
bseti x18, x18, 10
li x11, 2415919041
amomaxu.d.aqrl x16, x20, (x11)
fmaxm.s f16, f14, f14
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x17, (x10)
fmaxm.d f20, f15, f14
csrrs x19, fflags, x0
fminm.s f15, f18, f18
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x18
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 5(x9)
fmv.x.d x15, f14
csrrs x18, fflags, x0
c.mv x19, x14
fsub.s f15, f17, f13, rne
csrrs x15, fflags, x0
fsgnjx.d f20, f13, f17
csrrs x20, fflags, x0
fence.i
c.nop
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x16, x18
divw x14, x18, x17
fcvt.d.l f20, x16, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x16
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x19
fnmadd.d f20, f20, f14, f13, rup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x16, x17
sh3add x19, x13, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x18
li x8, 2415919064
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x18, (x8)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 2(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x17, x16
clz x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -42
rem x15, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x17, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8493830298479174406 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3056593704008158354 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x19, (x8)
c.ebreak
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
fcvt.l.s x14, f16, rmm
csrrs x18, fflags, x0
maxu x14, x15, x18
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 14(x8)
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x15, (x9)
srlw x18, x15, x14
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919057
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x19, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
fminm.s f16, f13, f13
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8300779568741941926 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7505929861551804373 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x17, x13
bclri x18, x20, 36
fcvt.wu.d x20, f20, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 27
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 0(x12)
fleq.s x19, f15, f17
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, 1415
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x20, (x11)
slti x14, x15, 1555
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 43
li x8, 2415919069
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x17, (x8)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.d x13, f14, rdn
csrrs x15, fflags, x0
sext.h x15, x18
and x20, x13, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919056
amomaxu.w x20, x14, (x8)
fltq.d x14, f17, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.d x14, f16
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x17
fcvt.d.s f18, f14
csrrs x20, fflags, x0
fmax.d f15, f13, f20
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 1(x11)
sh2add.uw x15, x14, x16
fcvt.lu.d x13, f16, rmm
csrrs x16, fflags, x0
fmaxm.d f14, f15, f18
csrrs x17, fflags, x0
fsgnjx.s f19, f18, f18
csrrs x20, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 14(x8)
fence.i
remw x16, x17, x20
fmin.s f20, f19, f13
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 12(x11)
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x12)
csrrs x16, fflags, x0
li x2, 2415919072
c.ldsp x20, 0(sp)
flt.d x18, f15, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x19, x13
fence.tso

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