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
li x13, 0x94d6b41a5a421f6a
li x14, 0xd489de4bd9136322
li x15, 0xbd3023bbb9a2a2f0
li x16, 0x94a24b0c5386a3c9
li x17, 0xffc85b558f81a0cd
li x18, 0x4db59c7d0e94ef86
li x19, 0x4ef0e8f22e458b6d
li x20, 0x62928c3ec3ddbbc4
li x8, 0xc4feff3f93b54f1c
fmv.d.x f13, x8
li x8, 0x8fcf0c8982c1a0e8
fmv.d.x f14, x8
li x8, 0x817625aefc905b21
fmv.d.x f15, x8
li x8, 0xfecf9760563da2e3
fmv.d.x f16, x8
li x8, 0xbe7c94763ad6604b
fmv.d.x f17, x8
li x8, 0x240da165b768185f
fmv.d.x f18, x8
li x8, 0x108abc65d0416e39
fmv.d.x f19, x8
li x8, 0xbb97171f1b0e7df1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x61bc3ae2921b86ee
sd x10, 0(x9)
li x10, 0x3195b19afe8dc767
sd x10, 8(x9)
li x10, 0xa4c3b3733fec7da9
sd x10, 16(x9)
li x10, 0xfa6b08f55e8ef3c0
sd x10, 24(x9)
li x10, 0x250f3a78706d1e7e
sd x10, 32(x9)
li x10, 0x62890a12b0114e93
sd x10, 40(x9)
li x10, 0xc7c7cc805b1093fc
sd x10, 48(x9)
li x10, 0x4ebf767efd952fa3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 3
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x17, (x11)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rtz
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 34
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 52
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, dyn
csrrs x16, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rmm
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x20, x14, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x15, x19, 1
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 4
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x13
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x18, (x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 8(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x13, (x8)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 7(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x19
fminm.d f17, f14, f16
csrrs x16, fflags, x0
fnmsub.d f14, f18, f18, f13, rtz
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x10, 2415919062
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x15, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x20
c.ebreak
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 740583111 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2067376957 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 967
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x16, (x8)
c.lui x13, 0x9
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 23
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 11(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x14, x16, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x14, x16, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x19, 12
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x15, x19, x17
fnmadd.s f14, f16, f19, f19, rdn
csrrs x20, fflags, x0
fence o, ow
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 10(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3730756273867686120 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1578367638955034683 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x15, -21
fmaxm.d f13, f15, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x20, (x12)
li x12, 2415919050
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x16, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x20, 57
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x18, x18, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x17
fadd.s f15, f20, f20, rmm
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x19
fle.s x17, f15, f15
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x15, x19, x20
fltq.d x18, f16, f13
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919046
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 118
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x19, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x19, (x8)
fmaxm.d f15, f14, f16
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x15
fminm.d f17, f15, f14
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rne
csrrs x18, fflags, x0
li x12, 2415919067
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 0(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x19, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 976
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x19
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 11(x8)
fence.tso
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x19, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x15, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x18, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x16, (x10)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -1779
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rdn
csrrs x15, fflags, x0
li x8, 2415919064
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x15, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 1286
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x19, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x15, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x14, x13
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 7(x8)
csrrs x14, fflags, x0
li x11, 2415919036
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x13, (x11)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2507991371 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x20, dcsr, 10
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x13, x15, 941
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x14, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1353
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
max x13, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fltq.s x14, f17, f19
csrrs x15, fflags, x0
fence iw, rw
li x20, 0 # SDModel boundary_value: integer boundary operand
or x17, x20, x19
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x15
fmaxm.s f15, f15, f17
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fleq.d x20, f20, f19
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
min x18, x16, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x18, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 39
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 7(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
fminm.s f20, f19, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x20
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x8)
fminm.d f14, f15, f20
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x13
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 8(x8)
li x11, 2415919032
li x17, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x19, (x11)
fminm.d f15, f14, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 32
lui x15, 626688
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x13, x14
fli.s f13, 1.75
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
max x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
add x18, x16, x19
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 5(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x16, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 15
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x18, x19, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 11(x10)
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x20, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fsgnj.s f20, f13, f13
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 63
fence.i
fleq.s x14, f14, f16
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x19, x14, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x18, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x19, 726
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x15, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x16, (x11)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 11(x12)
fmaxm.s f18, f14, f14
csrrs x17, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 928
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x14
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x20, fflags, x0
fminm.d f13, f18, f19
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x18, -1875
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x13, x14, -1123
fli.s f14, 8.0
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x16, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rdn
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x17
fli.d f18, 0.625
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x13, instret, 15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x19
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x17, -1257
c.li x13, -4
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f17, f20, f13
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x14, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x20, x18
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x14, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x17, x15
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x20, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x18
fmsub.d f20, f16, f16, f14, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x14, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x20
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 47
fmul.s f13, f19, f19, dyn
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x20, 24
fnmsub.d f18, f20, f20, f17, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x18, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 9
fminm.d f18, f20, f14
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x20, x17
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 6(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f13, f20, f16
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x17, x20, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x18, fflags, x0
fleq.s x17, f19, f20
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fmsub.s f19, f14, f14, f13, rtz
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 59
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3451049162820031691 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1020679274587742948 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
fminm.d f16, f19, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x14, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 12
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x20, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x17, 315
c.lui x20, 0xfffe8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x17, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x14, x20
li x11, 2415919057
li x16, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x13, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 0(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x14, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x20, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x14
c.ebreak
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 6
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x19, 45
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 1(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x14, 1257
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x18, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x17
fltq.s x13, f17, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x16
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 2(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 12(x10)
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 43
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x18, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x19, x13, x18
c.li x16, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x17
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x20, 753
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x18, x17, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f18, f18, f18, rmm
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x13, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f20, f16, f16
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x17, (x11)
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x19, fflags, x0
fsgnjn.d f15, f18, f18
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, 117
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 28
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x15, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x16, 528384
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x13
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 14
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 1(x8)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 2(x9)
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1379
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
li x9, 2415919059
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x14, (x9)
fleq.s x14, f18, f18
csrrs x14, fflags, x0
c.li x14, 29
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 9
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f18, f17, f17, f16, dyn
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 30
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 1
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x19, (x9)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x16, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x14, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fminm.s f19, f16, f15
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x15, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x16, x19
fnmsub.s f14, f13, f13, f14, rne
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x19, x20, 59
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -26
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 3(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x16, x16, 19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x16, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x13, x14, x13
fleq.d x16, f16, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x20, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x18, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rtz
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x19, x18, x18
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 4(x11)
fltq.s x18, f14, f14
csrrs x18, fflags, x0
fleq.d x14, f19, f20
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
minu x18, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x18, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x13, -1925
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x19, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.li x13, -15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x19, -780
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x19, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x16, x17
fli.d f17, 32768.0
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x15
fmaxm.d f17, f20, f15
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 249954385 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4273076103 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x18, -2036
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x16
c.nop
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 9(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rtz
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 11(x9)
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x15, 193
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
flt.s x20, f14, f14
csrrs x17, fflags, x0
fleq.s x13, f20, f17
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 12(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x19, x15, 14
li x9, 2415919068
li x14, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x15, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x20, -1566
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x20, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -4
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x14, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 9(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f14, f19, f19, f16, dyn
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x20, x19, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 14(x11)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rdn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x15
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x15, x20
li x10, 2415919042
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 1(x9)
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x10)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x18
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x14, x19, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x15, x19, 47
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x18, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x19
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x8)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 14(x12)
csrrs x16, fflags, x0
fmax.s f16, f16, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 878
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 13
fminm.d f19, f19, f17
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f16, f14, f16, f16, rne
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x18, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x15, (x9)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 1(x10)
fsub.d f13, f20, f20, rmm
csrrs x15, fflags, x0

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