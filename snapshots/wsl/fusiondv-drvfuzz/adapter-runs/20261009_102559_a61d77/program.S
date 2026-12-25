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
li x13, 0xad3c171b774931e8
li x14, 0x376fa2139005f642
li x15, 0x1a4d44e1c00b2fad
li x16, 0x399a05e4d7f65513
li x17, 0xfee710dd7cba9244
li x18, 0x8f87fcae88223172
li x19, 0x74563eba49992736
li x20, 0xee6b612d7673b614
li x8, 0xdda6348a56304e76
fmv.d.x f13, x8
li x8, 0x3dd56c5a9cb5d423
fmv.d.x f14, x8
li x8, 0x283cb5d409b10e9c
fmv.d.x f15, x8
li x8, 0xb733ce412240233c
fmv.d.x f16, x8
li x8, 0xfeedf166a722f863
fmv.d.x f17, x8
li x8, 0xe7ad06d217811a9b
fmv.d.x f18, x8
li x8, 0xe268c392b2d57eee
fmv.d.x f19, x8
li x8, 0x2a4caa3930c6b6b8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x27e1ebf46c91938a
sd x10, 0(x9)
li x10, 0x2e8c4e0b5bd2aa43
sd x10, 8(x9)
li x10, 0xfbf4438efbe0f7fc
sd x10, 16(x9)
li x10, 0xb4cce4ffaa73ce81
sd x10, 24(x9)
li x10, 0xa03a7e26921d4937
sd x10, 32(x9)
li x10, 0x2b585d00167455ad
sd x10, 40(x9)
li x10, 0xe6fb8f61214ea4fb
sd x10, 48(x9)
li x10, 0x613d792eb902b39e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.lui x20, 0xf
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x14, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x16, 44
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 6(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, 1314
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 48
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x14, (x12)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 8(x12)
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 18
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 15(x8)
fdiv.d f14, f19, f19, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -3
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
or x17, x19, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x14, 800
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x19, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x16, (x11)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x15, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x20, (x8)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x8)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x20, 1964
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 22
li x14, 1 # SDModel boundary_value: integer boundary operand
max x14, x14, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -1846
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x13, x17, -1976
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x13, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 22
fmsub.d f13, f19, f19, f15, rdn
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 50
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x16, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x13, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x14, 1250
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x13, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x19, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fmadd.s f20, f14, f14, f15, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 51
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x15, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x20, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x13, (x11)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 11(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 0(x11)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x16, f14, f14
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x18
csrrci x19, instret, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x15, x19, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x13, 0x1b
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x18, (x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919065
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x20, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x17, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x13
li x10, 2415919057
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x17, (x10)
fmaxm.d f13, f20, f15
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fli.s f16, 0x1.0p-8
csrrs x20, fflags, x0
li x10, 2415919055
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x15, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 55
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 12(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x17, 0x1d
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rmm
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x15, fflags, x0
c.li x20, -17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 51
fleq.d x20, f18, f16
csrrs x18, fflags, x0
fminm.d f13, f20, f19
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8333613905637121720 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x17, x13, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 1(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x15, x13, x17
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 4(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, dyn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x16
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 6(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x18, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
subw x20, x20, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x13, x16
fdiv.s f20, f13, f13, rmm
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 14(x8)
li x9, 2415919062
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x15, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x18, x16
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x14, x15, 62
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x18, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 346630715384235718 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7697318201269623686 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
fmaxm.d f13, f20, f15
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x13, x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x18, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rne
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2415919035
li x17, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x17, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x16, (x8)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
c.li x16, 25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x17, x15, -878
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 38
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x14, x18
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f17, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x20, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x15, (x9)
fmaxm.d f18, f19, f14
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
and x15, x13, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 9(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x18, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x17, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -1960
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x17, 10
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x16, x15, (x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 12(x9)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x13, 35
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f13, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x15, x19, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x17
li x17, -946027193761528093
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch0, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x14, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x18, x14, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x17, (x8)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x19
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 49
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x18, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, 378
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x15, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x16, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x20, (x9)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f16, f15
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 19
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x14, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x17, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rdn
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919059
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x13, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -1053
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 11(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x16, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x19, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x18, x15, -1000
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
fmaxm.s f17, f20, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x18, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x18
c.lui x18, 0x1c
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1733985446 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 39
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, fcsr, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 63
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x9, 2415919058
li x13, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x19, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x9)
lui x17, 589824
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x8)
csrrsi x14, dcsr, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence iorw, i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x15, x20
fence.tso
fltq.s x19, f20, f18
csrrs x17, fflags, x0
li x20, 0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 15(x11)
fnmadd.s f13, f16, f14, f14, dyn
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x13, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x16, 11
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2337612748 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 189551417 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, 0x1.0p-8
csrrs x20, fflags, x0
fmadd.d f16, f16, f13, f13, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f13, f15
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f19, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x14
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x20, x18, x15
fadd.s f16, f16, f16, rdn
csrrs x15, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 1242
fminm.d f14, f16, f18
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1406
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919042
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x18, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rne
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fmaxm.d f19, f14, f18
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f16, f20
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x16, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x15, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x13, 24
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 354
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x16, x15, -1157
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x17, x15, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x19, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x20, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x14, -491
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x19
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x15, f20, f20
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rtz
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x13, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x17, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x20, (x9)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 4(x10)
c.li x13, -26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x14, x13, x15
fli.d f15, 0x1.0p-7
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x13, fflags, x0
c.li x14, -2
li x18, -1 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x18, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x19, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x15, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x20, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 13
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, dyn
csrrs x19, fflags, x0
c.lui x19, 0x15
csrrsi x19, time, 31
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 4
li x10, 2415919042
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x16, (x10)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 13(x9)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x16, f17, f20
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1282
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x16, x17
fence.i
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
fminm.d f16, f14, f17
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x19, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x13, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 7
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x18, (x10)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 14(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2618313933508371331 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -657941978290312943 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f17, f18, f17
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x17, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x18, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
lui x19, 487424
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 17
li x19, 1 # SDModel boundary_value: integer boundary operand
minu x19, x19, x19
fminm.d f15, f19, f15
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 4(x10)
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x15, f15, f18
csrrs x18, fflags, x0
lui x13, 471040
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x20
fsub.d f14, f20, f20, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x14, -467
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 1(x12)
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x18, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
fminm.s f17, f17, f17
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x13, x18, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 35
lui x16, 630784
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x10, 2415919057
li x18, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x16, (x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x14, 44
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 6(x9)
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x20, (x10)
li x12, 2415919041
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x15, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x17
c.lui x16, 0x1c
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
fence.i
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 15(x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 3(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x15, (x9)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x20, x19
fleq.d x20, f17, f15
csrrs x15, fflags, x0
fence ir, r
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x17, 54
csrrci x18, instret, 3
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x17, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1741514919 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2356511540 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f20, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x15, -847
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x17
fence.i
fminm.d f16, f20, f18
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x14
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 11(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x20, x17, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 2(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 4(x10)
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 2(x12)
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x18
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 7(x12)
fnmsub.s f17, f20, f17, f17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x19
c.li x17, 10
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x18, 41
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x16, x18, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x17, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x16, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 60
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x14, (x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919058
li x18, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x18, 50
li x14, -1 # SDModel boundary_value: integer boundary operand
min x19, x14, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 17
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -871
fence ir, o
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x18, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 63
li x12, 2415919036
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x18, x14
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 3(x8)
csrrs x16, fflags, x0
lui x18, 716800
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 115
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f20, f17, f17
csrrs x19, fflags, x0
fli.s f13, 2.5
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x12)
flt.d x14, f17, f17
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x18
c.lui x18, 0xfffe6
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, -27
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x16, x13
li x17, 28
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x15, fflags, x17
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x13, f20, f16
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