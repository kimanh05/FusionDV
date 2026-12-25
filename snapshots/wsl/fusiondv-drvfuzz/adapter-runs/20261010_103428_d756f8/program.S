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
li x13, 0xb7f4109ea75f4886
li x14, 0x200e4f17e955c90
li x15, 0x1b8116121d65029c
li x16, 0x6927f9da686ac7b9
li x17, 0x939a01508f640dd6
li x18, 0x9b258abd6f4ac411
li x19, 0x320441a9bc1669cc
li x20, 0x7c2bbfc1490cc11d
li x8, 0x8bd0afefa271362a
fmv.d.x f13, x8
li x8, 0xd2a2cd4faac9f2c4
fmv.d.x f14, x8
li x8, 0xf9cd350b240ef54e
fmv.d.x f15, x8
li x8, 0x5990155b9045aff0
fmv.d.x f16, x8
li x8, 0x44a37cd34da91b8
fmv.d.x f17, x8
li x8, 0x1b9d24ef3d2b138e
fmv.d.x f18, x8
li x8, 0xd2b64ff2fcd9adae
fmv.d.x f19, x8
li x8, 0x803786458a5cb5c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x728e0e59bdca9dcf
sd x10, 0(x9)
li x10, 0xaac5253175cd3cd5
sd x10, 8(x9)
li x10, 0xa37e4133a857fb92
sd x10, 16(x9)
li x10, 0x51ec7919afc6805d
sd x10, 24(x9)
li x10, 0x2a942e4cb755418e
sd x10, 32(x9)
li x10, 0x249fb00c41e7b861
sd x10, 40(x9)
li x10, 0x7f6cdf58686b7d0a
sd x10, 48(x9)
li x10, 0x8dcb0e231b92a10c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f15, f16, f16
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x14, x14, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
fli.d f19, 32768.0
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 40
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5654323782104966204 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4960590681623011537 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -4248622260862063596
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, mtval, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919058
li x14, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x20, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, 338
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bset x19, x15, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x14, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x15, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x17, x19, x19
fleq.d x16, f13, f18
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
li x14, 2756779870638394598
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x14
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 7(x12)
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 8
li x16, -9127347214599459369
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval2, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x19, x15, x19
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1470
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1186
fli.d f18, 8.0
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x17, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x16, 57
fleq.s x18, f13, f18
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x14, x20, x14
fltq.d x18, f14, f16
csrrs x17, fflags, x0
fltq.d x13, f14, f17
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x17, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f17, 0.25
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 1(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 3(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 23
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 27
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x18
c.nop
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -31
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 7(x12)
csrrs x18, fflags, x0
fminm.d f16, f18, f20
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x20, fflags, x0
fadd.s f18, f15, f15, rtz
csrrs x19, fflags, x0
fdiv.s f17, f15, f15, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 0.4375
csrrs x13, fflags, x0
fli.s f18, 0.625
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 3(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f18, f19, f19, rup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x14, x17, (x12)
li x9, 2415919067
li x19, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x19, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x15
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 7(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x16, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x19, x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x14, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -348
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1162009223 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1335105674 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 60
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x13, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x20, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 60
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 13(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x18, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x20, x20, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x19, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x17, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 50
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x15, x19, x16
fli.s f15, 0x1.0p-7
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x19, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fli.d f19, 3.0
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x16, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x18
li x10, 2415919038
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 1(x10)
csrrs x13, fflags, x0
flt.d x19, f19, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
lui x18, 425984
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x14, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 0(x11)
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x20, x20, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rtz
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 35
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 50
c.li x14, -32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
fence w, irw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x16, 1460
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, 7
li x18, 27
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x18
li x9, 2415919056
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x16, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x15
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x13, x20
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 1(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 21
fli.d f17, -1.0
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x20, x17, 14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 40
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x14, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
c.li x19, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x13, x13, x16
c.lui x14, 0xfffe1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 0(x8)
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x15
csrrci x17, dcsr, 19
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x10)
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -194
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x15, (x9)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x15, (x10)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x9)
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x14, fflags, x0
fleq.s x19, f17, f13
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 8(x12)
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x15, (x9)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919068
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x15, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x16, (x10)
fmul.s f13, f14, f14, rtz
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x13, x15
fleq.s x20, f14, f13
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 36
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x15, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 27
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x20, (x12)
fmaxm.s f16, f20, f17
csrrs x20, fflags, x0
fli.d f13, 0.5
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x16
fli.d f20, 0x1.0p-8
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 21
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x20, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x15, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x14, x15, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x18, x18
fmsub.d f17, f13, f19, f19, rtz
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 56
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 9(x11)
csrrs x14, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x16, x16
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 14(x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f14, f18, f18, f15, dyn
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x17, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x8)
csrrs x16, fflags, x0
li x8, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x15, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 0(x11)
fminm.d f18, f18, f16
csrrs x13, fflags, x0
fmax.d f15, f16, f16
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x18
c.li x16, 15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f13, f13, f13
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
fltq.s x17, f13, f20
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 13(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x14, x14, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 0(x8)
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x19, (x10)
fence or, ior
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x16, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x17, instret, 10
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x9)
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x13, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 24
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x8)
lui x17, 290816
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x14, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x20, -1529
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 2
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f14, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x14, -1850
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x16, x17, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x18, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x18
c.nop
fli.d f16, 0.875
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
max x15, x19, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x14, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 14
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 13(x8)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x16, (x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x20, 1007616
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmaxm.s f20, f16, f13
csrrs x15, fflags, x0
fminm.d f15, f17, f14
csrrs x14, fflags, x0
fli.s f16, 0.5
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2886130657893821640 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x17
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 11(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rtz
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x18, x13
fmaxm.s f19, f18, f20
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 23
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x18
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 16(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f19, f17, f15
csrrs x14, fflags, x0
li x11, 2415919041
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1285429166 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x20, x19, -248
li x18, 5202835563290622065
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, cycle, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x19, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x13, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x19, x16, 12
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x16, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x16, 22
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x15
fnmsub.s f16, f20, f19, f19, rne
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x17, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
fli.d f17, 1.5
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x19, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x13, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 20
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x13, (x10)
c.ebreak
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x16
feq.s x14, f20, f20
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x19
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 13(x9)
li x8, 2415919063
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x20, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x13, 1275
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x18, 0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x20
c.li x18, -13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x18, -1581
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 16
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0xfffe4
li x11, 2415919069
li x16, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x20, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
and x18, x19, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x16, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x18, (x12)
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x20, x16, -665
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 27
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 10(x12)
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 13(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1266483139 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x15, x13, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 98
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iw, or
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x15
li x17, 6354561944304080196
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, time, x17
flt.d x18, f19, f19
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -292694927357263549 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x17, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x19, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 8(x8)
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x13
fence i, iw
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 28
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x10)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
slt x19, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x14, (x8)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 1(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x18, x15
lui x19, 299008
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 684
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rtz
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 3
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 7
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x19, 17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x18, (x11)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 4(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 7(x10)
csrrs x17, fflags, x0
fleq.s x20, f19, f15
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x20
fence.tso
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x16, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 12
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 5(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 0(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 16
fmax.s f15, f14, f14
csrrs x19, fflags, x0
fsgnjn.d f14, f16, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x19, f17, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f17, f14, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
fmadd.d f13, f16, f16, f16, rne
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 27
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x14, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x13, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x20, x19, 45
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 5(x8)
fence.i
lui x20, 720896
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 14(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x20, (x9)
csrrsi x17, mscratch, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3427977511 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1737507941 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x8)
fence.i
fltq.d x13, f19, f17
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x16, (x9)
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x18
fleq.s x19, f19, f19
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rdn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x18, (x12)
c.nop
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x14, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x17, x17, -1166
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x13, f20, f14
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
min x14, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 21
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x17, x13
fminm.s f20, f18, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f19 # Post data-sensitive cleanup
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