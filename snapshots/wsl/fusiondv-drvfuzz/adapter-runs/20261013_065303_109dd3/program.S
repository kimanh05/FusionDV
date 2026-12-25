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
li x13, 0x61a1031078fcc05c
li x14, 0x7c48a6aeef298994
li x15, 0x7c102a79ad595400
li x16, 0x133e7a1f6175e78a
li x17, 0x284b3a306275b854
li x18, 0x9da701ed286a6314
li x19, 0xef634cd93b717a58
li x20, 0x31439e8eab522110
li x8, 0xfa0eac6a09c5e335
fmv.d.x f13, x8
li x8, 0xc71657d04bbdb6cf
fmv.d.x f14, x8
li x8, 0xc587bbba3a740fd9
fmv.d.x f15, x8
li x8, 0xf0c774f5b4bb7c88
fmv.d.x f16, x8
li x8, 0x8796ae0b4b9eeeee
fmv.d.x f17, x8
li x8, 0x25d6837f5eebf2ab
fmv.d.x f18, x8
li x8, 0x5a3239346381d6b4
fmv.d.x f19, x8
li x8, 0xa0774399874921d6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3312739da05be66f
sd x10, 0(x9)
li x10, 0xc51f4c13a41dad96
sd x10, 8(x9)
li x10, 0xf1de361985ae2a07
sd x10, 16(x9)
li x10, 0xf967faa38e72660e
sd x10, 24(x9)
li x10, 0xe9ed17f8126462a2
sd x10, 32(x9)
li x10, 0xe5d0225f8c9205be
sd x10, 40(x9)
li x10, 0x335e18d01fcc91d2
sd x10, 48(x9)
li x10, 0x797f97604d2c4c83
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x8)
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x17
c.li x14, 24
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x20
fsgnj.s f19, f18, f18
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 7(x11)
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x18
fdiv.d f13, f16, f16, dyn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -24
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x14, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 16(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -1298
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -13
fli.d f14, 2.5
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x17, f20, f18
csrrs x16, fflags, x0
c.li x16, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x15, -22
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 13(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x20
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 11
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 61
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
min x16, x14, x17
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x17, x16, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x15, (x12)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x13, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x15, (x12)
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x14
fli.s f13, 0.5
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x17, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
min x16, x17, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x17, 77
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x17, x19, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x15, x18, 1061
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x15, (x12)
c.ebreak
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -1271
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, dyn
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 15(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x14, x16, -847
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, 1177
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
fmaxm.s f18, f17, f15
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x18, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x16, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x16, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
add x15, x13, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x14, x18, 20
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x16, x19, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fli.d f18, 1.5
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x19
fsgnj.d f19, f19, f19
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x16, x14
li x11, 2415919035
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x14, (x11)
fence.tso
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
fsgnj.s f19, f17, f17
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x20, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rne
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x17, (x12)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 11(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x9)
li x9, 2415919054
li x16, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x20, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x15, 1207
c.li x15, -16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x17, x14
fli.d f18, 3.0
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
fmaxm.d f13, f17, f17
csrrs x18, fflags, x0
fleq.s x16, f14, f20
csrrs x14, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1948
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 3(x12)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 1(x9)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x16, x13, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, -31
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x18
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x20, x18, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x16, (x8)
fsgnj.s f20, f16, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919050
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 9(x12)
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x11)
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x16, x19, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x18, fflags, x0
li x11, 2415919056
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x14, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
add x15, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x20
c.lui x17, 0xffff8
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x15, x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f13, f15, f15
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 11(x12)
c.lui x17, 0xffff8
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x15, x14, x20
fnmsub.s f14, f19, f20, f20, dyn
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x18, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 28
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x17, (x10)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 28
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x15, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x18, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x18, f17, f17
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f19, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 47
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3457145470 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3542888726 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x18, f14, f14
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x16
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x15, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 992409517646787241 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6641364287284593792 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
li x9, 2415919062
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x12)
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x13, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x14, x20, -94
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x8, 2415919061
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x14, (x8)
fsgnjx.s f14, f18, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
max x20, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x19, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x17
fminm.d f14, f17, f15
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x11)
fnmadd.d f20, f16, f14, f14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919038
li x14, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x13, (x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
fmaxm.d f13, f18, f19
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 63
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x13, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x17, x20
li x11, 2415919072
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x16, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rtz
csrrs x18, fflags, x0
fleq.d x14, f18, f13
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 1
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, dyn
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 47
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x14, x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x20, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 19
fnmadd.d f13, f18, f20, f20, rne
csrrs x15, fflags, x0
li x8, 2415919050
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x14, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x17, 1079
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x13, x18, 1606
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x20
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x20
li x10, 2415919067
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x14, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x17, x16, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x14, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x10)
csrrs x16, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x20, x19, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 0(x9)
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 37
lui x15, 983040
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 12(x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 349
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 5(x11)
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x17, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x14, -1599
fleq.s x15, f13, f17
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 52
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 2
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
ori x14, x16, -810
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x18, x20, x14
csrrwi x13, cycle, 29
c.ebreak
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x16
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x13
lui x15, 212992
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 13(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fmsub.d f20, f17, f20, f20, rup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x16, 835
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x16, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x17, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 22
c.nop
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -8473793921372374626
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, cycle, x19
fminm.d f20, f13, f18
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 8(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 27
csrrsi x19, fflags, 24
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x17, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x18, -174
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x17, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x14, (x10)
fleq.s x20, f19, f17
csrrs x17, fflags, x0
fltq.d x20, f19, f14
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
fsgnjn.d f18, f13, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x14, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x14, fflags, x0
fminm.d f17, f16, f18
csrrs x17, fflags, x0
fltq.s x16, f18, f13
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6447855976170640134 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x17, f13, f13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 12(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x15, x13, (x10)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 13(x10)
csrrs x19, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x18, 50
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x20
fleq.s x15, f15, f20
csrrs x17, fflags, x0
fmaxm.s f16, f20, f13
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 13(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x19, x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x13, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1610
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x16, 1647
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 44
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -201
lui x19, 950272
csrrci x19, instret, 22
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x14, 62
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x16, (x10)
fmaxm.s f17, f19, f17
csrrs x14, fflags, x0
fence.i
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rtz
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
fence.tso
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x14
fence.i
fence.i
fence o, rw
li x10, 2415919065
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x17, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x17, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 24
li x8, 2415919065
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x16, (x8)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x10)
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x19, x13
fli.d f17, nan
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x18, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -4
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 20
c.ebreak
li x11, 2415919044
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x18, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x13, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x17, -414
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x13, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x15, f14, f18
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rdn
csrrs x14, fflags, x0
fmsub.s f19, f20, f20, f20, rdn
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x18, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 946898004 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3565872431 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iw, r
li x10, 2415919034
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x18, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
or x17, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 14(x12)
csrrs x19, fflags, x0
li x10, 2415919043
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x14
fminm.d f15, f16, f20
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x19, x19
fnmsub.s f17, f20, f20, f17, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x15, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6564830438858531016 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x17
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x16, f14, f17
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 53
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x15, x17
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x16, x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x15, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x19, (x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
lui x14, 1028096
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x13, x19
li x17, -6946264794115396620
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x15, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x16
fmsub.s f17, f17, f16, f16, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 13(x12)
fminm.d f18, f19, f13
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x18, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7226023624460897290 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fleq.d x15, f15, f20
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x19, x20
fltq.s x16, f18, f18
csrrs x13, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 13(x9)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
fminm.s f14, f17, f14
csrrs x19, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x20
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 12(x9)
fltq.s x14, f16, f13
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x16
li x10, 2415919032
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x18, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -29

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