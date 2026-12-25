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
li x13, 0xb3e1ba6abc6b2e7d
li x14, 0xd7cf944b6841cfce
li x15, 0x6cdcf84c73a74dc0
li x16, 0xe1165a090d36bf77
li x17, 0x816da67e50c00577
li x18, 0x6b15ce61347c1a52
li x19, 0xa991e81d656e4df1
li x20, 0x161dcaf529040468
li x8, 0x8a61ee8d345b14c6
fmv.d.x f13, x8
li x8, 0x65f28fcde32f086d
fmv.d.x f14, x8
li x8, 0xfb921748f5c65ea7
fmv.d.x f15, x8
li x8, 0xed007e2bef245f6b
fmv.d.x f16, x8
li x8, 0xd21ddd2437e3cfc2
fmv.d.x f17, x8
li x8, 0xcf00d0b997ad65f7
fmv.d.x f18, x8
li x8, 0x7b584e05ded0a65c
fmv.d.x f19, x8
li x8, 0x691121b4f7441caf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51efa9d737eb78f7
sd x10, 0(x9)
li x10, 0x25bff574262c8648
sd x10, 8(x9)
li x10, 0xecdf897051e57e7
sd x10, 16(x9)
li x10, 0x4b909a9d04392980
sd x10, 24(x9)
li x10, 0x374451f9d89df27f
sd x10, 32(x9)
li x10, 0x7543e3b8e601f023
sd x10, 40(x9)
li x10, 0x1619633d33ff81db
sd x10, 48(x9)
li x10, 0xf411f7663755b94a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919062
c.ld x15, 0(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x13, fflags, x0
li x8, 2415919043
amoand.w.aq x15, x15, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x11, 2415919051
ld x13, 5(x11)
c.li x18, 24
fence ow, ir
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 21
li x11, 2415919047
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1124775172
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dcsr, x17
fsgnjn.d f17, f18, f17
csrrs x20, fflags, x0
fence io, or
li x12, 2415919037
amoadd.d.aq x16, x13, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x16, (x8)
fadd.s f18, f14, f13, dyn
csrrs x19, fflags, x0
fli.s f17, min
csrrs x14, fflags, x0
ctz x18, x15
fli.s f14, 0.375
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rmm
csrrs x17, fflags, x0
fmin.s f17, f20, f20
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 7(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhu x19, x20, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x13, -890
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x19, fflags, x0
fsqrt.s f16, f20, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x15, 60
li x12, 2415919056
amoand.d x16, x15, (x12)
fence.i
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x15, (x9)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 1(x9)
remw x14, x16, x14
fli.s f20, 1.0
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1675844306 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4288554362 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f17, f17, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x18, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x17, x17
fmadd.s f19, f18, f18, f19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 5
and x15, x14, x15
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -28
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x20, -24
sh1add.uw x18, x17, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x20
mulw x15, x14, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x13
max x17, x15, x14
sh1add x16, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x17, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -39
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x16, fflags, x0
fence.i
fence io, ow
max x14, x17, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x17, 21
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x16
fround.s f18, f15, dyn
csrrs x14, fflags, x0
divw x20, x16, x15
binvi x17, x17, 22
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x18
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919055
amomin.w.aqrl x19, x18, (x8)
fence.i
feq.s x16, f18, f15
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x14, x14
sltu x14, x14, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 8(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x15, x13
mulw x19, x16, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
xori x19, x17, 939
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x19
sll x19, x19, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x17, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -564
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x16, -1
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 27
fsgnj.s f13, f16, f17
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x20, x19, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, dyn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x17, x17
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919036
ld x14, 6(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x17, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x18
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x19
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 3(x12)
fsgnj.s f17, f20, f17
csrrs x15, fflags, x0
and x18, x15, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x19, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
sll x18, x16, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x20, x18
fleq.s x17, f20, f19
csrrs x16, fflags, x0
cpopw x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x14, x17
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 15(x9)
li x10, 2415919037
fld f13, 6(x10)
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rmm
csrrs x14, fflags, x0
li x9, 2415919070
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x15, (x9)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 7(x8)
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 14(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 9(x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 8(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033
amoor.w x20, x14, (x11)
c.li x13, -20
fmul.s f15, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x18, x17, 1493
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f13, f16, f18
csrrs x19, fflags, x0
li x8, 2415919054
sw x18, 12(x8)
fle.d x13, f15, f15
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 12
fcvt.lu.s x20, f19, rdn
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 14(x10)
slli x14, x20, 3
c.xor x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 12(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x13, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x19
fcvt.d.s f17, f16
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x20, 0x9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 6(x11)
fleq.d x17, f19, f17
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, dyn
csrrs x19, fflags, x0
c.ebreak
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x17, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
fnmsub.d f15, f15, f16, f18, dyn
csrrs x19, fflags, x0
froundnx.s f14, f13, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 8(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x14, x14, 215
fmsub.d f19, f14, f15, f15, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 8(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x15, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919057
amoswap.d.rl x13, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x16, 646
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x17
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919051
amoswap.d.aq x17, x20, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 622028928698519413 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2371700527326657675 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x19
li x20, 1107442012
csrrc x19, dcsr, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraiw x19, x20, 29
li x9, 2415919041
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x13, (x9)
add x13, x19, x13
c.srai x13, 15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x16, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x9, 2415919058
amoor.w.aqrl x17, x16, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, dyn
csrrs x20, fflags, x0
fround.d f13, f13, rup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x19, (x8)
srliw x18, x17, 19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x18, f14
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x17, 23
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1853
li x12, 2415919038
fld f20, 10(x12)
csrrs x18, fflags, x0
fence iorw, iw
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 53
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x16, (x11)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 11(x11)
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 36
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 11(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 3(x9)
csrrs x16, fflags, x0
fminm.d f15, f13, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rdn
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 3(x11)
lui x13, 172032
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x13, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x17, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x15, 20
li x8, 2415919059
sw x14, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x18, -149
li x12, 2415919048
amoor.d.aqrl x19, x16, (x12)
ctzw x16, x19
fnmadd.s f16, f18, f17, f17, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 5(x9)
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
min x13, x13, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x18, x19, x13
fence.i
fmsub.d f19, f16, f20, f20, dyn
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x16
sh3add.uw x19, x18, x14
fence.i
addiw x17, x17, -959
fcvt.d.wu f13, x15
csrrs x19, fflags, x0
fence.i
c.ebreak
fli.s f13, 32768.0
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x16, x19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.lu f14, x15, dyn
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x19, (x9)
sltu x16, x18, x13
c.mv x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x17
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x9)
remw x19, x17, x17
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x11)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 8(x10)
div x13, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 8(x8)
csrrs x19, fflags, x0
remw x19, x17, x18
sh2add x20, x15, x13
binv x17, x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x16, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x16
li x10, 2415919060
amominu.w x14, x13, (x10)
fence.tso
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 7(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
and x16, x19, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x20, (x10)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 10(x11)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x9)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 5(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rmm
csrrs x13, fflags, x0
sra x13, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x18
fround.s f14, f17, rmm
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x17, x14
fround.d f17, f15, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f14, f14, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x18, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x13, (x8)
xor x14, x15, x13
zext.h x16, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 18
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x20
lui x15, 634880
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 19
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rne
csrrs x20, fflags, x0
li x11, 2415919039
sb x19, 4(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919047
amoswap.w.rl x17, x16, (x10)
fence.tso
mulhsu x19, x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x19, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x20, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x15, 1919
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f19, x18, rup
csrrs x16, fflags, x0
sra x16, x19, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, dyn
csrrs x13, fflags, x0
li x8, 2415919056
amomax.w.aq x13, x14, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x19, x14
c.slli x18, 14
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, 1532
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 15(x12)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x19, x20, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x20, x20
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 42
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x15
fsgnjn.s f14, f18, f15
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 6(x9)
csrrs x13, fflags, x0
remu x15, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f19, f13, rup
csrrs x18, fflags, x0
li x13, 1
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x13
li x13, -7088862084369528269
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, mscratch, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x15, f17, f16
csrrs x13, fflags, x0
sext.b x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 9
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x13, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x13, x18, x18
fli.s f20, min
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rdn
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 8(x10)
fcvt.d.l f20, x20, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x18, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x13, x18
srliw x14, x17, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x20, x17
binv x19, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x14, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x9, 2415919034
amoor.w.aqrl x13, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x17, f20, rne
csrrs x20, fflags, x0
c.srli x15, 36
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x18
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x20
fmaxm.s f18, f20, f19
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x19
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x17, x18
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 10(x8)
csrrs x15, fflags, x0
sext.h x14, x14
fltq.s x13, f16, f13
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x14, (x10)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x12)
csrrs x15, fflags, x0
li x9, 2415919047
lbu x17, 10(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x13, x19
cpop x16, x18
li x8, 2415919032
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x14, (x8)
fdiv.s f15, f17, f13, rup
csrrs x18, fflags, x0
sraw x14, x18, x20
mul x13, x17, x14
fcvt.s.d f17, f20, dyn
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x16, x19, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x13, x18, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
binv x15, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 3(x11)
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x18
fli.s f18, 0.625
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f13, f13, rdn
csrrs x14, fflags, x0
c.li x15, 17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x20, x20
li x12, 2415919061
amomin.d.aqrl x18, x20, (x12)
fmadd.d f16, f16, f20, f20, rtz
csrrs x20, fflags, x0
sra x20, x18, x16
li x10, 2415919063
sd x17, 2(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2415919051
amomaxu.d x13, x15, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f19, f17, f19
csrrs x16, fflags, x0
li x11, 2415919054
amoor.w x17, x14, (x11)
min x15, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f17, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x17, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x14, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x14, f16, f18
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x20
fcvt.s.wu f15, x18, dyn
csrrs x19, fflags, x0
slti x17, x13, -1432
c.li x14, 6
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x17, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x20
c.lui x19, 0x1a
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x19, x18
fli.s f15, 0.3125
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x17, fflags, x0
subw x13, x18, x16
fmsub.d f13, f13, f17, f17, dyn
csrrs x13, fflags, x0
fli.d f17, 4.0
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919061
amoxor.w.aq x19, x18, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x15
li x19, -3596961093684781410
csrrw x13, mscratch, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 41
binvi x19, x15, 31
fmul.d f17, f19, f20, rdn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x16, 25
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x15, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x13
fleq.d x17, f13, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bseti x14, x13, 44
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x15, x13
sraw x18, x17, x13
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 10(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x15
fltq.d x18, f13, f19
csrrs x14, fflags, x0
feq.d x13, f18, f18
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
fence.i
li x2, 2415919044
c.sdsp x20, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rtz
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x13, 2
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x15, x14
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 2(x11)
fcvt.wu.d x14, f14, rtz
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
and x20, x16, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1652
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f15, f15
csrrs x15, fflags, x0
fence i, ow
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7644423659194766849 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1945436899094328047 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f18, 2.5
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
fence.i
fsgnjn.s f14, f16, f18
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x14
srli x15, x13, 30
fmax.s f18, f13, f20
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x20, x20, (x11)
li x10, 2415919050
amoxor.d.aq x13, x14, (x10)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x15, 15
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x20, x17, 410
fsgnjx.d f13, f18, f18
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x20, (x8)
fminm.d f16, f19, f19
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 9(x8)
csrrs x15, fflags, x0
li x10, 2415919071
amoxor.w.aqrl x15, x19, (x10)
li x2, 2415919047
c.ldsp x13, 0(sp)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 5(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x18
lui x19, 704512
fnmadd.s f20, f15, f14, f15, dyn
csrrs x14, fflags, x0
add.uw x14, x17, x15
lui x17, 151552
c.li x15, -23
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x15, (x8)
li x11, 2415919044
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x20, (x11)
feq.d x14, f14, f13
csrrs x20, fflags, x0
fadd.d f18, f20, f16, rmm
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x15, -1042
c.subw x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x15, (x12)
li x11, 2415919032
amoand.w.rl x19, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x17, x16, 59
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f15, f14, f18
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x20, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f13, 1.0
csrrs x13, fflags, x0
li x11, 2415919052
amominu.w.aq x17, x17, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
fltq.s x19, f18, f20
csrrs x13, fflags, x0
zext.h x16, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x19, x17, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x19, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x12)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x14
fcvt.wu.s x16, f20, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
min x14, x15, x17
fltq.d x14, f17, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
zext.h x20, x14
fence.tso
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 7(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f14, f15, f18, f17, rtz
csrrs x19, fflags, x0
fcvt.d.w f18, x15
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rmm
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 54
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x19, f14, rmm
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x14, x20
c.li x17, -26
fmaxm.s f19, f14, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f16, f14, dyn
csrrs x17, fflags, x0
c.li x15, -24
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x20, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x20, x14
li x11, 2415919035
amoswap.d x16, x18, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x18
clz x20, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x16, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x20, fcsr, 20
fence ir, iow
fmaxm.d f13, f18, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 8(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x13, x16
fcvt.d.l f16, x15, dyn
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 33
fence.tso
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
fsgnjn.s f18, f16, f16
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x19, x17, x14
fdiv.s f15, f17, f19, rtz
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x20, x20, x19
li x8, 2415919067
fld f14, 1(x8)
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -12
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 16(x11)
li x10, 2415919052
c.sw x13, 12(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x19, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x18, x14
sext.b x17, x19
c.xor x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addw x17, x15, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rtz
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919056
lb x18, 11(x10)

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