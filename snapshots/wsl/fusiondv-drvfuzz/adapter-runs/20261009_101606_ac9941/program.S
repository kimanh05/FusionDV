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
li x13, 0xa1bcdbf64f131eef
li x14, 0x99c469c8dba829dd
li x15, 0x410bf4c50c4e9522
li x16, 0x2669d0ddaecb26a5
li x17, 0xcbe0a04307de8b8e
li x18, 0x80c5e87c290f6015
li x19, 0x9d530d05f0433962
li x20, 0x3a15d8a9d71e3f43
li x8, 0xd007ba7be11f8ee8
fmv.d.x f13, x8
li x8, 0x6e14bbd8709bfad6
fmv.d.x f14, x8
li x8, 0xd77d2bf1e64fa811
fmv.d.x f15, x8
li x8, 0xf7e89f9159a6cfc6
fmv.d.x f16, x8
li x8, 0xe264f09b2086240a
fmv.d.x f17, x8
li x8, 0xc52a050516715430
fmv.d.x f18, x8
li x8, 0x3eb00611db9323d8
fmv.d.x f19, x8
li x8, 0xb57b90610607100a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda479081eb5a2193
sd x10, 0(x9)
li x10, 0xbc9cb6df9f1736f4
sd x10, 8(x9)
li x10, 0xb4e38f4a3048919
sd x10, 16(x9)
li x10, 0xf304b10d008d521
sd x10, 24(x9)
li x10, 0xcad14125b3444dc6
sd x10, 32(x9)
li x10, 0x3756c2c7292b83c8
sd x10, 40(x9)
li x10, 0x15f32cfcdb211019
sd x10, 48(x9)
li x10, 0xeca7d133225a0492
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x20, f15, f15
csrrs x15, fflags, x0
addiw x18, x13, 176
divw x17, x15, x14
fcvt.lu.s x20, f17, rtz
csrrs x18, fflags, x0
csrrwi x20, mtval, 29
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x18, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x15, x18, -1030
li x11, 2415919066
amomin.d.aq x17, x19, (x11)
fmv.d.x f14, x18
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
froundnx.s f15, f14, rmm
csrrs x16, fflags, x0
fltq.d x16, f15, f15
csrrs x17, fflags, x0
fminm.s f13, f19, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f18, f14, dyn
csrrs x16, fflags, x0
fence.i
lui x14, 958464
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.w x19, f16
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x20, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x18
feq.s x19, f20, f16
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x15
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x13, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 7(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x19, x14, x13
fmul.s f15, f18, f13, rup
csrrs x19, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x20
fmadd.s f13, f20, f15, f15, rup
csrrs x16, fflags, x0
li x8, 2415919051
amoswap.d.rl x16, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sh3add x20, x19, x18
fltq.d x17, f13, f14
csrrs x19, fflags, x0
sh2add x20, x17, x15
slt x15, x17, x17
fcvt.s.lu f17, x13, dyn
csrrs x19, fflags, x0
fcvt.lu.d x15, f18, rup
csrrs x17, fflags, x0
divw x14, x20, x16
fmul.d f14, f18, f16, rup
csrrs x14, fflags, x0
li x12, 2415919054
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x18, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x18, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x18, (x10)
fcvt.wu.d x18, f17, rmm
csrrs x20, fflags, x0
mulw x19, x19, x20
srl x14, x15, x17
fnmsub.s f16, f18, f15, f17, rne
csrrs x19, fflags, x0
fsqrt.s f18, f19, dyn
csrrs x14, fflags, x0
fltq.s x16, f14, f14
csrrs x19, fflags, x0
fcvt.d.lu f16, x20, rne
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x16, x16
li x8, 2415919050
c.sd x13, 0(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
sub x14, x14, x14
add.uw x16, x20, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, dyn
csrrs x17, fflags, x0
fmadd.d f13, f13, f17, f17, dyn
csrrs x15, fflags, x0
csrrwi x13, mscratch, 1
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 15(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x13, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add x17, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x14, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rne
csrrs x14, fflags, x0
li x8, 2415919043
fsd f18, 14(x8)
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x16, x18, x13
fnmadd.s f18, f20, f14, f13, rtz
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
and x20, x17, x17
fle.s x20, f13, f16
csrrs x16, fflags, x0
fmin.s f16, f13, f14
csrrs x13, fflags, x0
fcvt.w.d x13, f18, rmm
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x18, (x10)
fence.i
bseti x19, x18, 43
flt.s x14, f14, f13
csrrs x16, fflags, x0
li x19, 8536599119708728055
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x16, fflags, x0
lui x16, 765952
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f18, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x17
fcvt.l.s x13, f18, rdn
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x14, fflags, x0
fcvt.s.d f20, f14, rne
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srl x18, x18, x18
srliw x14, x19, 25
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 39
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, dyn
csrrs x15, fflags, x0
flt.s x13, f17, f18
csrrs x17, fflags, x0
sext.b x16, x14
li x8, 2415919060
amomax.d.aqrl x18, x14, (x8)
divu x14, x18, x13
maxu x15, x14, x13
li x2, 2415919048
c.sdsp x17, 8(sp)
fleq.d x18, f13, f13
csrrs x20, fflags, x0
slli x14, x15, 2
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f15, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919037
lb x14, 3(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fround.d f15, f15, rne
csrrs x14, fflags, x0
c.li x14, -10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f14, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919050
amoand.d.aq x19, x19, (x8)
c.nop
fltq.s x18, f20, f18
csrrs x20, fflags, x0
xori x18, x20, 1389
li x2, 2415919042
c.lwsp x15, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
fli.d f16, 1.75
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x8)
c.mv x17, x18
fcvt.s.wu f14, x18, dyn
csrrs x20, fflags, x0
xori x14, x20, -169
xor x13, x17, x14
mulh x13, x17, x13
or x16, x14, x19
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1540943232 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f18, f17, f17, f13, rne
csrrs x16, fflags, x0
fminm.s f19, f15, f14
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x17, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x20, x15
addw x20, x18, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x15, x17, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x11, 2415919062
lb x17, 12(x11)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x9)
li x10, 2415919032
amoadd.d.aq x17, x18, (x10)
bexti x19, x19, 47
sh1add x14, x19, x19
feq.s x19, f17, f13
csrrs x17, fflags, x0
fence.i
fmaxm.d f18, f13, f14
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x19, (x10)
srliw x16, x17, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x16, x15, x14
minu x14, x16, x16
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 11(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x12)
fli.d f17, 4.0
csrrs x13, fflags, x0
li x10, 2415919067
amomax.d.aq x14, x20, (x10)
sext.b x19, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x18, (x12)
li x2, 2415919041
c.ldsp x14, 8(sp)
fence.i
fmsub.d f14, f17, f20, f20, rtz
csrrs x13, fflags, x0
fle.s x20, f14, f14
csrrs x19, fflags, x0
and x14, x15, x19
fence.i
li x11, 2415919043
c.ld x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f15, f16, rmm
csrrs x20, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 4(x9)
csrrs x18, fflags, x0
fli.d f14, 0.75
csrrs x13, fflags, x0
csrrci x19, mtval2, 23
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x18, x20
li x13, 20
csrrc x18, mcause, x13
fmaxm.d f14, f18, f19
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 3(x11)
li x12, 2415919047
lwu x14, 5(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x13, x20, 2
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x11)
c.subw x15, x13
divw x20, x15, x20
li x9, 2415919061
lwu x20, 10(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x13, x16
fmv.x.w x18, f16
csrrs x19, fflags, x0
fltq.d x19, f17, f15
csrrs x14, fflags, x0
fence.tso
li x9, 2415919038
amoadd.d x13, x16, (x9)
ori x20, x18, -755
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x19, x14
fence.i
c.li x15, -13
fcvt.l.d x16, f17, rne
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x20, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 1(x11)
fdiv.s f16, f20, f20, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x19, x16
c.andi x13, 6
fli.s f14, 0.4375
csrrs x13, fflags, x0
feq.d x14, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x13
c.ebreak
fcvt.lu.s x17, f15, rtz
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x19, fflags, x0
fle.s x16, f18, f18
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x14
fmul.s f18, f13, f16, rtz
csrrs x16, fflags, x0
c.sub x15, x14
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -8679904461453607806
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x20
li x11, 2415919045
fld f17, 11(x11)
csrrs x16, fflags, x0
fence i, r
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x10)
li x8, 2415919059
amoand.d.aq x19, x15, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x19
fmv.x.w x18, f16
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x17, (x12)
li x11, 2415919063
amoadd.d.aqrl x13, x13, (x11)
c.subw x13, x14
fmv.x.d x14, f16
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x13
froundnx.d f16, f15, rne
csrrs x20, fflags, x0
srl x14, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f14, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add.uw x16, x14, x13
li x10, 2415919059
c.sd x15, 0(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x15
srai x18, x19, 22
srliw x13, x18, 6
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x20
flt.s x13, f18, f19
csrrs x16, fflags, x0
li x2, 2415919049
c.lwsp x18, 12(sp)
fround.s f13, f17, rtz
csrrs x13, fflags, x0
remu x13, x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x19, x19
cpop x15, x14
remuw x15, x19, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x14, x15
xori x14, x20, 1491
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
binvi x15, x15, 37
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 1(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919037
amomaxu.w x19, x14, (x8)
li x20, 1090556164
csrrc x17, dcsr, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x16, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -836
fmaxm.d f16, f18, f19
csrrs x16, fflags, x0
sll x13, x20, x17
fli.s f16, 0.625
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x20, (x8)
fence.tso
fence.i
li x2, 2415919058
c.ldsp x16, 0(sp)
fmax.s f14, f13, f14
csrrs x17, fflags, x0
addiw x16, x19, 1504
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rne
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x19, (x12)
fence.i
fence.i
fence.tso
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 3(x11)
fmin.d f17, f14, f17
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x16, x15
c.addi x19, -7
li x16, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
fcvt.wu.s x19, f18, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
andi x16, x13, -1088
fcvt.s.wu f15, x18, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x15
feq.d x19, f19, f14
csrrs x20, fflags, x0
remuw x14, x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x14, 2
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x13, fflags, x0
fcvt.s.w f16, x14, dyn
csrrs x14, fflags, x0
divu x14, x17, x14
fcvt.lu.s x14, f14, dyn
csrrs x14, fflags, x0
fcvt.lu.d x20, f16, rdn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x20
fltq.s x13, f19, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f18, f15, f15
csrrs x16, fflags, x0
sltu x19, x19, x15
feq.s x13, f17, f17
csrrs x17, fflags, x0
fmax.s f16, f16, f17
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f14, f20, f13
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x16, (x11)
li x2, 2415919036
c.sdsp x14, 16(sp)
c.lui x20, 0xffffa
fround.d f15, f20, dyn
csrrs x15, fflags, x0
fltq.d x17, f20, f15
csrrs x17, fflags, x0
c.xor x15, x14
li x11, 2415919061
amomin.w x17, x18, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x14, (x10)
li x11, 2415919044
c.ld x15, 8(x11)
fence.i
feq.d x13, f18, f20
csrrs x16, fflags, x0
li x9, 2415919064
lwu x14, 12(x9)
remw x20, x17, x16
sh3add x18, x15, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
or x19, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x15, (x8)
fmaxm.s f16, f13, f14
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3501353470 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 931769190 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032
lbu x16, 14(x9)
li x8, 2415919060
amomax.d x20, x14, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 108
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
fence.i
fcvt.wu.d x19, f17, rmm
csrrs x19, fflags, x0
slliw x15, x18, 9
li x11, 2415919061
sh x17, 16(x11)
fltq.d x15, f18, f15
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fle.s x17, f17, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x18, x20, 0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 43
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x9, 2415919037
sh x15, 4(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
max x14, x13, x13
flt.d x16, f20, f13
csrrs x20, fflags, x0
li x10, 2415919058
c.ld x14, 8(x10)
sra x19, x17, x17
fcvt.d.lu f20, x18, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x13
c.nop
mulhsu x17, x14, x13
li x10, 2415919064
fsd f18, 16(x10)
csrrs x18, fflags, x0
fsgnj.d f14, f20, f13
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x11)
bclr x13, x13, x18
li x10, 2415919069
amomin.d x13, x20, (x10)
li x9, 2415919033
amoor.w.aq x15, x18, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 11
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x19, x14
fence.i
cpopw x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ctz x18, x20
fence r, irw
fmadd.s f17, f17, f13, f18, rne
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.s.lu f14, x16, rup
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x10)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x17
csrrsi x14, dscratch0, 24
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x17, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x13, fflags, x0
li x9, 2415919057
c.ld x13, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fleq.s x20, f20, f19
csrrs x20, fflags, x0
fcvt.lu.d x18, f18, dyn
csrrs x15, fflags, x0
andi x19, x15, 732
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x17
li x9, 2415919048
fsd f16, 9(x9)
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x16, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 44
maxu x19, x13, x19
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 2415919048
amoor.w.rl x20, x20, (x8)
fence.i
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x9)
li x2, 2415919036
c.swsp x19, 12(sp)
li x12, 2415919040
lbu x20, 12(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
sltiu x16, x18, -887
fcvt.d.l f19, x17, rtz
csrrs x13, fflags, x0
li x11, 2415919058
amomaxu.d.rl x16, x19, (x11)
li x12, 2415919048
amoadd.d.aqrl x17, x19, (x12)
fsub.s f16, f19, f13, rup
csrrs x17, fflags, x0
orc.b x16, x13
c.and x14, x15
fmul.s f20, f18, f16, rmm
csrrs x17, fflags, x0
fcvt.d.w f16, x15
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919058
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x18, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
c.lui x13, 0xffffb
andi x16, x15, 1106
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f15, f13, f16, f13, rdn
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x13, x17
slli.uw x19, x14, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6302583483997550025 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919057
lb x16, 8(x9)
clzw x13, x15
clzw x20, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x13, -1024
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
min x20, x15, x14
fcvtmod.w.d x13, f20, rtz
csrrs x15, fflags, x0
sra x18, x17, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
fli.s f14, 0x1.0p-4
csrrs x20, fflags, x0
li x12, 2415919048
sh x14, 9(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rdn
csrrs x18, fflags, x0
fadd.s f18, f19, f18, rtz
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 36
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 12(x8)
fcvt.s.w f19, x14, dyn
csrrs x13, fflags, x0
sltu x17, x20, x15
flt.d x20, f19, f16
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x17
fcvt.wu.d x13, f14, dyn
csrrs x19, fflags, x0
fsgnj.d f19, f18, f18
csrrs x17, fflags, x0
fleq.s x19, f19, f20
csrrs x19, fflags, x0
li x11, 2415919051
amomaxu.w x15, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
fence i, r
li x8, 2415919066
amoor.w.rl x19, x16, (x8)
c.addiw x16, -30
remw x16, x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 21
fleq.d x20, f18, f15
csrrs x14, fflags, x0
c.andi x14, -16
li x2, 2415919044
c.swsp x18, 4(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x17
fminm.d f13, f17, f14
csrrs x17, fflags, x0
cpopw x13, x19
fminm.s f18, f13, f19
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x18, 227092141203721425
csrrc x14, cycle, x18
mulw x15, x18, x16
fmin.d f20, f20, f20
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x17, x15
c.andi x13, -3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x14, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x17, x16
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x11)
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
binvi x13, x20, 14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x8)
sltiu x16, x16, -289
li x11, 2415919036
amominu.d.aq x18, x18, (x11)
li x11, 2415919067
amomaxu.w.aqrl x15, x19, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 30
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x17
min x15, x20, x13
srli x17, x13, 40
xori x19, x15, 173
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 48
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
max x18, x16, x13
addw x16, x13, x14
c.addiw x20, 8
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 30
orc.b x18, x18
li x8, 2415919041
sd x16, 2(x8)
c.subw x14, x15
li x12, 2415919043
amomax.w.aqrl x19, x18, (x12)
sh2add.uw x13, x13, x18
li x9, 2415919040
amoxor.d.aqrl x18, x15, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -16
c.ebreak
c.nop
minu x13, x17, x18
or x17, x15, x20
li x10, 2415919050
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x14, (x10)
fmsub.d f19, f14, f16, f18, dyn
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x15
li x8, 2415919051
lhu x13, 10(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6075676533827463291 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3729683296157940810 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f14, f13, f13
csrrs x14, fflags, x0
fcvt.d.lu f16, x17, dyn
csrrs x13, fflags, x0
fcvt.d.s f15, f20
csrrs x18, fflags, x0
addi x13, x13, 1030
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fcvt.wu.s x14, f16, rmm
csrrs x17, fflags, x0
sltu x18, x16, x17
sltu x19, x16, x20
c.li x20, -25
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sh3add.uw x18, x18, x17
fcvt.s.w f20, x13, rup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f19, f17, f17, f14, rmm
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x20, (x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
zext.h x18, x18
fround.s f14, f20, rtz
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
xori x18, x17, 1063
fence.i
bexti x15, x15, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919042
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x14, x16, x14
fmaxm.d f17, f20, f14
csrrs x17, fflags, x0
flt.d x17, f16, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f16, 256.0
csrrs x14, fflags, x0
fmsub.s f20, f13, f17, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 3(x12)
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 4(x8)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 2(x10)
csrrs x14, fflags, x0
remu x16, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x17, 1976
froundnx.s f18, f14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919067
amomin.w x17, x14, (x10)
clzw x19, x19
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 9(x8)
fcvt.s.lu f15, x14, rdn
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x18, (x12)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 4(x12)
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x19, x13
fminm.s f15, f15, f14
csrrs x13, fflags, x0
fmsub.d f20, f16, f14, f13, rne
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x17
fadd.s f13, f20, f16, rne
csrrs x15, fflags, x0
li x12, 2415919049
amoor.w.aqrl x16, x17, (x12)
fminm.d f17, f15, f19
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x14, (x9)
li x12, 2415919044
sw x15, 12(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 50
li x12, 2415919059
ld x16, 4(x12)
li x11, 2415919036
sh x15, 14(x11)
csrrsi x16, instret, 25
li x9, 2415919045
amoxor.d x19, x15, (x9)
sltiu x18, x19, -951
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rmm
csrrs x19, fflags, x0
li x9, 2415919071
amomax.d.aqrl x15, x14, (x9)
fnmadd.s f17, f16, f19, f20, rmm
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
li x11, 2415919032
lh x15, 13(x11)
fence iw, or
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x19, (x11)
bset x14, x17, x20
fmsub.d f18, f16, f16, f20, rup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x13, f17, f17
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x18, x20
ctzw x20, x14
sraw x13, x13, x14
li x10, 2415919067
c.sd x13, 0(x10)
fminm.d f15, f14, f19
csrrs x17, fflags, x0
li x9, 2415919056
lbu x13, 16(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x16, (x10)
fsub.s f13, f17, f13, dyn
csrrs x13, fflags, x0
fcvt.d.lu f20, x13, dyn
csrrs x14, fflags, x0
binvi x14, x15, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.s f20, f16, rmm
csrrs x14, fflags, x0
c.lui x16, 0xfffee
fminm.s f13, f15, f13
csrrs x17, fflags, x0
fli.s f17, 32768.0
csrrs x20, fflags, x0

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