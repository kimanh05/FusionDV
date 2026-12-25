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
li x13, 0x6e6e321f4e8028af
li x14, 0x92510c64e39651e4
li x15, 0xb0ac3609372f9452
li x16, 0x183479bf6983a9e5
li x17, 0xc510e174c592c21b
li x18, 0xc58751562dbc918b
li x19, 0x6ac2e5fd94dd48ba
li x20, 0x5affb01bd811f112
li x8, 0xebe15dab07986ca1
fmv.d.x f13, x8
li x8, 0x96c60c7ac252a18c
fmv.d.x f14, x8
li x8, 0x958cda4cd1970266
fmv.d.x f15, x8
li x8, 0x606a412802a79a58
fmv.d.x f16, x8
li x8, 0xbbd2d8a521c015c3
fmv.d.x f17, x8
li x8, 0x9a6ee25efa21fddb
fmv.d.x f18, x8
li x8, 0xa517194755215afb
fmv.d.x f19, x8
li x8, 0x4eea6bd412fe2215
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d2e892bb28299b2
sd x10, 0(x9)
li x10, 0x6635bb125fbee834
sd x10, 8(x9)
li x10, 0xe58783638b8cf5a5
sd x10, 16(x9)
li x10, 0x9f2f507d9d09feaf
sd x10, 24(x9)
li x10, 0xc001eceaeac3fe69
sd x10, 32(x9)
li x10, 0xa317f563937a71eb
sd x10, 40(x9)
li x10, 0x51bb0b9abd6e6139
sd x10, 48(x9)
li x10, 0xc2dc1b7d4c13ff86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 52
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x20, 29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
min x17, x15, x18
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x18
fleq.d x17, f18, f13
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x13
feq.d x13, f14, f14
csrrs x19, fflags, x0
fltq.d x20, f13, f14
csrrs x16, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x19, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x19, x17
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 1(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 620145079405495342 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f20, f15, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 58
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x18, 1057
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, dyn
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x15
fli.d f13, 2.5
csrrs x19, fflags, x0
fminm.d f18, f16, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 25
flt.s x16, f13, f13
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -1
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x13, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x19, 865
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f16, f20
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 8
li x10, 2415919071
li x14, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x13, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x13, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -831
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x17, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x15, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x15, f13, f18
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f20, f15, f16
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x16, 31
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 12(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 3
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 4
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 3(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x16, fflags, x0
li x8, 2415919053
li x17, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x15, (x8)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x20
fli.d f13, 0.25
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x15, fflags, x0
fleq.s x16, f15, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fleq.s x17, f18, f19
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x15, x17, 1799
fnmadd.s f14, f17, f17, f15, rne
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 59
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 5
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x8)
lui x18, 237568
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x14, (x8)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 4(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x18, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x15, x14, -226
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1204
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x19, x16, -1642
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x20
fmaxm.s f15, f18, f20
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x18
fminm.d f20, f18, f15
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 10(x12)
csrrs x13, fflags, x0
fleq.d x14, f19, f17
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 63
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x16, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x18
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f18, f14, f15
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 45
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x16, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fli.d f19, 65536.0
csrrs x18, fflags, x0
fnmsub.d f16, f13, f20, f20, rtz
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x9)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x19, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x19, (x10)
fence.i
fltq.d x15, f20, f20
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 7(x12)
csrrs x17, fflags, x0
li x8, 2415919069
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1587817080 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x14, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x13, -1405
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 0(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, dyn
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919047
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x17, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fmaxm.s f19, f18, f19
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
fmul.d f13, f18, f18, rtz
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x13, 81
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x14, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fltq.d x15, f13, f20
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x14, x13, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x14
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 16(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x15, f19, f19
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x16, x17, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x13, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x15, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x16, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x13, x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 54
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
li x9, 2415919068
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x16, (x9)
li x12, 2415919032
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x19, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 124
fleq.d x13, f19, f15
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x16
fli.s f15, 16.0
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x20, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x13, (x11)
fence or, or
fnmsub.s f19, f15, f15, f14, rtz
csrrs x14, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x17, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x20
fleq.s x19, f17, f13
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x18
fmax.d f15, f18, f18
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x19, x17, -564
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f17, f20, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 14(x9)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 56
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -2
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x19, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x20, x15, x15
fnmsub.d f19, f15, f19, f19, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x17, x18
li x18, 5920335529148438719
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, time, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x14, x17
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1844628128 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1992529758 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x17, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x16, 0xd
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 8(x10)
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x19, x13, -978
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x19, x17, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x18, (x8)
fltq.d x16, f16, f17
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x13, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x16
fmaxm.d f20, f20, f16
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rdn
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rmm
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x17, (x12)
fsgnj.d f15, f14, f14
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x17
fltq.d x20, f15, f19
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 46
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 30
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 28
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fminm.d f16, f14, f20
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x17, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rtz
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x15, x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 981
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f20, 0.375
csrrs x17, fflags, x0
fence.tso
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 14(x12)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x18, f17, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x18, (x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence w, io
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x14, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x18, x15, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f16, f16, f17
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rne
csrrs x16, fflags, x0
fltq.d x14, f13, f13
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
min x13, x14, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x18
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 4(x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x19, (x12)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x14, -1461787220508183860
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x17, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x18, x14
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x13, x20
fsgnjx.d f17, f16, f16
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 15(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f20, f14, f15
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x11)
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x14, x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x13, x20, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x16, x18, 625
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x14, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x16, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x14, (x12)
feq.d x18, f13, f13
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
max x19, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, 53
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 59
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1478141808 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
and x15, x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x17, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 49
fminm.s f20, f15, f18
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x13
fence.tso
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919036
li x15, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x19, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x19, f18, f15
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x13, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -25
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919050
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x14, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x20, x13, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x13, 18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x14, x14
li x12, 2415919066
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x14, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x14, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rtz
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.nop
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x14, -585
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x16, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x18, x14, x17
li x9, 2415919040
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x13, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2110808050588853074 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5404206568202543926 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x20, 7
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x15, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x20, -630
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x18, (x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x17
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x16
li x14, -9223372036854775802
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mcause, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, -1198
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x14, fflags, x0
li x12, 2415919032
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x14, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x18, x20, -145
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 26
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 0(x11)
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f15, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x13, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x15, x18
li x19, 2920907986615644529
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x17, time, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x10)
fleq.d x18, f19, f15
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4222930088937331475 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 913860462238953405 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x19, x13, x16
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x20, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x18, x14, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 3
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 6
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 6
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 8(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rdn
csrrs x13, fflags, x0
fminm.d f18, f17, f13
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x16, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 31
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x17, (x11)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 9(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x17, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x18, (x11)
fli.d f17, nan
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rne
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, 802
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 2(x10)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x19, (x8)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 8(x8)
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x15, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x14, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x13, -828
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1453
fli.d f14, 0.875
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x19, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x16, 492
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x20, x14, x17
fmaxm.s f13, f16, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0xb
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919065
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x19, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x16
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence iorw, ir
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x18
li x9, 2415919067
li x17, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x13, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 62
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 2(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x16, x17
c.li x20, -11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x13, 512
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x15, x14
fence.tso
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x20, -1427
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x13, (x11)
fltq.s x20, f13, f16
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1189529267 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2199298430 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 8(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x15
fltq.d x20, f19, f15
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 11(x12)
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x18, x15
c.li x18, 18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x13, (x8)
li x12, 2415919054
li x13, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x20, 28
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x17, x13, x16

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