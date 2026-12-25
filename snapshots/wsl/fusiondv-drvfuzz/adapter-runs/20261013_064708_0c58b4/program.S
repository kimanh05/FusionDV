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
li x13, 0x4009709727203d00
li x14, 0xeecde1f9a8ac1db1
li x15, 0x2a6c65f634caab6d
li x16, 0xe6cebaf5fd5c9df0
li x17, 0x5eb86608b8724a9
li x18, 0x80d58d79b291866f
li x19, 0xe7d39fc11f1dfb33
li x20, 0xbf15833c621f6b3c
li x8, 0x76e75e69172b7fcd
fmv.d.x f13, x8
li x8, 0x7505502e731a1521
fmv.d.x f14, x8
li x8, 0x370091d008fd867f
fmv.d.x f15, x8
li x8, 0x4a39edd047e1f63c
fmv.d.x f16, x8
li x8, 0x3ebdebc81d08c963
fmv.d.x f17, x8
li x8, 0xbb07bc0c1839d703
fmv.d.x f18, x8
li x8, 0x8f4f4780c5e9902d
fmv.d.x f19, x8
li x8, 0xa89e28d0fbf6453b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2e92e1c79459916f
sd x10, 0(x9)
li x10, 0x4cb3a627be0c0e33
sd x10, 8(x9)
li x10, 0x80cb11917a40f5a5
sd x10, 16(x9)
li x10, 0x87a2fb1c3143fe8d
sd x10, 24(x9)
li x10, 0x4db5de9ccf274515
sd x10, 32(x9)
li x10, 0x4561f414f6e02291
sd x10, 40(x9)
li x10, 0xd48ec6235bbe5ddc
sd x10, 48(x9)
li x10, 0x35cc1a76814f108
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.d f20, f14, rdn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
mulh x18, x15, x20
sraiw x14, x17, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x20
li x8, 2415919032
amomax.d.aq x16, x19, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
li x10, 2415919043
amomaxu.d.aqrl x17, x20, (x10)
c.srai x15, 49
fence ir, rw
sllw x14, x17, x14
fclass.s x14, f19
csrrs x13, fflags, x0
fence.tso
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
add x17, x14, x16
fcvt.wu.s x18, f18, dyn
csrrs x14, fflags, x0
fsqrt.d f19, f19, rtz
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
fminm.d f20, f13, f17
csrrs x16, fflags, x0
c.lui x19, 0xffffb
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f18, f20, f16
csrrs x20, fflags, x0
fmadd.d f19, f14, f14, f16, rup
csrrs x17, fflags, x0
srli x14, x19, 57
bset x14, x14, x19
fmv.x.d x16, f19
csrrs x13, fflags, x0
fcvt.s.lu f13, x20, rup
csrrs x13, fflags, x0
sh3add.uw x14, x15, x14
fcvt.d.l f18, x16, dyn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x14, (x12)
fsgnjx.s f19, f15, f13
csrrs x17, fflags, x0
minu x20, x18, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x20
li x16, -5096810469030284017
csrrw x16, dscratch0, x16
sltiu x15, x13, -1241
fcvt.s.d f18, f16, dyn
csrrs x18, fflags, x0
clzw x18, x19
fli.d f13, 1.0
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rdn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x20, x15
fli.d f19, 0x1.0p-7
csrrs x19, fflags, x0
fcvt.wu.s x16, f14, rup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2450454616 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2410750752 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919048
amoxor.w.aq x15, x16, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
add x13, x20, x15
fcvt.s.d f14, f20, dyn
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x20
fmadd.s f19, f18, f18, f14, dyn
csrrs x20, fflags, x0
binv x13, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x19, 1108
li x18, 1 # SDModel boundary_value: integer boundary operand
add x16, x18, x13
fsub.d f17, f20, f19, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, 28
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x19, (x8)
li x12, 2415919038
amomaxu.d.aqrl x19, x16, (x12)
flt.d x19, f20, f13
csrrs x17, fflags, x0
mulw x15, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
fcvt.d.wu f14, x16
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 4
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x17
li x12, 2415919050
amomin.d.aqrl x17, x20, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x17, (x9)
bexti x13, x20, 30
divu x15, x18, x17
divu x20, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x14
csrrci x17, frm, 22
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919057
c.swsp x15, 8(sp)
fsgnjx.d f15, f13, f19
csrrs x13, fflags, x0
li x2, 2415919032
c.swsp x20, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919035
fsd f19, 15(x9)
csrrs x17, fflags, x0
fminm.s f17, f15, f13
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x20, (x9)
zext.h x18, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
fcvt.s.l f19, x13, dyn
csrrs x15, fflags, x0
fence io, iow
fence.tso
lui x14, 659456
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x20, f17
csrrs x15, fflags, x0
li x12, 2415919063
lwu x13, 16(x12)
fdiv.d f20, f18, f15, rne
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x16, f19, rtz
csrrs x18, fflags, x0
c.ebreak
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x8, 2415919052
fsd f15, 11(x8)
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x14, x14
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f13, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x18, f19, f19
csrrs x19, fflags, x0
binvi x16, x18, 13
li x11, 2415919056
lw x13, 4(x11)
li x8, 2415919043
amoadd.d.rl x14, x18, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x19, 185
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x19, 1001
c.subw x15, x14
flt.s x13, f16, f19
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x20, x19
fadd.s f14, f17, f17, rdn
csrrs x16, fflags, x0
fmv.x.w x14, f17
csrrs x14, fflags, x0
fcvt.d.wu f13, x18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919045
sh x18, 13(x11)
li x8, 2415919062
fsd f16, 16(x8)
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x20, (x10)
remuw x17, x20, x15
li x9, 2415919058
amomin.d.aqrl x20, x19, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.subw x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x13
ori x19, x15, 1936
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x16, -1396
fmax.d f17, f19, f20
csrrs x16, fflags, x0
sll x16, x13, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x9, 2415919054
amomaxu.d x16, x14, (x9)
zext.h x13, x14
sext.h x16, x15
froundnx.d f18, f16, rmm
csrrs x18, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x8, 2415919047
amominu.d.rl x19, x18, (x8)
fmaxm.s f13, f20, f14
csrrs x20, fflags, x0
slliw x16, x20, 29
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x19, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 2040
fclass.d x20, f13
csrrs x18, fflags, x0
bseti x19, x13, 6
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x17, 32
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 4(x9)
csrrs x14, fflags, x0
binv x15, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srliw x18, x18, 24
li x10, 2415919043
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x15, (x10)
fcvtmod.w.d x16, f14, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919071
sh x13, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x14
fsgnjx.d f20, f16, f20
csrrs x13, fflags, x0
li x9, 2415919062
lw x18, 12(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x16, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x20, 62
c.and x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x9)
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f13, f16, f16, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 26
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 11(x11)
maxu x17, x19, x18
srliw x18, x13, 26
max x14, x19, x16
sltu x13, x17, x15
li x12, 2415919056
amoor.d x19, x16, (x12)
c.addw x14, x14
bexti x17, x19, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 26
fence.i
mul x18, x17, x18
fcvtmod.w.d x18, f14, rtz
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f15, f18, f17, f18, rtz
csrrs x17, fflags, x0
fcvt.s.lu f20, x17, dyn
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 17
fcvt.wu.s x13, f13, rdn
csrrs x14, fflags, x0
sraiw x13, x13, 26
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 7(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x16, x20, 43
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x14
addi x16, x14, 1169
fsqrt.s f13, f17, rtz
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, dyn
csrrs x14, fflags, x0
li x2, 2415919050
c.sdsp x19, 16(sp)
divu x16, x15, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x16
c.mv x19, x14
fcvt.l.d x16, f18, rne
csrrs x19, fflags, x0
fsqrt.d f16, f19, rmm
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x19, (x10)
srliw x18, x17, 20
li x12, 2415919044
sd x16, 9(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 55
fence.tso
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f19, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x17, x17, x14
fminm.s f14, f19, f16
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x18, (x10)
fnmsub.s f17, f18, f18, f19, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 25
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 12(x11)
csrrs x13, fflags, x0
li x9, 2415919045
amoor.d.aq x17, x14, (x9)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 11(x12)
or x13, x19, x18
fsgnjn.s f17, f20, f13
csrrs x15, fflags, x0
remu x19, x19, x19
fmul.s f17, f19, f15, dyn
csrrs x13, fflags, x0
ctz x16, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x15
c.ebreak
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, dyn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rtz
csrrs x15, fflags, x0
fcvt.d.s f19, f16
csrrs x13, fflags, x0
li x8, 2415919047
sh x18, 0(x8)
li x9, 2415919033
sb x18, 16(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x15, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x13, x19
lui x20, 872448
li x10, 2415919054
c.sd x15, 16(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1130
fli.s f20, 4.0
csrrs x18, fflags, x0
fsqrt.d f15, f14, rne
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
sh2add x14, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919056
sw x17, 14(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x17, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x16, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x15
lui x16, 749568
bclri x14, x18, 7
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x15, 35
fsgnj.d f14, f15, f18
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x17, (x12)
fsgnjn.d f19, f20, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x14, x18
add x16, x13, x16
li x2, 2415919069
c.sdsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 61
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x13, x13
li x10, 2415919043
fsw f17, 11(x10)
csrrs x18, fflags, x0
fcvt.d.s f15, f14
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x13, (x12)
li x12, 2415919054
c.sd x15, 8(x12)
mulh x16, x16, x18
fdiv.s f18, f20, f14, dyn
csrrs x16, fflags, x0
fli.d f17, 1.5
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 34
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x19
slti x16, x19, -1756
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f17, f17, f18, f18, rne
csrrs x20, fflags, x0
fmsub.d f15, f15, f16, f18, rup
csrrs x16, fflags, x0
lui x14, 532480
c.addi16sp sp, 16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 51
fmv.x.d x13, f19
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
sraiw x14, x19, 18
li x17, 135
csrrw x13, fcsr, x17
li x9, 2415919065
amomin.w x20, x18, (x9)
bset x14, x15, x18
li x12, 2415919039
amomax.d.aq x17, x15, (x12)
fltq.d x14, f18, f13
csrrs x14, fflags, x0
fcvt.wu.d x17, f17, rmm
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x11)
fmv.d.x f16, x19
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 9(x12)
c.addi16sp sp, 16
c.xor x15, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x20, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x14
fcvt.w.s x16, f18, rne
csrrs x14, fflags, x0
c.mv x18, x15
fcvt.s.d f13, f20, rdn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x14, x19
ctz x18, x14
li x9, 2415919057
amomaxu.w.rl x19, x16, (x9)
fcvt.s.lu f20, x16, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x18
flt.s x14, f15, f20
csrrs x20, fflags, x0
fround.d f15, f18, rmm
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x17, x13, (x9)
li x12, 2415919044
lh x18, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x15, f20, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x15, x18, x16
fmax.d f17, f20, f20
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
fcvt.d.lu f15, x17, dyn
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 7(x10)
c.and x14, x15
fltq.d x16, f20, f18
csrrs x15, fflags, x0
c.li x13, 15
fdiv.d f19, f15, f15, rup
csrrs x14, fflags, x0
sext.b x18, x17
li x10, 2415919057
c.sw x15, 4(x10)
li x12, 2415919051
fsw f15, 9(x12)
csrrs x13, fflags, x0
fcvt.wu.d x15, f15, rtz
csrrs x15, fflags, x0
slliw x19, x15, 23
fleq.s x20, f14, f17
csrrs x14, fflags, x0
binvi x14, x15, 39
xor x14, x17, x16
fsub.s f14, f17, f16, dyn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x19
li x2, 2415919042
c.sdsp x20, 16(sp)
add.uw x15, x18, x16
fence.i
fminm.d f15, f18, f15
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x9)
csrrs x14, fflags, x0
fcvt.w.s x15, f18, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fmul.s f14, f19, f13, rdn
csrrs x15, fflags, x0
fmsub.s f19, f18, f17, f16, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f18, x18
csrrs x14, fflags, x0
addi x16, x13, 216
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x17, x15
li x18, 0
csrrw x15, fflags, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x17
fclass.s x16, f20
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fltq.d x16, f18, f18
csrrs x14, fflags, x0
fcvt.s.lu f15, x20, dyn
csrrs x13, fflags, x0
c.and x15, x13
li x2, 2415919036
c.ldsp x14, 16(sp)
zext.h x16, x15
c.addiw x15, 10
srlw x16, x17, x15
fsgnj.s f18, f20, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fmin.d f20, f20, f20
csrrs x14, fflags, x0
fcvt.d.lu f16, x15, dyn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 1337
or x13, x18, x18
sh3add x18, x15, x13
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x14
clzw x17, x16
xori x15, x16, 1380
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
add x17, x19, x16
and x18, x18, x14
fence.i
sh3add.uw x19, x20, x18
mulhsu x19, x14, x13
feq.d x13, f18, f14
csrrs x16, fflags, x0
flt.s x17, f14, f20
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 59
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919040
fld f19, 15(x8)
csrrs x14, fflags, x0
fsgnj.d f18, f13, f16
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 6(x10)
csrrs x14, fflags, x0
li x10, 2415919071
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rmm
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x13, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x13, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x19, x18, 1720
c.nop
c.addw x14, x14
fsgnjx.s f16, f19, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919049
amoor.w.rl x17, x17, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 11
and x18, x19, x15
fmul.s f14, f20, f20, rtz
csrrs x19, fflags, x0
fltq.s x13, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x11)
xori x14, x17, 277
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 6(x8)
csrrs x18, fflags, x0
xori x20, x13, -810
bclri x14, x19, 31
cpop x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x18, x13, 127
li x12, 2415919067
amoadd.w.rl x16, x18, (x12)
li x11, 2415919035
amoand.d.rl x15, x18, (x11)
fli.d f13, 1.5
csrrs x17, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x14, (x10)
c.mv x18, x17
fmadd.s f15, f15, f14, f14, rup
csrrs x17, fflags, x0
fcvt.s.w f18, x17, rne
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 29
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x18, x13
li x12, 2415919057
sd x15, 3(x12)
fle.s x20, f17, f18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x2, 2415919046
c.ldsp x15, 8(sp)
mulhu x13, x17, x13
li x11, 2415919071
sd x15, 11(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add x15, x13, x20
fcvt.l.d x18, f18, rdn
csrrs x13, fflags, x0
sraw x17, x14, x17
add x16, x18, x13
c.addi x20, -2
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x17, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x20, x20, x17
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x20
addiw x15, x16, -706
li x8, 2415919040
c.sw x14, 16(x8)
fmsub.d f13, f14, f17, f14, rup
csrrs x15, fflags, x0
lui x14, 913408
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rmm
csrrs x19, fflags, x0
fleq.d x17, f15, f16
csrrs x20, fflags, x0
mulhsu x19, x20, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add.uw x17, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x18
fclass.s x19, f14
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 31
fsub.s f19, f20, f15, rdn
csrrs x15, fflags, x0
fcvt.l.s x17, f17, dyn
csrrs x17, fflags, x0
fsqrt.d f15, f17, rup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 16
mulh x17, x18, x17
fle.d x18, f15, f19
csrrs x18, fflags, x0
fminm.s f14, f16, f20
csrrs x13, fflags, x0
fmadd.s f16, f14, f15, f18, dyn
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
fence.tso
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
bext x20, x13, x14
fleq.d x13, f13, f13
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5566872436556746327 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3193799595343936651 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f15, x16, dyn
csrrs x19, fflags, x0
fcvt.w.d x15, f16, rup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x17, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x17, x20
c.addiw x17, 27
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x20, x16
li x11, 2415919064
amoxor.d.aqrl x14, x13, (x11)
clzw x16, x18
fence.i
clz x17, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
mulh x14, x20, x17
csrrsi x13, frm, 24
fcvt.s.wu f15, x16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
clz x16, x14
li x12, 2415919049
amominu.d.aq x20, x19, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -1016
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919036
amomax.d.rl x20, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.addiw x14, -15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x17, (x10)
c.addw x13, x14
sh2add.uw x17, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 8(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x14, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x13, 39
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, -1233
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x20, x16, 1759
fclass.d x15, f16
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x15
fleq.d x15, f16, f20
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x19, (x10)
slli.uw x20, x14, 61
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 422923931 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4221452651 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f20, f15, f19, dyn
csrrs x15, fflags, x0
fsgnj.s f15, f17, f20
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 13(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 248553482044525533 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4838497371790846072 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.or x14, x15
li x12, 2415919065
lb x18, 15(x12)
fence.i
fsgnj.d f20, f17, f15
csrrs x19, fflags, x0
slli x13, x19, 11
li x12, 2415919034
c.lw x14, 4(x12)
fcvt.d.s f15, f20
csrrs x14, fflags, x0
sllw x17, x17, x16
slliw x18, x14, 24
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rmm
csrrs x19, fflags, x0
li x8, 2415919052
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x13, (x8)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 10(x8)
li x8, 2415919055
lh x20, 4(x8)
li x11, 2415919035
amomin.d.rl x18, x15, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -328
li x9, 2415919066
lbu x19, 9(x9)
li x12, 2415919032
amoand.d.rl x13, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919070
c.ldsp x17, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.d x19, f18, f14
csrrs x17, fflags, x0
fcvt.w.s x20, f20, dyn
csrrs x13, fflags, x0
fence.i
li x2, 2415919047
c.lwsp x13, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x8, 2415919044
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x14, (x8)
srl x13, x16, x15
li x11, 2415919044
amoand.d.aqrl x15, x19, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
xor x18, x13, x13
li x12, 2415919066
fld f17, 15(x12)
csrrs x15, fflags, x0
li x11, 2415919039
amoadd.d.aqrl x17, x13, (x11)
c.ebreak
div x17, x16, x14
fcvt.d.wu f13, x16
csrrs x19, fflags, x0
addw x15, x20, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x20
li x11, 2415919060
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 11(x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 16(x10)
li x10, 2415919052
sw x15, 14(x10)
sraw x17, x13, x20
li x9, 2415919048
sd x16, 5(x9)
fcvtmod.w.d x17, f16, rtz
csrrs x15, fflags, x0
c.andi x13, -22
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 11(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 5
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x19, (x9)
xor x16, x13, x18
fence iw, io
bclr x18, x17, x13
li x8, 2415919064
ld x17, 1(x8)
li x10, 2415919057
fld f14, 8(x10)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x17, x13, x14
fmul.s f19, f14, f14, rtz
csrrs x13, fflags, x0
c.addw x14, x15
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 11(x9)
csrrs x17, fflags, x0
sext.h x14, x16
fle.s x13, f17, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 0.4375
csrrs x15, fflags, x0
srli x16, x16, 5
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 8(x9)
sll x19, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 38
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x14, x14, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -17
divuw x14, x18, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x15
ctzw x19, x16
li x9, 2415919042
ld x19, 6(x9)
fsgnjn.s f20, f17, f15
csrrs x16, fflags, x0
li x9, 2415919044
amoxor.d.rl x15, x13, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
max x14, x16, x15
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x19
c.add x18, x16
addiw x14, x13, -1216
fcvt.d.lu f17, x18, rne
csrrs x20, fflags, x0
c.ebreak
bclr x18, x16, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x19, 2021
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x16, f14, f18
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x20
fsgnj.s f15, f13, f16
csrrs x15, fflags, x0
fmaxm.s f17, f19, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f17, f14, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rne
csrrs x16, fflags, x0
addiw x19, x16, 166
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x18
fcvt.wu.s x19, f17, dyn
csrrs x13, fflags, x0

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