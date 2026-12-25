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
li x13, 0xada4cff11c279702
li x14, 0x4fc867c785b8860f
li x15, 0xaa27b4df4726c15
li x16, 0xfe1a8e4ff1947bcb
li x17, 0x91ae72d46e58cc45
li x18, 0xac487cd33d0564de
li x19, 0xdda1d0ebaa06c68f
li x20, 0x68ab3f3c6aeaef2d
li x8, 0x2c43f9a83995d338
fmv.d.x f13, x8
li x8, 0x692dd4bb1543bc94
fmv.d.x f14, x8
li x8, 0x877c267617b473ca
fmv.d.x f15, x8
li x8, 0xf738cd2694cb0cae
fmv.d.x f16, x8
li x8, 0xd65e6af9507392cf
fmv.d.x f17, x8
li x8, 0xc9ee6c8377f6787c
fmv.d.x f18, x8
li x8, 0xc6cb0c8fc36c4b31
fmv.d.x f19, x8
li x8, 0xfcab6035ea73f8f7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84542fc2120ae721
sd x10, 0(x9)
li x10, 0x447cbdf2581ac2a8
sd x10, 8(x9)
li x10, 0x4b26f643b91ef3c5
sd x10, 16(x9)
li x10, 0x681922b6b2255034
sd x10, 24(x9)
li x10, 0xb110c94015fd8923
sd x10, 32(x9)
li x10, 0x5c658b49e857174
sd x10, 40(x9)
li x10, 0xc8122d6cbcde9a05
sd x10, 48(x9)
li x10, 0x2c67ffca75565b6f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x15, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f15, f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 12(x9)
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 3(x12)
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x18, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 14(x8)
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 23
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x17
fltq.d x13, f18, f18
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x18, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x17, (x12)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
and x18, x20, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x13, 1383
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x15, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x19, x16, 25
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 6(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x18, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
and x18, x18, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x19
fmaxm.d f17, f20, f14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3853359926 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1212142269 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 58
c.li x20, -13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x15, x17, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x14
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x15, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x16, -1908
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x14, x15, 60
csrrwi x18, fcsr, 4
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x20, (x10)
fence.i
csrrci x16, fcsr, 22
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x15, x16
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 4(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 11(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x18, x19, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x16, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x13, x17, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x17, -315
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rtz
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 11(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x20, 929
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x20, 52
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x14, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 181
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 12
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rdn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 26
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x20, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
c.lui x17, 0x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 21
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 3
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 15(x8)
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f15, -1.0
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x20, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
add x14, x15, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -11
fltq.d x15, f13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919047
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x20, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f16, f17
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1736
li x16, 1 # SDModel boundary_value: integer boundary operand
clz x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, dyn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 17
c.lui x15, 0x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 63
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 35
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x17
li x9, 2415919058
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x19, (x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x20, x20
fsgnjx.d f18, f16, f16
csrrs x19, fflags, x0
li x11, 2415919048
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x16, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919046
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f13, f18, f18, f15, rup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x19
csrrwi x18, dpc, 5
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 8(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x17
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 9
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x13, f19, f16
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 12(x10)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x12)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 5(x12)
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x14, fflags, x0
li x10, 2415919055
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x15, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4101238558480367856 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5401230852504799328 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
c.lui x17, 0x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, 1.25
csrrs x14, fflags, x0
fsgnjx.d f18, f15, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 10(x11)
fsgnj.d f15, f16, f16
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rup
csrrs x15, fflags, x0
li x8, 2415919048
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x15, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x13, -1228
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x19, f20, f19
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -1873
fsgnj.s f19, f17, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x13, x17
fence or, orw
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x16, (x9)
fle.d x19, f19, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -2
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
c.ebreak
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x20
csrrsi x17, mcause, 25
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x14, 10
fmaxm.s f14, f13, f19
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x20, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
fmaxm.d f17, f18, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x19, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x20, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x15, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 47
flt.d x20, f13, f13
csrrs x19, fflags, x0
li x8, 2415919043
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x14, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1603120336 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1372774450 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
minu x18, x16, x14
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x17, f20, f14
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x12)
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x15, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x14, x15, 26
fmaxm.d f15, f20, f15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rtz
csrrs x13, fflags, x0
c.li x14, -24
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7126977324951209750 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4443881405965827641 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x14
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x15, (x10)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1921808446 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 24
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x17, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x15, 721
li x9, 2415919050
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x19, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 7
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x19, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
or x16, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x13, fflags, x0
fnmadd.s f13, f13, f19, f19, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 28
li x17, -1 # SDModel boundary_value: integer boundary operand
or x18, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 7
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x10)
li x12, 2415919046
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x19, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x15, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x17, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 14
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 48
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x18, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x15
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 9(x11)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x10)
fle.d x19, f16, f16
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x17, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 22
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x17, -92
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -3179659253033493291
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x19
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 4(x11)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x15, -600
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rup
csrrs x15, fflags, x0
fle.s x14, f16, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 650882728856028495
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x13
fminm.d f17, f14, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, -5
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x14, -2020
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 6(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x19, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x18, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
fleq.s x20, f16, f16
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x19, x15, x17
fence.tso
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 3(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x16, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 6(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x20, -1817
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x17, x19
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 15(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x16, x15
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 3(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x18, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x13, x18, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 4
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x16, (x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x18, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x9)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 5(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rdn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
binv x20, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x13, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x14
fmadd.d f18, f14, f14, f20, rtz
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x16, x15, 63
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x20
li x11, 2415919064
li x17, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x15, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x16
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 4(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x14, (x9)
feq.d x19, f14, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 30
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x19, x13, (x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x14, x13, x16
c.ebreak
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 8(x10)
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x19, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x15, (x8)
c.ebreak
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x15, f18, f19
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x13, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x15, f14, f20
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x19
fminm.d f13, f19, f18
csrrs x14, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x19, (x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 5(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x14, x15, 50
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x20, -1651
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 4(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x15, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 57
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x14
fnmadd.d f18, f19, f20, f20, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x17, x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x15, 142
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919064
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x9)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x19, x20, 5
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x17, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 50
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x20, x18, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f17, f13, f18
csrrs x18, fflags, x0
c.nop
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x13, x13
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 4
fmaxm.s f19, f18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x19, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x13, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x20, 375
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x16, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rne
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x15, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x20, (x10)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x19, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x15
li x8, 2415919045
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x17, (x8)
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x18
li x9, 2415919040
li x20, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x19, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x19, fflags, x0
li x8, 2415919068
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x18, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x19
c.nop
csrrci x19, frm, 20
fli.s f14, 1.75
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 30
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 54
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x17, f16, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6651330161113737688
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x14
fli.s f13, 16.0
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x16, x19, -458
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 1725
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x13
fence.tso
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x15, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x19, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x20, (x11)
fleq.d x13, f19, f18
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x14, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x19, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rne
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1454
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 8
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x15, x16
c.ebreak
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, -29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x19, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
fleq.d x19, f17, f20
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x13, x20
fmaxm.d f17, f14, f18
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x17, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x20, x20
lui x19, 192512
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x17, x19, x16
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 47
c.lui x14, 0xfffe6
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x17
fmaxm.d f18, f14, f13
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 55
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 16(x10)
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 17
fence.i
fence.i
fltq.s x14, f16, f17
csrrs x18, fflags, x0
flt.d x14, f17, f17
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 0(x8)
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 23
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x15, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 3(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x18
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x13, x19
li x12, 2415919069
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x17, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15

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