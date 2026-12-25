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
li x13, 0x30a412d18facdeff
li x14, 0x31b4186d28f2746b
li x15, 0xe2d5c79289f0ab30
li x16, 0xa4b1d9ff06d13fb8
li x17, 0xbf6b6736b3e470f9
li x18, 0x625adbd82ed834b0
li x19, 0x59403b3f08ed2fac
li x20, 0x7dbb55a941978f90
li x8, 0x2982239806430c1e
fmv.d.x f13, x8
li x8, 0xbcb82fc1e31bafdd
fmv.d.x f14, x8
li x8, 0x57cfe77cd900d10c
fmv.d.x f15, x8
li x8, 0x7498f8f0bfce702f
fmv.d.x f16, x8
li x8, 0x979c1fba8e95d2ed
fmv.d.x f17, x8
li x8, 0xb32ff973e073ba96
fmv.d.x f18, x8
li x8, 0x29b18ecbabd938a6
fmv.d.x f19, x8
li x8, 0x26d4a77d0e395c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x352a9fcac471078f
sd x10, 0(x9)
li x10, 0xec64e5ab4aeab3d0
sd x10, 8(x9)
li x10, 0x6be5c55d9106b95e
sd x10, 16(x9)
li x10, 0x748173ddf7c6906c
sd x10, 24(x9)
li x10, 0xfe3cfedd701212f3
sd x10, 32(x9)
li x10, 0xc2fad903ed7acb44
sd x10, 40(x9)
li x10, 0xc8592c3397ca2b32
sd x10, 48(x9)
li x10, 0xfeb411b34c65c697
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 10(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -6
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x11)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 1(x12)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x13, x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x16, -52
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x16, (x11)
fminm.d f16, f19, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x18, x13, 18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 45
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 10(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f15, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1450
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 15(x11)
fmadd.s f20, f16, f14, f14, rup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 10(x11)
csrrs x14, fflags, x0
fleq.s x15, f13, f15
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 16(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x18, x20
fleq.d x17, f15, f16
csrrs x18, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1312
fmaxm.d f15, f13, f15
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 548864
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x8, 2415919060
li x18, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x13, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x15, x19, x15
c.ebreak
li x19, 0 # SDModel boundary_value: integer boundary operand
max x13, x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -212
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5138565695835306007 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4557503175085618972 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x19, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x19, x15
fmaxm.s f19, f16, f13
csrrs x20, fflags, x0
fmin.d f15, f14, f14
csrrs x17, fflags, x0
fence ir, i
li x15, 0 # SDModel boundary_value: integer boundary operand
min x14, x15, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x11)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 15(x11)
csrrs x20, fflags, x0
fence.tso
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x20
fnmsub.d f19, f20, f20, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x13, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x20, x14, x18
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rne
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fnmsub.s f15, f16, f14, f14, rtz
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f19, f19, f19, rup
csrrs x19, fflags, x0
fltq.s x19, f20, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x13, x16, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x17, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x14, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x14, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 56
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x19, -1390
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x14, x16, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919071
li x13, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
fleq.d x13, f13, f13
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x13, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x14, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x20, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x19, x17, 1386
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 7
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x18, x16, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -6
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, -30
lui x15, 827392
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919038
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2091257785 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1256585475 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x20, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1552
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 36
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x15, (x11)
li x10, 2415919050
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence i, irw
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x18, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x15
c.lui x17, 0xffffa
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x14, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x18, x16, 362
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -24
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrci x19, dscratch0, 8
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x18, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
fminm.d f19, f18, f20
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x14, x18, -1435
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x19, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f17, f19, f18
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
fmadd.d f17, f16, f16, f19, rdn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x14, 781
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 9(x11)
fmsub.d f14, f18, f18, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x20, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x18
fltq.d x16, f18, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 22
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x9)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 1
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 45
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x19, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x15, 1834
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
fmsub.d f15, f17, f17, f15, rmm
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f20, f19, f19, f20, rmm
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1479
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 42
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x16, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x11)
li x9, 2415919058
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x20, (x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 11
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 3(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x14, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x15, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x15, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 35
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 4(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x16, -472
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x15, x19
fli.s f13, 256.0
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -4
c.li x15, -29
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 14(x10)
fleq.d x14, f20, f17
csrrs x19, fflags, x0
fminm.d f20, f13, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x20, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 9
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919042
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x15, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x15, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x16, (x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x15, fflags, x0
csrrci x15, frm, 8
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x13, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x19, x19
li x10, 2415919058
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x16, (x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5289880860120662096 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1041447369859706013 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x14, 61
fnmsub.s f13, f18, f18, f16, rne
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
fence r, w
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x13, x16, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x20, x16
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x16, x16, x18
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 6(x10)
csrrs x16, fflags, x0
fli.s f15, 2.0
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 9
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 10
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x17, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 41
fmaxm.d f17, f14, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f20, f19, f18
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 16(x8)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x16, 720896
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x19, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 47
fminm.s f15, f18, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 1(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x19, x13
fence.i
fminm.d f19, f20, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fmaxm.d f13, f18, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x18, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 34
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x17, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f15, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
c.li x19, -31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 12(x11)
li x9, 2415919069
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x19, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x17, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x17, -73
li x10, 2415919047
li x19, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x15, (x10)
fnmsub.s f15, f18, f18, f14, dyn
csrrs x17, fflags, x0
c.lui x13, 0x6
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x19, x16, (x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x14, x20, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x14, x13
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 9(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 30
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x19, 49
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence i, or
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 38
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 2(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919060
li x16, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x13
fminm.d f17, f15, f17
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x14, (x10)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x8)
fminm.d f18, f17, f14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x12)
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x19
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x17, x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x13, (x12)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 13(x11)
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x9, 2415919037
li x14, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x16, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x15, x15
fli.d f16, 0.4375
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, 24
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 22
fence.tso
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rne
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x20, (x12)
fence.i
lui x16, 294912
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x20, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 29
li x8, 2415919043
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x18, (x8)
c.ebreak
fdiv.s f14, f14, f14, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x14
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x20
fnmadd.s f15, f16, f16, f16, rtz
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 15
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f13, f18, f18, rne
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x14, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x19, (x11)
fmaxm.d f18, f14, f20
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x18, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x13, x15, x18
fminm.s f13, f14, f19
csrrs x14, fflags, x0
fminm.s f13, f15, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 30
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x18, (x8)
lui x20, 589824
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x19, (x11)
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x19, x16, -767
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x14
fminm.s f14, f19, f16
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x19, -689
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1478
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x18
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x16, x13
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 29
fli.d f17, 2.0
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 16(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence o, o
fnmsub.s f19, f15, f19, f19, rup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x17, 517
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x14, 1767
fence.i
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 3(x9)
fmax.d f20, f20, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x10, 2415919056
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x13, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x16, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x13, x13, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x20, x20, (x10)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x14, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rmm
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x19
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 4(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence ir, w
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x13
fltq.s x13, f19, f15
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x15, (x9)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 13(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x15
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
minu x14, x14, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x14
fminm.d f18, f17, f15
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x14, x18, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1508
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x20, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x16, f14, f20
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x20, 1595
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
fleq.s x20, f17, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f20, f20, f20, f15, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 11(x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 14(x9)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 13(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 829279901 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1260123321 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 11(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
or x13, x13, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x19, 27
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 51
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x17
c.lui x20, 0xffff6
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
fleq.s x17, f14, f14
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 10(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x16
fli.s f13, 1.5
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 9
fsgnj.s f13, f16, f16
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x14, 1947
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 30
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x18, x17
csrrsi x14, dpc, 13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x15, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x15, x15
c.ebreak
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x20, (x11)
li x16, 26
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 7(x8)
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x18
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x20, x17
fnmsub.d f20, f18, f18, f16, rmm
csrrs x16, fflags, x0
fli.s f17, 1.75
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x19, 8
csrrwi x14, mscratch, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x16, fflags, x0
fltq.s x16, f15, f14
csrrs x14, fflags, x0
fminm.d f14, f14, f19
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -3904343333854159495
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x13, fflags, x0
fltq.s x14, f18, f13
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rdn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 40
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x15, (x11)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x16, x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 54
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fltq.s x19, f17, f18
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 29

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