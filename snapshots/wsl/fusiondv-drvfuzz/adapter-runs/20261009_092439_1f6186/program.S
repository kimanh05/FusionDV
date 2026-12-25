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
li x13, 0x1837292dc8cbf285
li x14, 0xb388b0a7f6830cf3
li x15, 0x407588050f4831c1
li x16, 0xe4b008446f19d78f
li x17, 0x4ec17b7ba3ee1a0b
li x18, 0xd3a52705378b6491
li x19, 0xfe6ed8e800bc016a
li x20, 0xd9ee52bdac3f7dd0
li x8, 0x102ac229d14aaa4e
fmv.d.x f13, x8
li x8, 0x684a2547635e8a48
fmv.d.x f14, x8
li x8, 0xa6645da0a86ae13c
fmv.d.x f15, x8
li x8, 0x4c2525c167051852
fmv.d.x f16, x8
li x8, 0xf38135679acc126c
fmv.d.x f17, x8
li x8, 0x23ad29c380a65379
fmv.d.x f18, x8
li x8, 0xdcd4fd4ab1ed8d7c
fmv.d.x f19, x8
li x8, 0x9a1203b0f6424672
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeef081371cbd2922
sd x10, 0(x9)
li x10, 0x16f2bec134a3cb54
sd x10, 8(x9)
li x10, 0xb5dda43035546a88
sd x10, 16(x9)
li x10, 0xa0d5d4ab83664c47
sd x10, 24(x9)
li x10, 0xe68b02ff1cb3fda6
sd x10, 32(x9)
li x10, 0xb7fe37cfb09d7923
sd x10, 40(x9)
li x10, 0x3061d7110bacfc06
sd x10, 48(x9)
li x10, 0x62832550a61b3da8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
xor x15, x20, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rtz
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f14, f17, f16
csrrs x17, fflags, x0
c.lui x14, 0x1d
fcvt.d.lu f20, x19, rne
csrrs x18, fflags, x0
fcvt.d.lu f13, x17, rtz
csrrs x19, fflags, x0
c.lui x15, 0x1a
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 19
bset x14, x19, x18
srliw x19, x19, 31
fnmsub.d f15, f15, f17, f16, rup
csrrs x18, fflags, x0
subw x16, x18, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x16, x19
sh3add.uw x19, x19, x18
mulhu x16, x14, x18
li x8, 2415919067
lbu x18, 13(x8)
li x2, 2415919047
c.sdsp x19, 0(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 20
add.uw x15, x14, x15
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x8)
fsgnj.s f18, f19, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ir, or
max x15, x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x20
lui x19, 753664
c.ebreak
fence ir, iow
sltiu x16, x15, -562
remw x13, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x15, x14, x19
fcvt.l.s x13, f18, rne
csrrs x18, fflags, x0
li x10, 2415919044
c.sd x15, 0(x10)
fround.s f18, f13, dyn
csrrs x16, fflags, x0
fleq.s x19, f16, f15
csrrs x17, fflags, x0
c.srai x13, 57
fcvt.lu.s x19, f20, rmm
csrrs x19, fflags, x0
li x2, 2415919035
c.sdsp x19, 0(sp)
fltq.s x15, f18, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919034
c.lwsp x15, 0(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x15, x20, x16
c.andi x15, 5
fsgnj.d f17, f17, f20
csrrs x16, fflags, x0
li x11, 2415919036
amoadd.w x16, x19, (x11)
fmax.d f17, f13, f13
csrrs x15, fflags, x0
fmaxm.d f16, f14, f18
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x13
li x8, 2415919044
amomin.w.rl x17, x20, (x8)
li x11, 2415919054
amomax.d.rl x19, x19, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
max x20, x20, x19
fmadd.s f13, f16, f18, f20, rdn
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
c.addi x17, -15
min x15, x14, x18
fence o, w
li x2, 2415919053
c.swsp x17, 0(sp)
fence.i
fcvtmod.w.d x14, f19, rtz
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f18, f18, f18
csrrs x17, fflags, x0
fmv.x.d x18, f20
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f15, x20
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x13, fflags, x0
fmaxm.s f15, f15, f18
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x14, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x15, (x9)
fence.i
li x9, 2415919062
amomax.w.aqrl x18, x15, (x9)
c.add x20, x14
fcvtmod.w.d x19, f16, rtz
csrrs x16, fflags, x0
bext x15, x15, x18
li x10, 2415919067
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x10)
divw x13, x16, x14
li x8, 2415919053
amoxor.w.aqrl x18, x19, (x8)
c.or x13, x15
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rne
csrrs x17, fflags, x0
fsgnj.s f16, f20, f17
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
csrrci x16, mcause, 12
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 45
csrrw x16, fcsr, x15
sh3add.uw x15, x19, x18
csrrci x15, fcsr, 18
fdiv.s f19, f17, f17, rdn
csrrs x15, fflags, x0
srai x16, x13, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x16, 0x10
fence.i
sext.h x14, x13
li x10, 2415919038
lwu x14, 6(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x19, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
binv x15, x19, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x18, x14
fence.i
li x9, 2415919033
amominu.w.aqrl x14, x13, (x9)
fleq.d x17, f13, f17
csrrs x17, fflags, x0
rem x18, x16, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x11)
li x18, -2616476529541344223
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x14, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
fmv.d.x f19, x16
csrrs x18, fflags, x0
bclri x18, x17, 26
li x11, 2415919043
amoor.d x19, x20, (x11)
c.nop
sllw x19, x19, x20
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x17
froundnx.s f20, f16, rtz
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x2, 2415919043
c.sdsp x15, 8(sp)
slt x20, x19, x19
li x8, 2415919034
amoswap.w.aq x20, x17, (x8)
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.s x15, f13
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x13, 45
fli.d f18, 16.0
csrrs x17, fflags, x0
fmaxm.s f13, f16, f20
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x9, 2415919057
fld f18, 4(x9)
csrrs x17, fflags, x0
li x11, 2415919068
amoand.w.aqrl x18, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srai x17, x19, 0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x16
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x19, x19, (x9)
fmul.d f13, f14, f18, rdn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x13, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, 1233
fclass.d x15, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x9)
binv x17, x15, x13
c.nop
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
min x15, x18, x15
c.mv x16, x17
xor x13, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x13, x18
li x9, 2415919055
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x17, (x9)
fmaxm.d f19, f13, f16
csrrs x16, fflags, x0
li x11, 2415919050
c.sd x14, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x17
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 5(x12)
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 9(x11)
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
addi x20, x16, 221
fmv.x.w x19, f20
csrrs x19, fflags, x0
fround.s f13, f17, rmm
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x17, x20, -1502
fmin.s f13, f20, f16
csrrs x20, fflags, x0
fltq.d x16, f19, f17
csrrs x18, fflags, x0
mulw x17, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1841
li x12, 2415919041
amoswap.w.aq x16, x18, (x12)
sext.h x20, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x15
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fnmadd.s f16, f18, f18, f16, rdn
csrrs x14, fflags, x0
li x12, 2415919065
c.ld x13, 8(x12)
fcvt.d.w f19, x13
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f18, x13
csrrs x17, fflags, x0
c.xor x14, x13
fsgnjx.s f14, f18, f14
csrrs x13, fflags, x0
fmaxm.d f13, f14, f18
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x19, x17, x17
fadd.d f13, f18, f19, rdn
csrrs x17, fflags, x0
andi x14, x17, 636
fmax.d f15, f13, f13
csrrs x13, fflags, x0
fmadd.s f13, f19, f19, f13, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1985
li x11, 2415919071
amoswap.w.aqrl x15, x13, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 50
feq.d x14, f15, f20
csrrs x19, fflags, x0
li x10, 2415919062
sb x20, 2(x10)
fcvt.d.lu f13, x18, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x15
fcvt.d.w f16, x19
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sh3add.uw x19, x18, x13
divuw x13, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x17, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x14
fcvt.d.wu f19, x14
csrrs x20, fflags, x0
li x9, 2415919069
lh x20, 0(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, -19
fsgnj.s f14, f14, f15
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x13, x14
fcvt.l.d x18, f15, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x20, x16
slli.uw x19, x15, 32
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 24
zext.h x14, x14
fsgnjn.s f16, f13, f20
csrrs x15, fflags, x0
bexti x15, x13, 47
fcvt.d.w f18, x19
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x18, x20, x17
fminm.s f20, f18, f15
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 8(x11)
li x10, 2415919071
amoor.d.aq x20, x18, (x10)
fcvt.d.w f19, x20
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x14, 31
fmsub.d f20, f15, f13, f20, dyn
csrrs x13, fflags, x0
remuw x18, x16, x14
max x17, x13, x15
fcvt.w.s x15, f14, rtz
csrrs x17, fflags, x0
fcvt.wu.d x19, f15, rmm
csrrs x15, fflags, x0
ori x20, x15, 174
lui x20, 999424
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 14(x11)
fmul.d f13, f15, f14, dyn
csrrs x14, fflags, x0
fsgnj.s f17, f17, f17
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, dyn
csrrs x17, fflags, x0
fadd.s f14, f14, f19, rne
csrrs x17, fflags, x0
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 5(x11)
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x13, x18, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x14
fmsub.s f18, f13, f13, f13, dyn
csrrs x16, fflags, x0
c.or x13, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x14, (x11)
c.mv x14, x15
remu x14, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 3(x8)
c.lui x20, 0xfffff
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -1516
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x18
li x11, 2415919055
fsw f13, 14(x11)
csrrs x20, fflags, x0
fdiv.d f13, f14, f17, rdn
csrrs x13, fflags, x0
fmsub.d f19, f13, f16, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919033
amoand.w.rl x18, x13, (x10)
fround.s f18, f18, dyn
csrrs x13, fflags, x0
bclri x19, x15, 27
ctzw x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x16
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 15(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x14
li x8, 2415919068
fld f18, 14(x8)
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x20
fence.tso
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
fcvt.s.wu f19, x20, dyn
csrrs x13, fflags, x0
sll x19, x19, x13
sra x15, x20, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x10, 2415919055
amomaxu.d x20, x14, (x10)
fmin.d f17, f19, f19
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -5
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
addiw x16, x17, -1445
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 3(x11)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 3(x12)
srl x20, x20, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x18, (x10)
mulhu x15, x20, x18
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 27
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x20, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x16, (x10)
fence.i
addw x17, x19, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 21
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x9)
li x8, 2415919071
sb x20, 11(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x14, (x11)
fmin.d f20, f14, f14
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
fcvt.d.wu f14, x20
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x14, (x11)
fdiv.d f18, f13, f16, dyn
csrrs x19, fflags, x0
fmv.x.w x14, f15
csrrs x18, fflags, x0
fcvt.wu.s x17, f15, rmm
csrrs x17, fflags, x0
fmax.s f16, f16, f15
csrrs x13, fflags, x0
remuw x13, x13, x20
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ow, orw
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x15, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fsgnj.s f17, f15, f17
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x20, -1507
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x20, 1198
minu x16, x16, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fle.d x16, f15, f19
csrrs x16, fflags, x0
srli x13, x19, 22
clzw x17, x19
fcvt.d.w f16, x18
csrrs x18, fflags, x0
li x9, 2415919060
amomin.d.aqrl x17, x14, (x9)
binvi x18, x15, 2
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 2(x12)
fcvt.s.wu f18, x18, dyn
csrrs x14, fflags, x0
fmaxm.d f15, f18, f17
csrrs x13, fflags, x0
li x2, 2415919041
c.lwsp x16, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x20, f20, rmm
csrrs x20, fflags, x0
fsub.s f19, f19, f19, rdn
csrrs x18, fflags, x0
fcvt.w.s x19, f16, dyn
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x15
fround.s f16, f17, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 36
fcvtmod.w.d x16, f13, rtz
csrrs x17, fflags, x0
andi x17, x18, -1448
fltq.d x17, f15, f17
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rdn
csrrs x19, fflags, x0
srl x16, x17, x19
fence.i
sltu x20, x17, x20
srlw x16, x17, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x14, x17
fnmsub.s f18, f17, f18, f15, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -905
fcvt.s.w f15, x19, rtz
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x18, (x9)
fmul.s f15, f20, f15, dyn
csrrs x19, fflags, x0
srai x19, x14, 12
li x9, 2415919064
fsw f13, 2(x9)
csrrs x13, fflags, x0
fsqrt.d f20, f20, rne
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x20, 32
li x11, 2415919039
amoswap.d.aqrl x20, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence ir, iw
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x17, -161
fround.s f13, f20, dyn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x14, -20
fmadd.d f20, f13, f17, f19, dyn
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x19, instret, 17
fcvtmod.w.d x18, f17, rtz
csrrs x16, fflags, x0
divu x15, x15, x17
li x9, 2415919057
sb x20, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f13, f13
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x8)
sraw x15, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919072
amoadd.w.aq x16, x14, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x18, 19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x18, 51
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x18
li x11, 2415919052
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x18, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addw x13, x15
li x12, 2415919071
lw x13, 14(x12)
srl x14, x15, x16
bclr x15, x17, x20
fmsub.s f20, f19, f20, f18, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f15, f18, f18
csrrs x18, fflags, x0
li x9, 2415919055
c.ld x14, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919059
lw x18, 14(x9)
remu x19, x17, x20
li x12, 2415919049
fsw f16, 15(x12)
csrrs x17, fflags, x0
fmadd.s f16, f19, f18, f14, rmm
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x19, (x10)
li x11, 2415919066
amoor.d.aq x20, x18, (x11)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 7(x9)
fcvt.lu.d x13, f15, rup
csrrs x17, fflags, x0
li x12, 2415919039
amominu.d.rl x14, x18, (x12)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x16
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x15, x18, -1817
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 697
sraiw x15, x18, 10
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x20
li x2, 2415919046
c.ldsp x19, 8(sp)
ctzw x17, x15
fence.i
subw x20, x15, x16
rem x16, x17, x19
c.or x14, x13
divuw x16, x18, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x17, x19
cpop x18, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x16, x20
divw x17, x16, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
flt.d x16, f15, f13
csrrs x13, fflags, x0
li x10, 2415919033
c.lw x13, 16(x10)
fcvt.d.w f20, x13
csrrs x17, fflags, x0
li x9, 2415919044
amomax.w.aq x16, x13, (x9)
fminm.d f17, f15, f18
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.xor x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
orc.b x18, x13
li x12, 2415919058
lwu x16, 8(x12)
fcvt.l.d x13, f17, dyn
csrrs x16, fflags, x0
li x11, 2415919039
fsw f20, 11(x11)
csrrs x19, fflags, x0
addw x20, x20, x18
fcvt.lu.d x14, f18, rne
csrrs x19, fflags, x0
fcvt.s.lu f14, x20, rne
csrrs x15, fflags, x0
fsgnj.d f13, f13, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence iow, w
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x17, 38
li x9, 2415919056
fld f16, 9(x9)
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fli.d f20, 0.625
csrrs x15, fflags, x0
csrrsi x14, fcsr, 8
ctz x20, x16
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 7(x8)
fleq.d x16, f13, f20
csrrs x17, fflags, x0
addi x20, x13, 1404
ori x19, x18, 503
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x15, x15
fcvt.l.s x13, f20, rmm
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
max x13, x19, x15
li x11, 2415919043
amoor.d.rl x13, x16, (x11)
li x9, 2415919057
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addiw x14, -26
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x14, (x9)
add x19, x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -492
minu x18, x19, x20
bset x14, x18, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x16
rem x20, x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x18
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x15
fltq.d x13, f14, f17
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 13
or x18, x19, x13
bclri x14, x18, 20
fclass.s x20, f17
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 3(x12)
li x12, 2415919038
lw x17, 6(x12)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 7(x12)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x19, x15, -602
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x16, x13
sra x18, x16, x20
c.or x14, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x16
fmaxm.d f19, f17, f18
csrrs x13, fflags, x0
fleq.s x15, f17, f20
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x14, x20
fmaxm.s f15, f16, f20
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, -15
fcvtmod.w.d x13, f18, rtz
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x17, -667
fnmsub.s f19, f15, f16, f15, rtz
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x17, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
feq.d x20, f13, f13
csrrs x20, fflags, x0
csrrwi x15, mtval, 28
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
fence irw, orw
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
minu x14, x14, x14
li x11, 2415919063
amoxor.w.aq x16, x20, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x14, x19
sh2add x17, x14, x17
fcvt.s.wu f15, x17, rup
csrrs x16, fflags, x0
fcvt.d.s f14, f14
csrrs x14, fflags, x0
divu x15, x19, x16
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 14(x9)
csrrs x18, fflags, x0
fcvt.w.d x15, f14, dyn
csrrs x16, fflags, x0
fcvt.wu.s x17, f20, rup
csrrs x19, fflags, x0
fcvt.wu.s x16, f17, rup
csrrs x19, fflags, x0
li x10, 2415919064
amoand.d.aq x15, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
c.addi x13, 31
fnmadd.d f14, f14, f14, f13, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
fsgnjn.s f14, f15, f17
csrrs x17, fflags, x0
feq.d x16, f16, f16
csrrs x13, fflags, x0
li x8, 2415919050
amoxor.d.aq x17, x14, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x15, (x12)
fnmadd.s f13, f13, f14, f18, rmm
csrrs x15, fflags, x0
li x9, 2415919055
lbu x19, 16(x9)
fmv.x.w x15, f17
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 16(x11)
c.or x13, x14
fli.d f20, 0.375
csrrs x18, fflags, x0
sllw x20, x20, x15
fltq.d x13, f13, f16
csrrs x13, fflags, x0
li x10, 2415919042
amominu.w.rl x19, x17, (x10)
li x11, 2415919034
fsw f20, 3(x11)
csrrs x20, fflags, x0
max x16, x18, x16
li x2, 2415919056
c.swsp x13, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh3add x19, x18, x17
c.addi x19, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919037
ld x15, 16(x9)
fminm.d f17, f20, f15
csrrs x14, fflags, x0
c.nop
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 32
li x8, 2415919047
lw x14, 5(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2133499466834185975 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 7420395414174063874 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919053
lbu x18, 10(x8)
fsgnj.s f13, f20, f20
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.li x16, -13
rem x17, x13, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rtz
csrrs x20, fflags, x0
sh2add.uw x15, x18, x13
li x9, 2415919032
c.sd x13, 16(x9)
fmsub.s f19, f20, f16, f13, rmm
csrrs x14, fflags, x0
bclri x17, x16, 18
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x19
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 11(x12)
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x19, x17
li x12, 2415919062
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x12)
lui x13, 413696
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x14
sub x20, x14, x16
slt x15, x20, x19
li x10, 2415919056
c.lw x15, 0(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f19, f14, f18
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 192
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x15, x20, 11
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fmin.d f19, f18, f16
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x18, (x8)
c.lui x20, 0x3
fleq.d x20, f17, f14
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x20
fmin.s f15, f14, f19
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3753466395 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3766120306 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x19, -567
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x14, 1783
fmax.s f18, f15, f20
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
and x17, x19, x18
sub x15, x17, x15
csrrwi x16, cycle, 4
li x9, 2415919063
lhu x19, 8(x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x16, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x18, x17
mulh x20, x17, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 23
fcvt.wu.d x18, f16, dyn
csrrs x13, fflags, x0
fli.s f19, 0.4375
csrrs x14, fflags, x0
lui x14, 602112
li x9, 2415919032
amominu.w.aq x14, x19, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
bseti x16, x14, 52
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 6
flt.d x14, f17, f14
csrrs x18, fflags, x0
fmv.x.d x17, f20
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919072
amoxor.w.aq x13, x15, (x10)
fmin.d f20, f18, f20
csrrs x13, fflags, x0
sraw x14, x20, x16
fltq.d x18, f20, f20
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x16, (x8)
c.addi16sp sp, 16
sext.h x17, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x20, x14, (x12)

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