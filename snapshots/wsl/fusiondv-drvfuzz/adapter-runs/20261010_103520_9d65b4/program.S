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
li x13, 0xb595c1a4e0928a4b
li x14, 0xa484379d236e699d
li x15, 0xca4a06b6bd94c19f
li x16, 0x73ed7af88fc6b921
li x17, 0x548bf2698a26ca15
li x18, 0x98026fa6c17871be
li x19, 0xdd9d8cf6d64c09a9
li x20, 0x5ba46b28d16e7edd
li x8, 0xc38ca1e27afbb229
fmv.d.x f13, x8
li x8, 0x2c2e6f17133dcc8a
fmv.d.x f14, x8
li x8, 0x1be4cb968c92911e
fmv.d.x f15, x8
li x8, 0xf0bad85ba2b53617
fmv.d.x f16, x8
li x8, 0x54191655b0b423b
fmv.d.x f17, x8
li x8, 0x44fc8087d6801fbc
fmv.d.x f18, x8
li x8, 0x4a8442c862a936da
fmv.d.x f19, x8
li x8, 0xc627fa05a5917d25
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa006e40fe736c58e
sd x10, 0(x9)
li x10, 0x5edbdfbb2631ed48
sd x10, 8(x9)
li x10, 0xa168e328c5e86590
sd x10, 16(x9)
li x10, 0x816495816fb1bed9
sd x10, 24(x9)
li x10, 0xd84d7b3d7cb88e39
sd x10, 32(x9)
li x10, 0x7754613d1684b8ca
sd x10, 40(x9)
li x10, 0xf3160496216f3c06
sd x10, 48(x9)
li x10, 0x356392c8621b96f1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x20, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f13, f20, f13
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x13, x19, x14
li x10, 2415919062
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x17, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, dyn
csrrs x19, fflags, x0
lui x17, 151552
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x15, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f18, f13, f16
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x14, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 4
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x15, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1017
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 12(x10)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 1(x9)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x14, x14, 1883
fli.s f20, 16.0
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x15, x17, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -31
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 11
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f19, f14, f14
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 5(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x14, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x20, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x16, (x12)
c.lui x18, 0x9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 392131394 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4099417848 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 20
li x13, -9195365076580362010
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x14, x16
li x8, 2415919067
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x19, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f14, 1.75
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x19
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 3(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x15, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x8, 2415919047
li x13, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fleq.s x14, f14, f15
csrrs x14, fflags, x0
li x10, 2415919062
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x15, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x14, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add x14, x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x20, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x16
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x20, 41
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919057
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x17, (x12)
fli.d f13, 0.375
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x15, x17
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x18, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x15, x18
fli.s f13, 0.4375
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x12)
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 15(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fsub.s f20, f17, f17, rmm
csrrs x19, fflags, x0
fence iow, iw
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x15
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x16, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x13, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence o, w
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 9(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x20, x19, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 24
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1389366330 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3355507594 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919044
li x20, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x16, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x15, x16
fleq.d x14, f18, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x14, fflags, x0
li x11, 2415919035
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x13, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x15, 55
fle.s x16, f18, f18
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 15(x10)
csrrs x20, fflags, x0
fleq.d x20, f19, f14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x17, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x16, (x10)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 351980407215499596
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, time, x14
fence.i
fmadd.d f18, f19, f17, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 1(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 9
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x15, 719
c.lui x14, 0xe
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x15, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x18, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x19, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 11
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x16, (x8)
fleq.s x20, f20, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 1(x12)
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x19, x16
c.li x20, -1
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x18, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fnmsub.d f14, f20, f20, f16, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7435216042550709065 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2430223426456594661 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919052
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x15, (x9)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
min x13, x15, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x20, x18, x15
fmax.s f13, f14, f14
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 9(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x12, 2415919052
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x13, (x12)
csrrsi x17, cycle, 4
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x20, x13
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x13
fleq.d x19, f17, f15
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f16, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x18, x15, 27
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x19, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x14, f14, f20
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x17
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 14(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x19, (x9)
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 2(x8)
fmaxm.s f18, f19, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnjx.d f15, f15, f15
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, dyn
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 47
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x11, 2415919049
li x17, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x13, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x13, x14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rne
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 20
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x16
c.lui x17, 0x4
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x14, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 28
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x18, -515
fli.s f18, 0.3125
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x20, x18, x18
fleq.s x14, f18, f18
csrrs x18, fflags, x0
fdiv.d f13, f19, f19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 30
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x17, x15
fleq.s x15, f16, f14
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x20, x15, -1445
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x18, 6
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x19, -29
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 5(x8)
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x20, (x8)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x18, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x10)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 7(x11)
flt.d x13, f19, f19
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x17, x20
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x14
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -1913
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x13, 4
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x16, x14, 595
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rmm
csrrs x13, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x11)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 3(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f20, f20, f17, f17, rne
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, 1521
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x10)
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x19, x13
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x14, x18, 7
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 6(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x10)
fleq.d x13, f19, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f13, f17, f15
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x19
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 1(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x14, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rdn
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x16, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x17, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x20, x17, -969
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rmm
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x20
fmaxm.d f13, f19, f17
csrrs x17, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 38
fmaxm.d f20, f15, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.lui x20, 0x17
fmaxm.d f19, f18, f17
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x13, 17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x20, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1384
fleq.d x19, f14, f19
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x13
fminm.s f14, f20, f13
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rmm
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x15, x19
c.ebreak
li x17, 1 # SDModel boundary_value: integer boundary operand
or x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x19, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 4(x11)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 15(x12)
fleq.s x14, f14, f14
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x19, x14, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 35
fnmadd.d f14, f19, f15, f15, dyn
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x18, 1649
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rmm
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x18, (x8)
fence.tso
fle.s x18, f14, f14
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x19, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f14, f17, f14
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x14, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 324
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 35
li x10, 2415919063
li x17, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x16, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x17, -1142
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x20
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 4(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x13
fadd.d f16, f14, f14, dyn
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x14, x20, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x14, x19, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x14, x19, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x16, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x17, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x17, x18
fsgnj.s f15, f17, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x9)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rne
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, 1821
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x15, x14, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x14, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x17, 43
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 16(x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x16, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x14, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x20, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 12(x11)
c.nop
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x15, (x9)
fltq.s x20, f13, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f20, 0x1.0p-16
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 9
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3479574708 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x8)
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x13, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 7
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x18, -123
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 11(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x15, x19, x14
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 9(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 27
li x20, -1 # SDModel boundary_value: integer boundary operand
min x18, x20, x17
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -669
li x17, 1 # SDModel boundary_value: integer boundary operand
add x17, x17, x16
fmul.d f16, f16, f16, rmm
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f16, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence or, r
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x20
fleq.s x14, f13, f15
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, rmm
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x15, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x17, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919066
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x16, (x10)
li x15, -1696129884590677714
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, mscratch, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x15, x18, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x16, x20, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x17, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x18, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x14, -1924
fence rw, irw
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x16, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x14, x14, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 33
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 50
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f13, 1.5
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
add x15, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x19, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x13, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 514
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 8
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 40
li x16, -1 # SDModel boundary_value: integer boundary operand
min x15, x16, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x16, x18
fmaxm.s f18, f19, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x17, 0x1b
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x13, x15
fsgnj.s f15, f20, f20
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 1(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x19, x18, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 14(x8)
fminm.d f17, f19, f16
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3861330801378733010 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1329418026332220142 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x17, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x19, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 15(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x16, 40
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x17
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x19, 19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 224
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 3808579963475340113
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x15
fli.s f15, 1.25
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x19
c.nop
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x15, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
fmaxm.s f15, f17, f15
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x17, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x14
fence.i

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