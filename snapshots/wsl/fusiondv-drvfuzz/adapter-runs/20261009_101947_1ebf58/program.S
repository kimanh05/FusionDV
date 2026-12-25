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
li x13, 0x435e7219a10e8195
li x14, 0x2ca4be30f2520d6
li x15, 0xa452c527ed62e410
li x16, 0x27df320bd9fefceb
li x17, 0x4ce2f1edff23cade
li x18, 0x8967b90f871ee2b6
li x19, 0x59f1766f504dbe37
li x20, 0xc3aaedb7883a6686
li x8, 0x68d6def24264bcf4
fmv.d.x f13, x8
li x8, 0x3e3dd3893e57473f
fmv.d.x f14, x8
li x8, 0xb71e6baada6dfee8
fmv.d.x f15, x8
li x8, 0x3623a8bbabf0b0ce
fmv.d.x f16, x8
li x8, 0xbbd4a479d29ec00b
fmv.d.x f17, x8
li x8, 0x315fd9a814e515ae
fmv.d.x f18, x8
li x8, 0x56af64afba3c5d55
fmv.d.x f19, x8
li x8, 0xe659553d0490458f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a3174e346e532d2
sd x10, 0(x9)
li x10, 0x99feaf5160cfc367
sd x10, 8(x9)
li x10, 0x12d2ce2a41136ae1
sd x10, 16(x9)
li x10, 0x9b834480d9fe8700
sd x10, 24(x9)
li x10, 0x1656ef5e20b1fab9
sd x10, 32(x9)
li x10, 0x1494152292764fab
sd x10, 40(x9)
li x10, 0x88cc57f949e9b563
sd x10, 48(x9)
li x10, 0xd77acb52e2766e05
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x14, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x17, -1832
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x18
fminm.d f16, f19, f14
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x17, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x15, 20
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 12(x8)
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x15
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 3(x9)
li x11, 2415919064
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x11)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 1(x11)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 14(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f17, f15, f19
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919057
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x19, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x17, 225280
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x14, f17, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.li x13, 15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x17, x15, 49
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 29
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x15, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f15, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f17, f13, f14
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x20
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -147
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x15, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x14
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x20, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 34
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x16, fflags, x0
fence.i
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x12)
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x18, 30
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x13, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 21
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x15, 17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f20, 256.0
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x20, 19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x15, x16
li x12, 2415919039
li x17, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x14, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x19, -1496
fleq.s x14, f13, f15
csrrs x20, fflags, x0
fli.s f13, 32768.0
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, 7
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
lui x15, 229376
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1469
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x19, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rne
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x16, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x19
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x17, x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x18
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, dyn
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x15, x19, -2039
c.lui x13, 0xffff4
fltq.d x18, f20, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1046439275 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x15, (x10)
li x11, 2415919047
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x17, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x13, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 33
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x17, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 3(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x13, -31
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x19, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 7
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 5(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x14, x14, 35
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x13
feq.d x14, f13, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 30
fdiv.d f14, f18, f18, rmm
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x13, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x15, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x19, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 11(x8)
csrrs x16, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x20, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x16, (x9)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 4(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 0(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 5
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x17, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x13, x20, -1322
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x15, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 22
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x14, -1598
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f18, f16, f16, f18, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x18, f18, f14
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 30
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x15, (x8)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 15(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f20, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x16, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x16, x14, -22
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x20, fflags, x0
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 16(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 44
fli.s f16, nan
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2941180873 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1246442806 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x20
fminm.s f14, f15, f14
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f18, f20
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x19
fli.s f14, 2.5
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x17
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x14, 25
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 5(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 49
fminm.s f14, f14, f15
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x11, 2415919059
li x13, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x13, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, 24
fli.d f17, 0.75
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x13, f18, f14
csrrs x13, fflags, x0
csrrci x15, dscratch1, 20
fmaxm.d f16, f13, f18
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x14, fflags, x0
li x17, 6366216664454932017
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
max x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f20, f17, f19, f19, dyn
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x18, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f16, 0x1.0p-8
csrrs x15, fflags, x0
li x15, 4
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 0(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x17, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence iw, ow
fence.i
fmaxm.s f17, f16, f15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x14, x18
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 2(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x17
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
add x14, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x16, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 1(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f20, f14
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 29
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x18, x15, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x19, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x13
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 7(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2467880456150261193 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f13, f17, f17, rmm
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x15, x15
li x12, 2415919042
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x14, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x15, x15, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x15, x15, x14
fminm.d f20, f17, f20
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x16, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x14, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x20, 585
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x16, fflags, x0
fence irw, ior
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 32
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 11(x9)
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
fli.s f15, 65536.0
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f20, f17
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x14
fminm.d f20, f20, f13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmadd.s f13, f19, f14, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x20, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x14
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x15, (x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f13, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x14, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x14, x15
fmul.d f19, f14, f14, dyn
csrrs x13, fflags, x0
fadd.s f15, f13, f13, dyn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f13, f18, f18
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x19, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x15, x16, 890
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 23
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x16, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x20, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x13, (x9)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 3(x9)
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 21
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 10
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 7(x10)
li x8, 2415919065
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x15, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x14, x13, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x15, fflags, x0
li x18, 5712683291132503606
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, mscratch, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x14, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x19
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x13, 168
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 50
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x16, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x16, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x14, x16
fleq.d x20, f19, f15
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x12)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 35
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x16, x20, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -1900707345751416835 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6813738290371620122 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x17, x17, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f20, f20, f18, f18, rup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f18, 2.5
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 32
c.nop
fle.s x15, f15, f15
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 12(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x16, (x12)
fence.i
fminm.s f14, f14, f20
csrrs x15, fflags, x0
lui x15, 942080
fleq.d x15, f16, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f20, 4.0
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 1(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x14, (x9)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 15(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x17, f17, f17
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x20, x18
fmsub.d f15, f17, f20, f20, rtz
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 16(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x19
fli.d f19, 0.875
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 5(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 34
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 15(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x14, x19, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1664393723 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3673811083 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x17, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 21
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rdn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x18, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x19, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 58
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x16, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x20
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 10(x11)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
min x17, x15, x14
c.li x20, -10
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 22
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x9)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 9(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x17, (x10)
li x12, 2415919046
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x17, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x16, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x14, 2
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
fence ior, i
li x10, 2415919046
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x14, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x16, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x20, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x17, (x8)
fli.s f18, 0.5
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 3(x8)
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x18, x16
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 2(x10)
csrrs x20, fflags, x0
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x20, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rdn
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 6
li x18, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x14
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x19, -1481
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x14, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x14, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 51
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x13, x18, x15
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 14(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x13, x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1245
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 15
c.li x19, -2
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 12(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x9, 2415919063
li x20, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x13, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
fmaxm.d f14, f13, f15
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x18, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1636094918962152630 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1231204124631878371 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x16, 32768
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x18, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x13, x19, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 59
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x16
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f17, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919047
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x16, (x12)
li x9, 2415919037
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x14, (x9)
fleq.d x13, f16, f13
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rdn
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x17
c.lui x13, 0xffff2
csrrsi x17, dcsr, 3
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 16
c.lui x13, 0xf
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x19
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x14
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x16, x18, 7
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 16
fmin.s f20, f14, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f17, f17, f16
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x16, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 41
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x14, x18
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 16(x12)
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rne
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 3(x12)
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x15, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x13, 36
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x18, x13, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x15, x15, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f18, -1.0
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x17
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 7(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x18, (x10)
fence irw, ow
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1001
li x17, -1495000258254289296
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval2, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x14, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 31
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x19, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x18, x18, x17
c.li x16, 8
li x19, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 23
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 12(x10)
fminm.d f15, f19, f19
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x15, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x16, x14, 181
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x13
fence.i
fnmadd.d f15, f13, f13, f17, rtz
csrrs x13, fflags, x0
fltq.s x20, f18, f20
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x16, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x18, x16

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