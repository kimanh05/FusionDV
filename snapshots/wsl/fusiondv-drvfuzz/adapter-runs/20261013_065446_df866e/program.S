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
li x13, 0x4c2f48ea12bf5e40
li x14, 0x77e98bae41edca01
li x15, 0x6116cba1283d354c
li x16, 0x46c0e8de6b4a2f11
li x17, 0x97a817daddc348e5
li x18, 0xd3eb442ced70274a
li x19, 0xc9dca55a1b85939a
li x20, 0xd14558670e7daa43
li x8, 0x96f350081ff79eb4
fmv.d.x f13, x8
li x8, 0xb9241ef5885d0275
fmv.d.x f14, x8
li x8, 0x334de0531a7371f8
fmv.d.x f15, x8
li x8, 0x44a312da8bc0f1a1
fmv.d.x f16, x8
li x8, 0x6a5e06fe6374f6e0
fmv.d.x f17, x8
li x8, 0xcff1032e14fbec
fmv.d.x f18, x8
li x8, 0xb313d007a55936f
fmv.d.x f19, x8
li x8, 0x875fb8ad6e80b11a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c8653a1dc1caf23
sd x10, 0(x9)
li x10, 0x5631875a57463a9
sd x10, 8(x9)
li x10, 0x5790048f82767442
sd x10, 16(x9)
li x10, 0x79111a32aaf3e619
sd x10, 24(x9)
li x10, 0x801a7668441ad8e
sd x10, 32(x9)
li x10, 0x1a9d1fa77edf7246
sd x10, 40(x9)
li x10, 0x65c853f3958529ab
sd x10, 48(x9)
li x10, 0x749e366e86b7f36b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f13, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
fmax.d f14, f20, f20
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x17, (x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x20, -1637
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 1(x10)
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 32
fminm.s f13, f13, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rmm
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x20, x19
fminm.d f17, f13, f15
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x14, -738
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4619352501751110437 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9177534134879246479 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3585171555 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 6
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x13, (x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x18, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x14
fmsub.s f20, f18, f14, f14, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
add x14, x13, x20
fmaxm.d f17, f19, f13
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x15, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x18, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 9(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
c.ebreak
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
minu x16, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x16, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rdn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
and x15, x18, x20
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 5(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x19, fflags, x0
fmaxm.s f20, f18, f20
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
or x15, x13, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence irw, r
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3608387707 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1107426294 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x14, x16, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
fmsub.d f19, f17, f17, f20, dyn
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x15, x15, 55
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f16, f15, f20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x17, 34
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x14, (x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x15, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x19, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x19, f13, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x20, x20
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x19, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x13, x18
c.lui x20, 0x5
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x15, 561
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x17, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 460
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x15, 90
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rne
csrrs x18, fflags, x0
fmul.s f16, f20, f20, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x18, f16, f20
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
fmax.d f19, f16, f16
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x18
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x13, x20, -510
li x8, 2415919066
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x18, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x18, x16, -1425
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
c.li x16, 28
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x14, (x9)
fminm.d f19, f17, f20
csrrs x16, fflags, x0
fli.s f16, 2.0
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x13, 0x6
li x11, 2415919048
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x16, (x11)
fminm.s f15, f15, f19
csrrs x15, fflags, x0
fltq.d x17, f19, f13
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x17, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 337760743 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x20, x17, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x17, x20
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 22
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 0(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x14
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 13(x12)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rne
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x11, 2415919042
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x16, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x18
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 8
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x18, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f13, 8.0
csrrs x17, fflags, x0
fmul.s f17, f14, f14, dyn
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x14, (x9)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x14, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x19
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x15, -86
c.lui x15, 0xfffe0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x13
fmaxm.d f13, f17, f17
csrrs x13, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 1324
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x13, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x18, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x20, x13, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 26
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919059
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -786237288673196739 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4849901480190885991 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 14(x9)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 31
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x14, x14, x17
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x13, -33
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x13, 40
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x13, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 26
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x18, (x8)
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x20, x17, 1632
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 39
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, mscratch, 3
fence.i
li x12, 2415919047
li x20, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x12)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x13, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x17, x15, 24
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x17
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x19, x17, x14
fminm.d f15, f16, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 15
fmaxm.s f20, f16, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x19, x14, 43
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x17, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x16, x19, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1813
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x20, 19
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x18, x13
li x10, 2415919072
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x10)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 16(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x14, x18, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x18, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x17, x18, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x18, 3
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x15, -462
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 4(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919072
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x15, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x19, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x15
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 1(x8)
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x13, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bset x20, x16, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
or x15, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x18
fsgnjn.d f17, f15, f15
csrrs x16, fflags, x0
c.lui x20, 0xffff9
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x18, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 7
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 9(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rne
csrrs x14, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x20, mcause, 6
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x17, x15, -1559
fnmadd.s f16, f17, f17, f13, rup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rmm
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f16, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x8)
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
min x18, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x17
fminm.s f16, f14, f19
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x19, x20, x16
li x10, 2415919053
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x17, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 23
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x20, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x13, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x18
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x20, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 0(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x19, fflags, x0
li x9, 2415919051
li x18, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x18, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 43
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x19, instret, 26
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 56
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 15(x10)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x16, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x13
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919058
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x16, (x9)
c.li x16, -29
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x13, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x13
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x15
lui x14, 1007616
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x15, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x18, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
feq.s x19, f16, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x17, -262
c.lui x16, 0x5
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 1(x11)
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xffff4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 28
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x19, x17
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 9(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1148523432 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3678036244 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x17, x16, x16
lui x18, 241664
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x14, -801
li x10, 2415919039
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x18, (x10)
fminm.s f15, f20, f13
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x20, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x20, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x18, 9
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x15, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x15, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 3(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x14, x18
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x15
fltq.s x15, f15, f13
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x20, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x20, (x11)
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 1(x9)
fence.i
li x11, 2415919071
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x20, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x15, x14, -1446
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x13, 1124
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 59
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x20, 161
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x19, -970
fence.tso
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x18, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 25
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x19, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x17
c.li x15, -31
fence.i
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 5(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x18
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 10(x11)
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x20, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f18, f18, f18, dyn
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x17, (x9)
c.nop
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 45
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x13, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x16, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 57
li x8, 2415919072
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x13, 858
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x15, (x8)
lui x16, 638976
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x17, 1927
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x20, 160
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x14, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x13, x19, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x19, fflags, x0
fence irw, w
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x13, -1712
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 414
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x13, 1090
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 2
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 25
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2565585660535752390
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, mscratch, x17
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 21
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 37
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x13, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 0(x11)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f20, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -1871314952229013028
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x17
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x20, (x9)
flt.d x20, f20, f20
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x20
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
c.li x14, -6
fli.d f13, 0.3125
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 2
fsgnjn.s f15, f18, f18
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919049
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x17, (x12)
fltq.s x20, f16, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 10(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x17, x14
csrrci x19, mtval, 26
c.li x14, 24
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rdn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x18, x18
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 6(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x17, fflags, x0
fli.s f19, 0.3125
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x20, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
and x17, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 5
li x9, 2415919062
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x14, (x9)
fnmadd.d f18, f14, f16, f16, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x13, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x17, x17, x18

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