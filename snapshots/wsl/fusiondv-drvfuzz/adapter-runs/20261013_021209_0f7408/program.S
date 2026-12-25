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
li x13, 0x3019c053c4806a1c
li x14, 0xdaf6804776f5f17
li x15, 0xa8419a8dc00d9f89
li x16, 0xaa606df7b86ddfee
li x17, 0x1cf46da3043e53e5
li x18, 0x143ac46d15a5eab8
li x19, 0xe309cf17bb546eb0
li x20, 0x61782af5dd6f59e3
li x8, 0xc8ad47895a4beacd
fmv.d.x f13, x8
li x8, 0x18b1cde478b4844c
fmv.d.x f14, x8
li x8, 0xf0f789c830183660
fmv.d.x f15, x8
li x8, 0x4c6d11c110678927
fmv.d.x f16, x8
li x8, 0x6e54c8fb5c661e5
fmv.d.x f17, x8
li x8, 0x33ae74fdcd69a817
fmv.d.x f18, x8
li x8, 0xda68a2e7e5fe0e8a
fmv.d.x f19, x8
li x8, 0xffb8ea592108a2c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d32386a513f581b
sd x10, 0(x9)
li x10, 0x4b4c97c196118df0
sd x10, 8(x9)
li x10, 0xb1dd269a9c02380a
sd x10, 16(x9)
li x10, 0x297ebba5a48a7483
sd x10, 24(x9)
li x10, 0xd52f71852f49f4d5
sd x10, 32(x9)
li x10, 0x31373a3607c8856a
sd x10, 40(x9)
li x10, 0x26312116914aadbd
sd x10, 48(x9)
li x10, 0xe68d6b44a9e2b90d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x17, 41
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 28
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 5(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x15
lui x20, 262144
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x20, x13, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x15, (x12)
csrrci x14, dpc, 9
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x16, (x12)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x12)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 47
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f20, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919045
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x20, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f13, f14
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x13
fltq.s x13, f17, f20
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x19, (x8)
csrrwi x18, instret, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f13, f17, f17, f15, rtz
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x18
fmin.d f19, f16, f16
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x19
fence iw, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x14
li x11, 2415919066
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x14, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x13, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x18, (x9)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x15, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x12, 2415919040
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x20, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x16, (x8)
fnmadd.s f19, f20, f19, f19, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
bset x18, x17, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fleq.d x14, f17, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -1907
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x13, -999
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x14, (x10)
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 21
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f19, f17, f17
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x18, -1987
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x15, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x19, x16, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 0(x12)
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x17, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x14, fflags, x0
fli.d f17, 0x1.0p-4
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 50
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, dyn
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
add x20, x20, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x14, -388
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4093648521 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 315017897 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 56
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x16
fltq.s x16, f19, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x13, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x10)
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x15, (x10)
c.nop
csrrci x14, fcsr, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x11, 2415919060
li x16, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x17, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 26
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 3(x10)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 4(x12)
fminm.d f16, f18, f20
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x17, x13
fmaxm.s f17, f15, f14
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x20, (x12)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x16, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x13, f18, f18
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x19
fltq.d x19, f13, f20
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x9)
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rdn
csrrs x15, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x17, x17, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x19, x13, (x11)
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 11
c.lui x16, 0xffffb
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x15, f16, f19
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 5
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -152
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x15
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 15(x11)
fnmadd.s f18, f19, f19, f19, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919069
li x14, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x17, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 18
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 1696
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x17, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x15, x20, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x9, 2415919057
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x20, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x15, 299
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x13
fleq.s x17, f16, f17
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x8)
fli.s f18, nan
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -14
li x10, 2415919055
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x19, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x15, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f20, f14, f13
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x18, x19
fnmsub.d f20, f13, f13, f15, rdn
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 4(x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
fli.d f19, 0x1.0p-15
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2317117428080157797 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7380684424876500057 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x13, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, dyn
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 8(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919066
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x16, (x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x11)
fence.tso
fminm.d f18, f16, f18
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775783
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x15, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x14, x17
c.li x18, 5
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x13, 29
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x20, x14
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x13
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x17, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x19
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 62
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
max x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x20, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 8(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x15, x16, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
add x16, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x15, x20, 29
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x18, x17, (x11)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x10)
csrrs x16, fflags, x0
fltq.d x15, f13, f14
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x16
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
fadd.d f17, f18, f18, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x13, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 48
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1390
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x19, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x18, x16
li x14, 779798155400889558
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x17, x19
fli.d f17, 0x1.0p-8
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x19, x14, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x19, x20
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x18
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x20, (x9)
fmax.d f20, f17, f17
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x19, (x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x15, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x16, x18, x15
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x16
fsgnj.s f18, f17, f17
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 14(x12)
fleq.s x19, f19, f15
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x17, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 7(x8)
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 22
fence.i
fminm.s f19, f14, f18
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x20, x17
fltq.s x16, f15, f18
csrrs x16, fflags, x0
fminm.d f17, f13, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, -8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
c.li x20, 26
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 12
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 6(x9)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 15(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x20, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x17, x20, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x18, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1035
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 10(x9)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f20, f13
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x20, x14
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 9(x9)
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 4(x12)
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x17, -2004
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x16, x15
fmsub.d f17, f18, f19, f19, dyn
csrrs x14, fflags, x0
fleq.d x16, f19, f20
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x16
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 13(x10)
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
min x19, x18, x19
fnmsub.d f17, f19, f19, f17, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x13, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x16
li x9, 2415919063
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x18, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x20, x17, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x17
fmin.d f13, f15, f15
csrrs x14, fflags, x0
lui x13, 401408
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x20
fminm.d f18, f19, f15
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x20, x15, 15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 56
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1508
fleq.s x13, f20, f15
csrrs x20, fflags, x0
fmsub.d f17, f19, f13, f13, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f15, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rup
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x20, (x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 5(x10)
csrrs x20, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x17, (x9)
fmaxm.s f18, f20, f15
csrrs x20, fflags, x0
fleq.d x20, f17, f15
csrrs x19, fflags, x0
fleq.s x20, f19, f20
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -1617
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x14, -1574
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f17, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmaxm.d f18, f15, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 54
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 5
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 8(x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1622972597 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 46453099 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x18, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x20, (x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -5
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fleq.s x17, f14, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x19, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x13
fmadd.d f18, f13, f13, f17, rtz
csrrs x17, fflags, x0
li x12, 2415919053
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x15, (x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 14(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 13(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
fltq.d x19, f14, f15
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x13
fnmsub.d f13, f16, f16, f16, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x18, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x16, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 4(x11)
li x16, 3805661176940386970
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mscratch, x16
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x19, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x19
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x14, x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x20, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, 1324
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 11(x9)
c.li x15, 6
li x20, 1 # SDModel boundary_value: integer boundary operand
ori x16, x20, -1861
fsub.s f20, f16, f16, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -2
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x18, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 1544
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x16
fli.d f15, 0x1.0p-7
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rup
csrrs x16, fflags, x0
fli.s f16, 0.75
csrrs x17, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x17, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fmsub.s f14, f19, f19, f14, rtz
csrrs x13, fflags, x0
lui x15, 696320
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x17
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 9(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
max x14, x16, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x14, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 14(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
or x19, x20, x19
fence ow, ir
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x19, x19
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2552230382168669022 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3450381264192734448 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f20, f19, f16
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x13, -1363
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
fence.i
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 3(x9)
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1024
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x18, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x17, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x12)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 6(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1389
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x15
fli.s f17, 0x1.0p-16
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x13, x18
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x13, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919055
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x18, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rmm
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x15, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 1(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x20, x16, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 32
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x15, -1208
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 5(x12)
li x13, 115
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x13, fcsr, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)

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