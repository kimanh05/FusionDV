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
li x13, 0x57ccac41d61ef24a
li x14, 0xaf47209f23455142
li x15, 0x9bf3a5b2f227c168
li x16, 0xd532f5413c0c154a
li x17, 0x8d99e9a6e51f9f6a
li x18, 0x9ea8d7fc00a7a63c
li x19, 0x5f9e071bb3294429
li x20, 0x46b39308ce80bf77
li x8, 0xffdca85877cc27c4
fmv.d.x f13, x8
li x8, 0xe28e549162f38957
fmv.d.x f14, x8
li x8, 0x5c1f26954a941207
fmv.d.x f15, x8
li x8, 0xb5a5e5e2ddc54e62
fmv.d.x f16, x8
li x8, 0xb130650b6a3108ba
fmv.d.x f17, x8
li x8, 0xf9a2910dd2780a36
fmv.d.x f18, x8
li x8, 0xe52298193bb39b78
fmv.d.x f19, x8
li x8, 0xfb144e2dd8b852e5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe728f67534edf3ea
sd x10, 0(x9)
li x10, 0xc87cb3d7624cd915
sd x10, 8(x9)
li x10, 0xc0af03423f05dc3
sd x10, 16(x9)
li x10, 0x26b4f4e01f33e62b
sd x10, 24(x9)
li x10, 0xe995f8b59cb7ffc7
sd x10, 32(x9)
li x10, 0xc2c996649bb6e4b7
sd x10, 40(x9)
li x10, 0x35b859e488e6d5b3
sd x10, 48(x9)
li x10, 0x1f70e4eed5df2fe0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x15, x14
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 10(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
or x15, x17, x13
fltq.s x14, f16, f14
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
li x9, 2415919054
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x16, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x19, x15, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x12)
fnmadd.d f17, f14, f16, f16, rtz
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x18
fnmadd.s f19, f19, f19, f19, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 8(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x20, -729
c.lui x18, 0x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x17, x18
li x10, 2415919033
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x15, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x19, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x19
li x12, 2415919048
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x16, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x17, f16, f16
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f13, f20, f17
csrrs x15, fflags, x0
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f14, f19, f19, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x16, 11
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x17, -488
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x18, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1721
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x20
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 10(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 14(x8)
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
csrrwi x19, mcause, 22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x13, x15, 661
li x14, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
fence.i
fminm.d f20, f13, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x18, fcsr, 13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rmm
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x20, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 26
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x10)
fli.s f14, inf
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x8)
csrrs x19, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 11(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x19, (x12)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 5(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x19, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x16, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x19, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 12(x12)
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 6(x10)
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
xori x19, x18, 141
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rne
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 3(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f17, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -798
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x16, -1662
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x17, (x8)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 4(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f18, f13, f15
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x13, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 4.0
csrrs x13, fflags, x0
fmaxm.s f14, f15, f20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x17, (x11)
fmaxm.s f15, f14, f13
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 2(x11)
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 15(x8)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 9(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x20, 48
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x13, x18, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rtz
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x20, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f19, f20, f20
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
fminm.d f16, f16, f14
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 52
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x17, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 37
li x17, 0 # SDModel boundary_value: integer boundary operand
bext x14, x17, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x15, fflags, x0
csrrsi x18, fcsr, 17
fli.d f15, 128.0
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x13, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 23
fmsub.s f14, f15, f15, f14, rne
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x14, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x14
fli.s f18, 0x1.0p-3
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x20, x15, x15
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x19
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 7(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 26
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x17, x20
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x13, x13
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 13(x12)
fdiv.d f16, f13, f13, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 6(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x16, 49
fli.s f20, 0x1.0p-3
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, 967
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x18, f19, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f19, f18, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f15, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x14, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x14, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x18, (x9)
csrrwi x20, time, 31
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4036547234226564116 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -137175876931740148 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 39
fence.tso
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rdn
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x18, (x9)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 3(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x20, 1287
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
fleq.s x18, f14, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x13
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 12(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x13, (x11)
c.lui x13, 0x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
max x17, x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2307991039201713981 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4526634799007472455 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 46
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x16, (x9)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x8)
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 14(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 15(x10)
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 9
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x14, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x14, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x11)
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rne
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 38
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x14, 81
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3183007352 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 777322663 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x19
li x14, -720323087161797644
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrw x20, mscratch, x14
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 10(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x17, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x15, x13, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f16, f14, f14, rne
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x18, x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, 9
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x14, 1509
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x9)
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 4(x10)
li x8, 2415919065
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x17, (x8)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 1(x9)
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x16, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 8(x11)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1087390499501326004 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, 25
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 6(x8)
li x14, 1141048584
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x19
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1312143680 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x14, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x13, 0xffff9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f13, f17, f19
csrrs x20, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 53
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x16, x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x17, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x20, x20
fnmadd.s f17, f13, f13, f15, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f13, f14, f19
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 1(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 8(x12)
csrrs x16, fflags, x0
fltq.d x16, f16, f19
csrrs x19, fflags, x0
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 4(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 12(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 22
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x15
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, 1441
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x15, x17, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x16, x17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 10(x12)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 8(x12)
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 6
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x15
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rtz
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
csrrsi x15, time, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fmaxm.s f18, f17, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 1019
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x15, (x10)
li x12, 2415919066
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f16, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x17
fmsub.d f16, f20, f15, f15, rtz
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x16, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x13, x14, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 4(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x16, x16, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x20, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x14, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
c.li x16, -13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 62
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x20, x17, 460
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x16, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x18, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x17
c.nop
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x18, -1686
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x18, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 3
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x20, x17, -735
fdiv.d f13, f15, f15, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rne
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 13(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x18, x18, -1834
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 6(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919058
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x16, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 7
fminm.d f16, f13, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f20, 0.3125
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x19, x20, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3268629216 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.d f17, 8.0
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
fminm.s f16, f19, f16
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x20
fmin.s f17, f20, f20
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x18, 0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x13, x16
csrrsi x14, fcsr, 28
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x17, x14
feq.s x13, f19, f19
csrrs x20, fflags, x0
li x12, 2415919047
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x18, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 11
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x15, x20
li x9, 2415919040
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x13, (x9)
fli.s f20, 1.5
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x16, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x15
fmul.s f14, f19, f19, dyn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x19, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x20, (x10)
li x12, 2415919032
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x20, (x12)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 1(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x20, x13, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f15, f18
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x15, (x9)
c.lui x17, 0xffff9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x14, (x11)
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x18, x13
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x16, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 21
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x20
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x10)
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x16, x16
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 15(x8)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x18, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bext x14, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 28
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x14, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x14, x16, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 8(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x19, 13
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x19
c.li x17, -27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x19, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919072
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x14, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x13, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x14, 545
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x19, (x9)
c.li x13, 1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x13, x16, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x20, (x10)
fmaxm.d f15, f14, f17
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 1
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 1(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x19, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x16, (x10)
fleq.s x16, f16, f15
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 397
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x17, (x9)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x13, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
and x13, x19, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x20, x18
fleq.d x20, f17, f15
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x15, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x13, x19, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1061159337 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x9)
fmaxm.s f14, f20, f15
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 14
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1752
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x19, x19, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 27
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 10(x10)
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x14, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x18, x16
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 11(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2528074747 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3942531428 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x19, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 7
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x20
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x17, x18, 638
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x19, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x16, x20, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x17
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 63
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 44
fli.s f14, 0x1.0p-7
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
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