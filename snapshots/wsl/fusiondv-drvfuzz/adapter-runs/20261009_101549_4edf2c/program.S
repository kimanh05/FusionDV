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
li x13, 0x1159dc02ac6b3655
li x14, 0x913eb5f349266550
li x15, 0x47962615a4d77b9c
li x16, 0x96893e992e4550f4
li x17, 0xf157586b4d85ae88
li x18, 0xebff807d43131557
li x19, 0xa3a5f54db9117a70
li x20, 0xaa696863ef606f5d
li x8, 0x30ab845d1e5b07c4
fmv.d.x f13, x8
li x8, 0x42825bf0e32cbe4e
fmv.d.x f14, x8
li x8, 0x53ddb4142df83d02
fmv.d.x f15, x8
li x8, 0xb587391687121e0a
fmv.d.x f16, x8
li x8, 0xb33af41c13fbae2b
fmv.d.x f17, x8
li x8, 0x7dc2114a7fcdc027
fmv.d.x f18, x8
li x8, 0xdf4758969d559621
fmv.d.x f19, x8
li x8, 0x22f50d6008f37cf1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa5741e319505a36
sd x10, 0(x9)
li x10, 0x94e8d6641ef07c98
sd x10, 8(x9)
li x10, 0x445e0583bd0ff7bf
sd x10, 16(x9)
li x10, 0xe85e37d2f02cb5ca
sd x10, 24(x9)
li x10, 0x47c492df431807a1
sd x10, 32(x9)
li x10, 0xf5e624a6ec563126
sd x10, 40(x9)
li x10, 0x7a73d0ec73f316ba
sd x10, 48(x9)
li x10, 0x82ad2924c6a1d896
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 31
fence.i
fence.tso
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x19
fmadd.s f13, f18, f18, f18, rmm
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x17, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x13, fflags, x0
li x17, 238615870728259084
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x13, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 12
fence io, or
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x16, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x17, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 22
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919041
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x18, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 8
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x12, 2415919072
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x18, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x13, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
max x13, x17, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x18, 49
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x16, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -335
fminm.s f17, f19, f17
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x15, fflags, x0
fle.s x18, f13, f13
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x17, -1354
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x19
fleq.s x19, f13, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x14, x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 11(x8)
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, rne
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 9(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x16
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 19
li x18, 1 # SDModel boundary_value: integer boundary operand
add x15, x18, x16
c.nop
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, -5
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x16, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x16
li x9, 2415919039
li x20, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x13, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x13, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rdn
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rne
csrrs x13, fflags, x0
fmadd.s f19, f19, f19, f13, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x14, x18, 52
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x11)
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
fltq.d x14, f13, f17
csrrs x15, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
lui x15, 200704
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x16, (x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x15, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x15, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x9)
c.nop
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 6(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 18
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x14, x16, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x17, x16, x15
fli.s f19, 128.0
csrrs x18, fflags, x0
fmaxm.s f18, f18, f13
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 13(x11)
csrrs x18, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x13, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x13, fflags, x0
fnmadd.s f13, f18, f14, f14, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x14, (x11)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 6(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0xffff4
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add x17, x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x18
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x13, (x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x16, x17, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x13, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x19, 300
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f19, f13
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x16, x15
c.lui x19, 0xfffe6
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x19
li x10, 2415919061
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x16, (x10)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 9(x12)
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 8(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x20, -1848
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
or x16, x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x17, fflags, x0
fadd.s f18, f20, f20, dyn
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 7
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, dyn
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 14(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 31
li x17, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x12)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x15, (x12)
feq.d x19, f13, f13
csrrs x18, fflags, x0
fence.i
fence.tso
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x18, (x10)
fleq.s x18, f17, f15
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x19, x15
li x12, 2415919063
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x18, (x12)
fence or, iow
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x18, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rne
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x16, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, -26
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x17, x16, 689
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 5
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x20, 45
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
c.li x16, -23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 40
fminm.s f18, f15, f14
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x13, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x14, x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x15, x20, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 0(x12)
fsgnj.d f20, f13, f13
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x15, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x13, x19, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x17, (x11)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 16(x11)
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 3(x9)
csrrs x19, fflags, x0
fmax.s f18, f14, f14
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x13, -1909
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919067
li x15, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f15, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x20, x14, x20
fmul.d f18, f18, f18, rtz
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rne
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 4
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fminm.s f14, f16, f16
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1017978373 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2679881863 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 2(x11)
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x19, 0x15
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x13, (x12)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x14
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x13, x14, x18
li x10, 2415919039
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x18, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x13, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x18, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x16, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 13(x11)
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x16, x13, -854
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x14, x19, 1729
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x18, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 63
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x12)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x20, 63
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 10(x9)
csrrs x19, fflags, x0
csrrsi x19, dscratch0, 24
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 31
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x18, (x11)
li x11, 2415919069
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x16, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f14, f16, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 22
csrrwi x20, mcause, 25
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x17, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x18, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rdn
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 4(x8)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x18
lui x14, 630784
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x19, -5
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.lui x18, 0xffff1
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x14, (x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 2(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x18
flt.d x18, f17, f17
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x17, x17, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x15, 724992
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rtz
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 1225
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x20, x20, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x20, x13, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 25
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f20, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x17, 586
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x14, 1375
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f13, f15, f18, f18, rtz
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fltq.d x16, f18, f20
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
li x8, 2415919066
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
max x18, x13, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x11, 2415919053
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x15, -10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1309
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4507351468517461734 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 53
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x16, x19
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 1
li x16, 1140857176
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, dcsr, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x14, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1396
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
c.li x14, -7
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x16, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -1896
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 60
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x19, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x18, 42
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919064
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x15, (x9)
c.nop
c.nop
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x15
li x11, 2415919050
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x11)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f18, f15
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x16, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x19
lui x13, 614400
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x14, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x18, x20, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x16, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x18, 15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x17, x19, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x16, x18, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 10
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x14, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x15, x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x16, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x14, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f14, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
csrrsi x16, mscratch, 19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 52
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x19, x17, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 13(x9)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f15, 0x1.0p-15
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x19, -479
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f17, f17
csrrs x16, fflags, x0
fleq.d x15, f20, f16
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1852
fmaxm.s f14, f19, f17
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x15, x16, x18
csrrsi x15, time, 8
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x20, x19
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919052
li x17, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x11)
fli.s f17, 0.25
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x17, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 44
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x17
fli.s f20, 0.625
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x20
fmaxm.d f20, f14, f17
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x14, -2018
fleq.s x16, f19, f19
csrrs x20, fflags, x0
fence.tso
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x18, -689
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x14, x19, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x17
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f17, f20, f20
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 63
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1508086070916004104 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6401643953763712561 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 61
fminm.d f19, f18, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2242949923629223499 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -9025055516857572861 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
fence.i
li x8, 2415919071
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x13, (x8)
fmadd.s f14, f14, f13, f13, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1201797052 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3020425634 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3298493415 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -1980
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 12
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f17, f14, f14, f14, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x15, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 11
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 14(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x13, x17, (x8)
fli.s f13, 1.5
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x13, x14
fnmadd.d f14, f16, f14, f14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x14
fnmsub.s f19, f13, f13, f14, rtz
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x18, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x19, x15, 35
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, 1053
li x11, 2415919063
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x14, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 7(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x19, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x13, x14, 1033
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919056
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
and x14, x13, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 19
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x13, x20, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 3(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x19, x19
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 14(x8)
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x16, f17, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 15(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x19
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
li x10, 2415919037
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x17, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x13, x16, x17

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