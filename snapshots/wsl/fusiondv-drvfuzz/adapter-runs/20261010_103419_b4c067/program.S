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
li x13, 0x1a29b76a4f7edd98
li x14, 0xd5b002f01b615b79
li x15, 0x5aa00946b73c1973
li x16, 0xe8ec5b4770661570
li x17, 0xf6133a693f5f1442
li x18, 0x2791a198b9a63839
li x19, 0xbada861507662128
li x20, 0x50cb859efad19046
li x8, 0xb09855a006cec81f
fmv.d.x f13, x8
li x8, 0xfe0e7f41cfa68889
fmv.d.x f14, x8
li x8, 0x84f9743b39a614ce
fmv.d.x f15, x8
li x8, 0x54f90d244e7a9b72
fmv.d.x f16, x8
li x8, 0x7cbdb7562d0f239c
fmv.d.x f17, x8
li x8, 0x1fbfc26f53d5cc1d
fmv.d.x f18, x8
li x8, 0x81ccfac3978ca44f
fmv.d.x f19, x8
li x8, 0x634f40467398c9c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4a1b46eab14da508
sd x10, 0(x9)
li x10, 0x7fcd9e695153ef99
sd x10, 8(x9)
li x10, 0x420a5a3fad8034f1
sd x10, 16(x9)
li x10, 0x7d5a8ce777d23990
sd x10, 24(x9)
li x10, 0x63b53b28659a722c
sd x10, 32(x9)
li x10, 0xcdbe8cf94ba1561d
sd x10, 40(x9)
li x10, 0xc66a2ea1177f8573
sd x10, 48(x9)
li x10, 0xc8fad0f58578322a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.d f19, inf
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x10)
csrrs x13, fflags, x0
li x18, 1012477370457076446
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x18
fminm.s f20, f17, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x15, -27
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 40
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f15, f15
csrrs x14, fflags, x0
fleq.s x20, f13, f13
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x20, -1265
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x19, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x17
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 14(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x14, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x14, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x16, x17, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x11)
fminm.s f19, f17, f15
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, dyn
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 48
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x15, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x20, (x10)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 12(x10)
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x20, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 16(x8)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 7(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 12
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 3(x9)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 8(x10)
csrrs x15, fflags, x0
c.nop
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x16, 4
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x14
c.li x16, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 6
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x15, (x11)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fmaxm.d f13, f18, f18
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f17, f14, f20
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 12(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
fence irw, w
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x18, -454
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x17
c.li x13, 8
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x19, (x11)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 26
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -5386392623383606006
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fmaxm.d f17, f13, f17
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
and x14, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence r, iw
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 58
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 6(x12)
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x12, 2415919071
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x14, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x18, x19, -595
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x13, x20, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
or x16, x17, x14
c.lui x18, 0xfffe6
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 15(x12)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xfffe1
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x17, x17, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x18, x17, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 36
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f14, 2.0
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x19, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x19, -1019
fle.s x19, f13, f13
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 15(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x13, x17, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
min x19, x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x16, x16, 47
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x18, (x10)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 56
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x16, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x14, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x13, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
max x19, x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x19, x20
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 10
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x19, x19
fli.d f13, nan
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, -21
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x16, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x18, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x15, x20
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x18, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rne
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 9(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x13, x15, -369
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x19, x14, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x20, x19, x19
li x8, 2415919071
li x16, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x18, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x10)
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x15, 0xffffa
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x13, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x13, x17, 27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1294
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x16, f18, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x13, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x19, x18
fli.d f17, 1.0
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x14, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919071
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x20, (x9)
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 35
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, dyn
csrrs x15, fflags, x0
fminm.d f16, f15, f16
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x15, (x12)
fmadd.s f15, f19, f17, f17, dyn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x17, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x13, (x10)
fmin.s f13, f17, f17
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 36
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x15, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 4
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x13
fence.i
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 48
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f17, f20, f20
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x20
fence i, iw
li x18, -1 # SDModel boundary_value: integer boundary operand
srli x18, x18, 37
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x16
csrrci x13, fcsr, 20
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 3(x9)
csrrs x19, fflags, x0
fli.d f19, 2.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f20, f15, f20, f20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x18, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x17, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fnmadd.d f16, f18, f14, f14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x18, x17
li x11, 2415919052
li x18, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x20, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x18, 46
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1105
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 14
fmaxm.d f19, f20, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 8(x8)
lui x18, 610304
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x15, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x17
fence.i
fmsub.s f14, f15, f15, f13, rup
csrrs x17, fflags, x0
fence.i
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 10(x10)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f17, f16, f18, f18, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1067
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
c.li x16, 25
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x14, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x18, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rdn
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1953
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x16, -28
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x20, -1816
fmaxm.s f20, f16, f19
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, 1535
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x15, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x17, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 40
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
add x20, x18, x15
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x15, 7471407076456580506
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 71
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x15, (x12)
fsgnjx.d f13, f13, f13
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x17, (x9)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 3(x9)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 14(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x9)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, frm, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x15, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rtz
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x18, -1082
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x15, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6019963113685688519 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2677706758558772667 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x17, 8
c.li x13, -1
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x16
fsgnjn.s f17, f15, f15
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1208
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 7(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x15, x13, 27
fli.s f18, 16.0
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x16, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, dyn
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x13
li x9, 2415919068
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x15, (x9)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 9(x9)
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 7(x8)
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rne
csrrs x19, fflags, x0
fmax.s f17, f20, f20
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 43
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -1511
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f20, f19, f13
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 21
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
fsgnjn.d f17, f15, f15
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919067
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x16, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x15, (x8)
c.li x19, -19
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 46
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x18, 18
fmin.s f16, f20, f20
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x17, x17, 32
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x18, x19, 57
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f20, f19, f17
csrrs x15, fflags, x0
fence ow, io
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, 19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x10, 2415919049
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x16, (x10)
li x11, 2415919060
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x14, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 29
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x15, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, rmm
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f18, f13
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x18, x19, x15
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x10)
csrrs x18, fflags, x0
fminm.s f18, f18, f14
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x16, x16, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x13
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 9(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1224853605 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3530884711 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x18
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 2(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x16, x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x13, 4
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x13
fmaxm.d f20, f20, f17
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x13
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 15(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x20, x14, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x14, (x10)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x17
fli.d f19, 0x1.0p-15
csrrs x17, fflags, x0
fli.s f19, 0x1.0p-3
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 4(x8)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x17, (x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x16
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 6(x9)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 9(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 45
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -122
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, -2037
fltq.s x17, f15, f14
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x19, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x17, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x17, 847
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x16, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 27
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x13
fminm.d f18, f16, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x18, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x17, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x20
li x9, 2415919065
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x20
lui x18, 286720
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x20, 5774181540203801919
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x15, instret, 3
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x16, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x13
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x19, x17, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rne
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x13, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, 25
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x14, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x13, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, rdn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x15, 59
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fli.s f20, 1.75
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x18, 9
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x13, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x15, (x11)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x16, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x15, x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 2
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x20, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 41
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x17, fflags, x0
csrrwi x18, dscratch0, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x14, x16, 6
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x19
fli.s f19, 16.0
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x8)
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x19
fence.tso
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 9
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
fleq.d x18, f20, f16
csrrs x16, fflags, x0
li x13, -4249009734689191813
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 9(x11)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f20, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x16, -1255
fsub.d f13, f18, f18, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f18, f15, f13
csrrs x15, fflags, x0
csrrsi x18, dscratch0, 27
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x19
fltq.s x16, f14, f18
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x14, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x18, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x14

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