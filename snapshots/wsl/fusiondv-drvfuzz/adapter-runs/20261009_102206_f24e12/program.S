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
li x13, 0x1c76c53fbe63753e
li x14, 0x55436290505b6e22
li x15, 0xaa71bb9d387bc80a
li x16, 0xee46e5c9bfaedf2
li x17, 0xd05c66600bcfae0a
li x18, 0x50fe778b64b520fe
li x19, 0x86e6b17fd76b3993
li x20, 0xe2fa09e876f4b97a
li x8, 0x315d7d050b021730
fmv.d.x f13, x8
li x8, 0x8baba6e1e39de440
fmv.d.x f14, x8
li x8, 0xccccf012ec4c9235
fmv.d.x f15, x8
li x8, 0x17027291a1e7d49a
fmv.d.x f16, x8
li x8, 0x4e67771b2da39346
fmv.d.x f17, x8
li x8, 0x9c1f282ed3195173
fmv.d.x f18, x8
li x8, 0xacc833663703f203
fmv.d.x f19, x8
li x8, 0x61248d3400e5391a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa950f2057477d1d4
sd x10, 0(x9)
li x10, 0xb648199491aa9fd
sd x10, 8(x9)
li x10, 0xc91ab009ce848d0d
sd x10, 16(x9)
li x10, 0xf0a970e906027a12
sd x10, 24(x9)
li x10, 0x855f446b26e4c48c
sd x10, 32(x9)
li x10, 0x114f46b1656ec71f
sd x10, 40(x9)
li x10, 0xab9fdf85dee9c10d
sd x10, 48(x9)
li x10, 0xbeaa403f34d24b40
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x16, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x20, -1318
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x19, x14, x14
li x12, 2415919066
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x15
fle.s x17, f15, f15
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x15, 43
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
add x14, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 9(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
fmsub.d f18, f20, f20, f19, rtz
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f17, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x14, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x18, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x19, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x14, x13, x14
c.ebreak
csrrsi x13, dcsr, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x19, x16, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032
li x14, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x17, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x14, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4399654249606292011 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 6836123050513932123 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x17, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x14, 606208
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x18, (x11)
li x8, 2415919044
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x16, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x13, x19, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x15, x18
fmsub.d f15, f19, f13, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, mcause, 29
fnmsub.s f19, f18, f18, f13, dyn
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 5
fminm.d f15, f20, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 31
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x19
li x12, 2415919039
li x17, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x15
c.li x14, -12
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x20, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x14, x18
fleq.s x16, f15, f18
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rne
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x19, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x14, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 22
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x20, 38
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x19, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x14, x16, 46
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 1(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3595979737 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 950499013 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
fmaxm.d f19, f17, f17
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x15
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 5(x11)
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x18, 1701
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x15, x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x18, x20
c.li x19, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 2(x12)
csrrs x15, fflags, x0
feq.s x14, f18, f18
csrrs x17, fflags, x0
fmaxm.d f18, f16, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919060
li x18, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x13, -235
fltq.d x19, f19, f13
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x9)
fmsub.s f15, f18, f18, f13, rup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x17
li x12, 2415919063
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x18, (x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 4(sp)
fmin.s f19, f17, f17
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x18, -897
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f13, f18, f19, f19, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x16, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f18, 4.0
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
max x15, x19, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x17, x20, 1689
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1244
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x20, 1858
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x18, 169
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x19, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x17, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x19, 348
csrrwi x13, instret, 20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
or x17, x17, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x17
c.lui x18, 0xffff3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x13, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 44
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x17, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x18, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x18
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
add.uw x15, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x13
csrrsi x14, mtval2, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919071
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x15, (x8)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 5(x8)
csrrs x20, fflags, x0
c.li x20, 24
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x20, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 58
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fence.i
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 3(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x19, x17, 1222
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x13
li x12, 2415919063
li x15, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x15, (x12)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x17, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x13
fltq.s x19, f15, f13
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 42
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x20, (x9)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x19, instret, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 1
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 41
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x18, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x17, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x19
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 10(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f16, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x13, 41
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x14, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x15, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 23
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 5
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x19
fli.d f13, 0.3125
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 54
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x17, x15, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x14
fmaxm.d f18, f13, f20
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x13, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f20, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 9
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x17, -469
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -207
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x20, (x12)
li x8, 2415919047
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x15, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x14, 27
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x13
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 13(x12)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x20, f15, f15
csrrs x16, fflags, x0
li x8, 2415919043
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x16, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rne
csrrs x14, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2943912168 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3119737401 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x16, 52
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 56
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5565105272221931319 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6565486769019812540 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 24
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x18
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x17
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
fle.s x20, f18, f18
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 48
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 8(x10)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x13, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x18, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x8)
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919071
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x17, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x13, x17
c.li x17, 30
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 48
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x16, x15, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x14
fadd.d f18, f15, f15, dyn
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x10, 2415919059
li x15, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x18, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x20, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x17, x16, x17
li x10, 2415919068
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x17, (x10)
fence.i
fleq.d x18, f15, f15
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1374
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x16, x13
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x18, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
min x14, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919048
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x15, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x14, x13, -128
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919049
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x17, (x8)
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x18, (x12)
li x12, 2415919049
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x20, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f15, f16, f16, f20, rtz
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x20
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -11
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x14, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x18, fflags, 5
c.ebreak
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 15(x10)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 51
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x17, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x15, x19, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x13, -159
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8215331931987146044 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
add x20, x14, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
max x16, x19, x19
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x18, (x11)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x19, x20, 13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x15, 872
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rne
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x13, 11
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x13, x19
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x17, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x18, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x13, x13
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x15
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 6(x9)
fleq.d x13, f17, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
min x13, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.d f15, f19, f18
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x18, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x20, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x19, -1418
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1485046488 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x15, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 379
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x15, x14, x15
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 9(x12)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 14
fence.i
fnmsub.d f19, f16, f14, f14, rmm
csrrs x18, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 2(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f16, f13
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x20, (x8)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x15, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
min x17, x19, x15
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x14, 45
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x14, x16, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 1(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x13, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x18
li x12, 2415919060
li x15, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x20, -1112
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x20, fflags, x0
fmaxm.s f17, f19, f14
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x17, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x14, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x18, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, dyn
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 1(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 8
fli.d f17, 0x1.0p-7
csrrs x13, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x15, x16
fltq.s x16, f19, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f14, f14, f14
csrrs x18, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 11
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x16, -880
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x16
li x10, 2415919064
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x16, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f14, f15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rtz
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x14, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 14(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x18, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 14
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x12)
csrrs x18, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 14(x12)
csrrs x19, fflags, x0
fleq.d x15, f13, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x19, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 25
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x13, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x17, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
add x16, x15, x14
fence.tso
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fltq.s x17, f18, f19
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 14(x10)
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x19, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 15(x11)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 6
fltq.d x19, f18, f16
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
csrrwi x17, cycle, 14
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x19, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f15, f18, f18, f18, rmm
csrrs x13, fflags, x0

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