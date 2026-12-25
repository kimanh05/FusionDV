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
li x13, 0xda78a117bc922405
li x14, 0x26229fb0a9cd6318
li x15, 0x622ece9c8cd44ae7
li x16, 0x47e448117ef8548
li x17, 0x22c0ffe8b7fa81dd
li x18, 0xb0d3d9ebccba208f
li x19, 0xdb9c39244592eeeb
li x20, 0xc9a904fefbd01de8
li x8, 0xadffede14a097ffc
fmv.d.x f13, x8
li x8, 0x9c838a8ddf8db9e1
fmv.d.x f14, x8
li x8, 0xf9e7a10f017b8435
fmv.d.x f15, x8
li x8, 0x44c1818e208fd5a
fmv.d.x f16, x8
li x8, 0xca67ce4f2587614a
fmv.d.x f17, x8
li x8, 0xdc657500d00b60b3
fmv.d.x f18, x8
li x8, 0xece554ee351698f9
fmv.d.x f19, x8
li x8, 0xd945f199feffc322
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2106c56ce15233c5
sd x10, 0(x9)
li x10, 0xd8d91507115aecf5
sd x10, 8(x9)
li x10, 0xa04cd0f4287bf650
sd x10, 16(x9)
li x10, 0xb5015eec931b872f
sd x10, 24(x9)
li x10, 0x648907db65bd4679
sd x10, 32(x9)
li x10, 0x9d9fd471fd5bddbc
sd x10, 40(x9)
li x10, 0x39aa9f74524a7412
sd x10, 48(x9)
li x10, 0xe6c51652d4f6dc7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
csrrci x13, mtval, 16
fli.d f13, 0x1.0p-3
csrrs x16, fflags, x0
flt.s x16, f15, f19
csrrs x14, fflags, x0
fsgnjx.d f15, f15, f15
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.li x14, -8
xori x14, x14, -961
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2496611691 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3674513602 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rdn
csrrs x14, fflags, x0
bseti x20, x15, 31
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
c.nop
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x17
fence orw, r
fli.d f19, 65536.0
csrrs x18, fflags, x0
addi x14, x17, -1444
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x18, x18, x15
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 4(x9)
csrrs x18, fflags, x0
sh1add.uw x14, x17, x18
c.li x16, 31
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x17, x20
li x12, 2415919044
fsw f18, 2(x12)
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rne
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, -4
flt.d x16, f16, f15
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x12, 2415919060
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x13, (x12)
sext.h x13, x14
froundnx.s f18, f14, dyn
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x19, 867
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x17, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 3
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x13, (x9)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 16(x8)
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x16, x18, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x20, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.d f15, f20, rne
csrrs x17, fflags, x0
li x12, 2415919055
lwu x14, 5(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 13(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x20, (x11)
feq.d x19, f17, f13
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x20, x18
li x11, 2415919055
amominu.w.aq x18, x14, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919068
c.sw x15, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, -4
or x15, x15, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x14, x17
c.slli x20, 7
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x19, fflags, x0
fsub.d f16, f18, f18, dyn
csrrs x20, fflags, x0
lui x18, 331776
li x2, 2415919035
c.ldsp x18, 0(sp)
fmv.x.d x16, f19
csrrs x15, fflags, x0
slli x16, x18, 49
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, dyn
csrrs x14, fflags, x0
lui x15, 741376
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x13, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x20, x20, 22
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 11
sh1add x18, x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x16, 1
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x16, x13
fmax.d f13, f14, f14
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 30
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x20, x14, x19
mulw x17, x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x14, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f20, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x16, x19, (x11)
fence.i
slli x17, x13, 63
fli.s f20, 0x1.0p-3
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -27
c.or x14, x13
fmsub.s f20, f20, f15, f16, rup
csrrs x17, fflags, x0
sll x20, x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -27
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x14, x20, x19
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x17, (x8)
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1571
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
fmadd.d f14, f20, f20, f19, rmm
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x16, 58
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x13
fence orw, iw
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x16, (x12)
fcvt.s.wu f13, x16, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 52
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x13, x19, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x18, fflags, x0
feq.s x17, f17, f13
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x15, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x19
flt.s x14, f20, f20
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 1(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x16, (x11)
remw x17, x19, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 36
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 15(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x15, x13, 1459
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x14, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 13(x9)
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x19, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x20, x13
fmadd.s f18, f15, f15, f16, rup
csrrs x18, fflags, x0
ctzw x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpopw x20, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x16, (x8)
fnmsub.s f18, f13, f18, f13, dyn
csrrs x17, fflags, x0
fminm.d f17, f17, f13
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x18, x17, x17
fmsub.s f16, f18, f17, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8244267128968581238 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f17, f13, f17
csrrs x19, fflags, x0
mulw x20, x20, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 46
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
fsub.d f15, f16, f15, dyn
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x17
sltiu x16, x20, -1428
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x20, x17
c.srai x13, 27
fence io, ow
fsgnjn.d f14, f15, f19
csrrs x17, fflags, x0
c.addw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x20, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x13, x19, -1539
sraw x13, x15, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x10)
c.add x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x15, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x19, fflags, x0
c.ebreak
li x8, 2415919051
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x16, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x15, 346
li x9, 2415919042
amomin.w.aq x16, x19, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x17, x17, -1945
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x15
li x10, 2415919032
amomaxu.d.rl x19, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh1add x14, x18, x19
slli.uw x15, x13, 29
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 16(x11)
fleq.d x13, f19, f18
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 60
fmaxm.d f20, f19, f13
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x16, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f16, x19
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x14, x19, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x14, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x17
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 7(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 0(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x20, 0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x20, x15, x20
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x20, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
max x13, x14, x17
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x19
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 3(x9)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 1(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x17, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x19
sll x15, x16, x15
fsgnj.d f13, f15, f16
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1426
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
cpopw x20, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
and x15, x20, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x19, 1426
fmin.s f19, f14, f15
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x19, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x15
c.ebreak
addw x19, x16, x17
c.ebreak
li x11, 2415919042
ld x18, 14(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x14, x18, 397
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x16, x19, x14
fcvt.wu.d x16, f16, rup
csrrs x18, fflags, x0
fsub.d f17, f17, f17, rtz
csrrs x19, fflags, x0
c.li x20, 5
li x11, 2415919072
lhu x19, 10(x11)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x18
bset x13, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2082913130842473037 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x15, f20, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2396920811 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x18, x19, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x17, (x11)
clzw x13, x14
sltu x20, x17, x15
li x11, 2415919060
c.sw x13, 8(x11)
fli.d f19, nan
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x16
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x12)
zext.h x18, x18
li x9, 2415919063
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x19, (x11)
fmaxm.d f14, f16, f19
csrrs x14, fflags, x0
div x17, x17, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x18, x17, (x10)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x18, mcause, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x13, x14
sh3add.uw x18, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 618
c.sub x14, x14
li x10, 2415919056
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x13, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x13, x13
li x11, 2415919038
li x20, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x17, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0x4
fleq.s x18, f14, f17
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
min x20, x16, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x14, (x11)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x18, (x9)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x9)
fsgnj.s f15, f19, f13
csrrs x16, fflags, x0
fsqrt.d f19, f19, dyn
csrrs x13, fflags, x0
slliw x14, x16, 21
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x17, x19, x18
fmax.d f16, f18, f18
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x18
fmaxm.d f18, f17, f20
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x20, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x19, x20, x16
add x16, x19, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x19
fmul.s f13, f16, f19, rdn
csrrs x16, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 24
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f19, f20, f19, rdn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x15, 385024
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 6(x9)
csrrci x18, mscratch, 28
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, 1993
li x10, 2415919042
amomin.w.aqrl x13, x14, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f19, f19, f18
csrrs x13, fflags, x0
fmaxm.d f15, f20, f14
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rne
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x16, x18
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fmv.w.x f13, x15
csrrs x16, fflags, x0
fminm.d f18, f13, f17
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6359228664393991435
csrrs x19, dscratch1, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f19, f15, f20, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x13, f13, f17
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x12)
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1672
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x13, x17
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
slli x16, x17, 15
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 16(x8)
csrrs x17, fflags, x0
c.ebreak
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x20, (x10)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x13, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x18, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f20, x17, rtz
csrrs x18, fflags, x0
fcvt.wu.s x19, f15, dyn
csrrs x14, fflags, x0
li x12, 2415919071
amoxor.d x19, x20, (x12)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 15(x11)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x13
li x8, 2415919072
lbu x20, 7(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 12(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x18
lui x19, 618496
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f17, f19, f16
csrrs x13, fflags, x0
fmaxm.d f20, f15, f16
csrrs x18, fflags, x0
fsgnj.s f18, f17, f15
csrrs x15, fflags, x0
mulh x17, x19, x17
fence.i
fclass.d x20, f18
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f19, f18, f18, rdn
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x18, x20
fnmsub.d f17, f13, f19, f20, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x15, -1011
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, dyn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x17, x14, 1604
fminm.s f16, f14, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x20, x19, x15
fsgnjn.d f17, f17, f17
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 21
fleq.d x20, f17, f19
csrrs x15, fflags, x0
fmadd.s f20, f19, f19, f18, rmm
csrrs x18, fflags, x0
li x11, 2415919051
amoswap.w.aqrl x13, x20, (x11)
sh2add.uw x14, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f15, x18, rtz
csrrs x19, fflags, x0
fmaxm.s f18, f16, f19
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x18
fminm.s f19, f20, f14
csrrs x19, fflags, x0
orc.b x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 63
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x20, (x12)
bexti x17, x17, 59
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x14, x20
li x9, 2415919068
lhu x17, 16(x9)
fleq.s x19, f16, f14
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
remw x16, x17, x19
c.nop
c.mv x15, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x20
li x10, 2415919059
li x13, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x14, (x10)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 10(x11)
csrrs x17, fflags, x0
fli.s f15, 1.75
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x19
fli.d f20, 1.5
csrrs x16, fflags, x0
li x12, 2415919048
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x17, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x11, 2415919060
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x17, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 24
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x15, (x12)
li x12, 2415919072
lhu x18, 6(x12)
c.mv x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x15
li x12, 2415919069
amomax.d x14, x13, (x12)
fcvt.s.l f16, x17, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 0x1.0p-4
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x17, x20, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rdn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x17, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x13, (x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x17
fadd.s f20, f17, f19, rne
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x13, 1668
li x10, 2415919053
fld f15, 10(x10)
csrrs x16, fflags, x0
li x2, 2415919062
c.lwsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x18, x16
fence.i
fleq.s x15, f15, f19
csrrs x16, fflags, x0
li x12, 2415919067
amoand.w.rl x15, x15, (x12)
li x9, 2415919050
lbu x20, 1(x9)
slliw x17, x15, 5
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 52
fmv.w.x f14, x19
csrrs x17, fflags, x0
srli x14, x18, 31
feq.d x15, f13, f13
csrrs x20, fflags, x0
li x12, 2415919055
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x18, (x12)
maxu x19, x20, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 8(x12)
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919048
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 13(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
c.li x14, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
fleq.d x20, f17, f13
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 0(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x20, x15, x13
fmaxm.d f14, f14, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919042
lw x17, 8(x10)
c.addw x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x20, f17, rne
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x19, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 5(x10)
fleq.d x13, f14, f17
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x19, (x9)
fdiv.d f14, f20, f20, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919057
amomax.w.rl x15, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919046
amomaxu.w.aqrl x15, x17, (x11)
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f17, f20, f20, f14, rtz
csrrs x13, fflags, x0
li x10, 2415919071
amoadd.d.aq x14, x17, (x10)
li x10, 2415919050
c.sd x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x17, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x16, x14
fence.i
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3037738685729691866 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4556023125237204913 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1107465868
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, dcsr, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x15, x14, x15
li x11, 2415919041
sd x17, 1(x11)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 12(x8)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x18, (x10)
fmaxm.s f15, f19, f19
csrrs x14, fflags, x0
mulhsu x16, x15, x19
fltq.s x20, f14, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f18, f16, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x10, 2415919067
sw x14, 13(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x15
fround.s f19, f20, rne
csrrs x18, fflags, x0
fmaxm.s f16, f13, f16
csrrs x14, fflags, x0
srli x15, x20, 57
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 52
fsgnjn.d f16, f14, f14
csrrs x14, fflags, x0
cpopw x14, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x20
fmul.d f16, f20, f20, rdn
csrrs x16, fflags, x0
fmsub.s f19, f20, f13, f17, rtz
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f16, f17, f13, f13, dyn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
binv x17, x16, x19
fli.d f14, 2.0
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x18, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x20
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 11(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x16, (x8)
lui x17, 389120
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x20, x20, 8
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f16, 0x1.0p-16
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x16, -1438
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
fleq.s x18, f18, f16
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 39
sll x19, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
srlw x16, x16, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x13
li x10, 2415919071
amoor.d.rl x18, x15, (x10)
fcvt.s.w f15, x17, rne
csrrs x19, fflags, x0
fsgnj.s f17, f14, f20
csrrs x16, fflags, x0
fcvt.lu.d x17, f18, dyn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 35
minu x18, x18, x16
fence.i
fsgnjx.d f15, f13, f16
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 5
max x18, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x8, 2415919047
li x20, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x15, (x8)
fmaxm.d f18, f19, f19
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fli.d f14, 0x1.0p-3
csrrs x18, fflags, x0
srlw x18, x15, x13
fadd.d f20, f15, f20, rup
csrrs x14, fflags, x0
fclass.s x19, f20
csrrs x19, fflags, x0
fmadd.s f17, f20, f20, f16, rup
csrrs x19, fflags, x0
csrrwi x15, fflags, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0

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