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
li x13, 0x3b2d64bbd2780356
li x14, 0x65f2e5d7858eb9f0
li x15, 0xace9f7bb53a2e21a
li x16, 0xc5198e42e5d6d611
li x17, 0x5ecbb0e85a503b9c
li x18, 0x9fceb9a12c4a0c63
li x19, 0xf54dd69d47606457
li x20, 0x81ea89857cf3145e
li x8, 0x68cd7bf779723390
fmv.d.x f13, x8
li x8, 0x315b469788eceab
fmv.d.x f14, x8
li x8, 0x98c4a8995c7e82d0
fmv.d.x f15, x8
li x8, 0xca787c9d91e85932
fmv.d.x f16, x8
li x8, 0xa8be02782bdd086b
fmv.d.x f17, x8
li x8, 0x9fdf83644de064a3
fmv.d.x f18, x8
li x8, 0x2a7d0140acf4b2e6
fmv.d.x f19, x8
li x8, 0xdf2c101f172e2f0f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef91aa6919924e90
sd x10, 0(x9)
li x10, 0x29ac2ce05a6d068f
sd x10, 8(x9)
li x10, 0x166c7fe57a390fec
sd x10, 16(x9)
li x10, 0xad6de574aebd9d81
sd x10, 24(x9)
li x10, 0x3b4bc37061270543
sd x10, 32(x9)
li x10, 0xdc41e3c529c3b54f
sd x10, 40(x9)
li x10, 0xd245b16b5a9f99aa
sd x10, 48(x9)
li x10, 0xcdcb970aac2f076f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
or x17, x18, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1494
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x11, 2415919052
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x18, x14, 485
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 9(x11)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x17, 37
fli.s f16, 0.875
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x15, 1952
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919070
li x17, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x14, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 19
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
fli.d f19, 0.5
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x15, (x8)
fence.i
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 11(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x19, x17, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x14, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x19, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x19, x13
fmaxm.d f17, f19, f16
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x15, fflags, x0
fleq.s x16, f20, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, dyn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 21
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x20, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x13, (x11)
li x11, 2415919055
li x20, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x15, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f20, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 58
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x16, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
or x17, x17, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x13, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x16, x20, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x8, 2415919038
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x16, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x13, (x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 16(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x20, x17, 52
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1470684952 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1904299176 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 12(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, dyn
csrrs x16, fflags, x0
fence io, r
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x20
fltq.s x16, f18, f18
csrrs x14, fflags, x0
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 15(x9)
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x19, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x17, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x15
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 40
fmaxm.d f14, f14, f20
csrrs x19, fflags, x0
fmaxm.d f20, f19, f16
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x17
fsgnjn.d f14, f16, f16
csrrs x16, fflags, x0
lui x16, 647168
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x17, f15, f18
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x14, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 3(x8)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x16, x15
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x15, x18, 1147
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rne
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x17, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 8(x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x16, -1061
fleq.s x13, f15, f20
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
li x10, 2415919047
li x16, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x13, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x15, x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x15, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x14, 1564
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f18, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x20, -1070
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 33
fminm.d f18, f13, f18
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 11(x12)
fminm.s f20, f20, f16
csrrs x17, fflags, x0
fli.s f19, 0.3125
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 21
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x13, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 32
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, 25
fmaxm.s f19, f14, f16
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x16, x14, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 8(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 41
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 8
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x18, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x16, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x16, 28
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3349189568 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3183309348 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x18, (x9)
li x8, 2415919064
li x19, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x15, (x8)
fmaxm.s f17, f13, f15
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x17, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919054
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x13
c.lui x16, 0x1c
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x14, 26
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x14, x16, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x14, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 6(x10)
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x20, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x19
fltq.s x19, f18, f14
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x16, 30
li x15, 0 # SDModel boundary_value: integer boundary operand
add x14, x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x20
li x8, 2415919054
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x20, (x8)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 0(x9)
fmsub.d f18, f17, f17, f14, dyn
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x20, 43
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x20, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 3(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x18, 46
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x18, 42
li x9, 2415919051
li x18, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x20, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x19, 407
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x20, x18, 255
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x15, -462
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x13, x14, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x11)
fmaxm.d f20, f19, f17
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 54
feq.s x17, f15, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 28
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x15, (x11)
lui x14, 544768
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x13, x16
fleq.s x17, f15, f13
csrrs x19, fflags, x0
fadd.d f20, f13, f13, rmm
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x15, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x15, x18, -1485
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x17, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x17
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x15, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x13, 2001
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x15, 56
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f19, f18, f19
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 50
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 12(x12)
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x18
fsub.d f13, f20, f20, rup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -1860
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x15, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 293
fltq.d x19, f19, f18
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x14
csrrsi x17, dscratch0, 28
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 4(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x13, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x14, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919037
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x16, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 4(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x13
fli.s f19, inf
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2415919049
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 746705875 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -22
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x16
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rne
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x17
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 58
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x19, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fleq.s x14, f19, f17
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x19, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x20, x20
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x18, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 58
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 9(x10)
li x9, 2415919034
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x13, f14, f16
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x19, x15, x18
fence.i
li x8, 2415919069
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x16, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 8
li x9, 2415919052
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x19, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 14
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 8(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
fence.i
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 15(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
fltq.s x14, f18, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x15, x20
fmul.d f16, f15, f15, rmm
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x14, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 10
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 10(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x20, x20
fence.i
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 15(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 56
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x13, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 5(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4535596241863109119 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8868803227403687098 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 11(x11)
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x9)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x15, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x20, x15
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 43
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 10(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919034
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f18, f17, f17
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x20, x13, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x15, fflags, x0
csrrwi x13, mtval2, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x17, x17, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, dyn
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 0(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 31
li x19, 0 # SDModel boundary_value: integer boundary operand
min x14, x19, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x13, f17, f19
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x17, (x9)
c.lui x15, 0xffff9
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x17, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x13
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 7(x12)
fsgnj.d f16, f18, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.tso
li x10, 2415919062
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x16, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fleq.s x20, f14, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f20, f14, f14, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x17, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x16, fflags, x0
li x19, 119
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, fcsr, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.li x16, 30
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x14, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x18, x16, 1789
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x16, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x11)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 13(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x18, f20, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x19, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x20, 48
li x9, 2415919072
li x16, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x13, (x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x15, 347
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, dyn
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x18
c.ebreak
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x16, fflags, x0
li x9, 2415919032
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x20, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x20, 12
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x19, x17
csrrci x17, instret, 20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence io, rw
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x18
li x8, 2415919069
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x15, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8478058740968901710 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -7249198695090612953
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, mscratch, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x13
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x8)
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x10)
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x13, -1178
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
fltq.s x19, f19, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x17, (x11)
fence o, ir
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence or, irw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x20, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
c.ebreak
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x20, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0xffffa
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x17, x13, (x9)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x15, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rdn
csrrs x18, fflags, x0
fmsub.s f15, f20, f19, f19, rne
csrrs x13, fflags, x0
fence.i
c.ebreak
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x16, x15, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -27
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x19, fflags, x0
fence.i
fmadd.s f13, f13, f16, f16, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x18
fli.s f16, 3.0
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x11)
csrrs x14, fflags, x0
fleq.s x20, f19, f18
csrrs x20, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x17, 33
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x14
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 6(x10)
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 51
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x19
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 3(x9)
csrrs x14, fflags, x0
fence.i
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 1(x8)
fadd.d f16, f18, f18, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 5(x8)
lui x15, 802816
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 14(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x20, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 15
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x11)
fli.d f13, min
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 11(x10)
c.lui x16, 0xfffff
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x18, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence ior, i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3691043241984689634 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 11
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0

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