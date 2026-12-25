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
li x13, 0xf49fbbc0318e1196
li x14, 0xef6616d50f76ecd1
li x15, 0x316f48b54e8ac563
li x16, 0x13aebc9be81c062f
li x17, 0xc3aaf29565a33c87
li x18, 0x97fc75a80e340fa9
li x19, 0x52eac29c701a4a3c
li x20, 0x97cb53cc0df85678
li x8, 0x3283ed0c74423270
fmv.d.x f13, x8
li x8, 0x54b545df0139df26
fmv.d.x f14, x8
li x8, 0x4a2d810c8b3b3698
fmv.d.x f15, x8
li x8, 0x8b3fe463a3a5545d
fmv.d.x f16, x8
li x8, 0xf22899c545c71dc0
fmv.d.x f17, x8
li x8, 0xc9a107bec6069329
fmv.d.x f18, x8
li x8, 0xb9edbfcd5ce349d6
fmv.d.x f19, x8
li x8, 0x2632b982bbc6a190
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc55700de0cdacc45
sd x10, 0(x9)
li x10, 0x67dd045b34bebaef
sd x10, 8(x9)
li x10, 0x13a496c1be515b92
sd x10, 16(x9)
li x10, 0x8cd31a2e7adf0351
sd x10, 24(x9)
li x10, 0xc7a4609257d23e93
sd x10, 32(x9)
li x10, 0xe9fa29f7d00c5fb
sd x10, 40(x9)
li x10, 0x4234a60700f176be
sd x10, 48(x9)
li x10, 0xf3533431d08e6921
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 11
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x17, f14, f14
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x15, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f14, f17, f17
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x17, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rne
csrrs x18, fflags, x0
fsgnjn.s f13, f17, f17
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x15, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x17, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x19, x18, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 12
c.lui x14, 0xa
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x15, f14, f20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f17, f19, f19, f13, rne
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 62
li x17, 4
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x17, frm, x17
fmaxm.d f13, f17, f13
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x13, 23
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x19, 13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x14, (x10)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 13(x8)
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x15, x20
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.d x14, f16, f16
csrrs x20, fflags, x0
fmadd.s f18, f17, f17, f20, rmm
csrrs x15, fflags, x0
fnmadd.d f16, f13, f13, f16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x14, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence iw, iw
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 3(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 9(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f13, 0x1.0p-16
csrrs x17, fflags, x0
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rdn
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
feq.s x18, f13, f13
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x16, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, 219
fmax.d f18, f14, f14
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 20
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x17, f15, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x13, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 56
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x19, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x14
fmin.s f20, f20, f20
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
max x13, x18, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -4
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x13, x20
fnmadd.s f13, f19, f19, f16, rup
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 3(x10)
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x16, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x16, -229
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x19, x20, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x20, f18, f17
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x19, x15
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 30
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1947
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1682806183 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2704580829 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x19, x14
fmaxm.s f19, f20, f15
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 1628
li x9, 2415919047
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x13, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x19, (x8)
li x9, 2415919054
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rtz
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 5
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 2(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x20, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
or x20, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f18, f13
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x19, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, -25
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x17, (x12)
fminm.s f17, f16, f19
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x14, x18, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x15
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 2(x11)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 3(x10)
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 10
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fltq.d x15, f20, f20
csrrs x17, fflags, x0
c.ebreak
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.tso
li x18, -6604236866740626109
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x16, (x10)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x15, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919039
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x20, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x17, 14
fleq.s x15, f18, f20
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 53
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x15, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x17, -7476079052304171664
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, instret, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 48
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x14
c.ebreak
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x16
fleq.s x13, f13, f17
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rdn
csrrs x15, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 13(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x17, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 1149
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x19, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x20, x16
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x19, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x13, 1374
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919055
li x16, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x19, (x11)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x19, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rdn
csrrs x18, fflags, x0
fminm.d f17, f15, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 16(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x19
c.li x20, -16
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x14, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x19, x17
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 13(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x20
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x9)
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 55
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x20, (x9)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033
li x15, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x13, (x10)
li x12, 2415919038
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x20, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
minu x20, x17, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x17, 12
fmaxm.d f19, f19, f14
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 4(x11)
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x17, -391
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x17, 1634
li x15, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x15
fnmadd.d f20, f15, f20, f20, rne
csrrs x18, fflags, x0
li x8, 2415919034
li x13, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919069
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x15, (x12)
li x10, 2415919069
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x18, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
li x11, 2415919042
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x19, (x11)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x11)
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x14, x13, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 10(x11)
fnmsub.d f15, f16, f16, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919062
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x17, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x15, x19
fle.d x14, f20, f20
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x13, x20, 56
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x12)
c.ebreak
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x17, (x12)
fleq.s x18, f15, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x15
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 4
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 9(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x19
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x20, x15, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
fmaxm.d f18, f15, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x15
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7404021600509775075 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x15, x20, -1776
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x14
li x18, -2476289398151789338
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x16
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x15
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 4(x10)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x18, x13
fmaxm.d f17, f20, f20
csrrs x15, fflags, x0
c.lui x14, 0xfffe7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x17
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1034
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x20, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 3
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x13, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 381801181 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f13, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x18, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x16
fli.s f18, 0.375
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f13, f17
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x16
fsub.s f15, f15, f15, rne
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 28
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x15, (x11)
fsgnj.d f14, f20, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x19, x13, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x14, f15, f16
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x16, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x13, x18, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x19, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x20
fmin.s f20, f17, f17
csrrs x19, fflags, x0
fmin.d f13, f14, f14
csrrs x20, fflags, x0
fle.d x18, f13, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rmm
csrrs x18, fflags, x0
c.ebreak
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 3
fli.d f16, 1.0
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x19
fleq.s x16, f14, f15
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x15, x14
fnmsub.d f20, f17, f17, f15, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x13, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
fence.i
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x15
fmaxm.s f15, f14, f18
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x13, x16
li x11, 2415919047
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x16, x17
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x9)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x20
lui x16, 413696
fsgnjx.d f14, f20, f20
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x15, -412
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fnmsub.s f17, f19, f19, f16, dyn
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x19, x15, x15
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 11
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x17
fltq.d x16, f14, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x16, 54
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x14
li x11, 2415919052
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x16, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -1776
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f15, f14, f14, f14, rdn
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 8(x9)
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x15, (x8)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 16(x11)
li x11, 2415919052
li x18, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x17, (x11)
fltq.d x13, f20, f15
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x20, x15, (x8)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 9(x11)
csrrs x17, fflags, x0
fence iorw, w
li x17, 0 # SDModel boundary_value: integer boundary operand
max x15, x17, x17
li x10, 2415919041
li x20, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x14, (x10)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x17
li x11, 2415919035
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x19, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 56
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x16, (x11)
li x12, 2415919042
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x20, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fli.s f15, inf
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 46
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x11)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
bset x14, x17, x18
lui x18, 561152
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x13
li x19, 0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 11
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 9
fence.i
li x10, 2415919051
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x19, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x18, x19, x18
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x14, -524
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x19, -915
c.li x19, -27
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x12)
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fmaxm.s f19, f18, f18
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 9(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 3(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 40
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fli.d f14, 2.5
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x10)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x14, -1703
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x15, 518
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x15, 0x10
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x13, 901120
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 36
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 9(x8)
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f18, f13, f16
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x14, (x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x14, (x12)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 12(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 419883519 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2397755802 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 1
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 16(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x16, x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 13(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x18, x14, 1201
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x13, (x10)
li x12, 2415919068
li x20, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x20, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x20, x17, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x20, x19
fminm.s f15, f19, f18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4636881551510974846 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -521309532434252079 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 24
li x15, 0 # SDModel boundary_value: integer boundary operand
and x14, x15, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f13, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919056
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x20, (x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 12(x8)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 6(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.ebreak
fmaxm.d f19, f17, f17
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x19, (x8)
fltq.s x17, f16, f14
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 12(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
c.ebreak
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x14, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rup
csrrs x14, fflags, x0
li x11, 2415919048
li x13, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x15, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x17, (x9)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1575453544363214450 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 378254788855157504 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x13, 286
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x18, (x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 8(x8)
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 12(x10)
lui x19, 585728
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x16, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x20, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x19, f20, f18
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x14, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x13, (x8)
c.lui x15, 0xf
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x17, 45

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