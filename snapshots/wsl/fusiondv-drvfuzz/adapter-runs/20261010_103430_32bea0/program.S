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
li x13, 0x707c0c436d0f660d
li x14, 0x2cf9962e11327ef4
li x15, 0x7a074cac032771a7
li x16, 0x38d6cb15dec02422
li x17, 0xdad9253a82895af2
li x18, 0x761939ddde1e084c
li x19, 0xb83229f963cced0b
li x20, 0x1c1b67bbf30f5f2b
li x8, 0x9aea2e6a77bf3c71
fmv.d.x f13, x8
li x8, 0xe655a7c0b600c57f
fmv.d.x f14, x8
li x8, 0x82c16f8e9bb93418
fmv.d.x f15, x8
li x8, 0x29a3d244e2150531
fmv.d.x f16, x8
li x8, 0x7723828a689ba074
fmv.d.x f17, x8
li x8, 0xf806f05174b7cd48
fmv.d.x f18, x8
li x8, 0xe7e70551cf08d0c1
fmv.d.x f19, x8
li x8, 0x59b6038463f83f02
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ffea2811d16f629
sd x10, 0(x9)
li x10, 0x377c5784a583a2fe
sd x10, 8(x9)
li x10, 0xf94d513e72b3e502
sd x10, 16(x9)
li x10, 0x9b9293a3129eeefb
sd x10, 24(x9)
li x10, 0x5ae9a02b29ff498b
sd x10, 32(x9)
li x10, 0xb36d05970caf9639
sd x10, 40(x9)
li x10, 0x6d27949afeb3bdab
sd x10, 48(x9)
li x10, 0x5aa778b55d6644b4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x18, x17, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x15, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x19, x19, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x14, fflags, x0
li x8, 2415919062
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x13, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 25
fence ior, iw
li x10, 2415919039
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x18, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x16, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x19, x19, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x20, x19
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x18, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2036285034 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4037761923 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 978
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x17
csrrci x18, cycle, 10
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x17, x19, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x16
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 29
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x20, x15, (x11)
li x9, 2415919060
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x15, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 37
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
li x9, 2415919054
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x19, (x9)
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x14, (x8)
fli.s f20, 0.875
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x15
fli.d f13, min
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x16, f16, f20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x13, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x14
fence r, r
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x16, x15
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 2(x11)
csrrs x17, fflags, x0
fence.i
li x19, -4116665723189616643
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x17
li x11, 2415919056
li x20, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x16, (x11)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x18, 1005
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 15(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 10(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 340
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1608
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x17, x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x14, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 16(x8)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x19, x13, -1681
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x20, x16, x13
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x8)
csrrs x14, fflags, x0
li x16, -7321570328034954957
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch0, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x15, x20, 30
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 37
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919045
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x17, (x9)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x18, 60
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, rne
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x20, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x16
fmadd.d f13, f20, f20, f20, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -1247
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, dyn
csrrs x18, fflags, x0
fleq.d x20, f13, f15
csrrs x14, fflags, x0
fminm.d f17, f20, f15
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x20, x19
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 3(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6770411234900526822 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3140888402511208188 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x13, -1187
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x13, fflags, x0
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x14, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
fsgnj.d f19, f16, f16
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 63
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x19, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x15, (x12)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 15(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x16, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 21
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x13, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1494
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 2(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919045
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x13, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x19, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x18, x20
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x18
fltq.s x20, f13, f13
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x20, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f13, f14
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x18, (x8)
li x9, 2415919036
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x20, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fleq.s x17, f20, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, 30
c.lui x20, 0x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 5
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x20, (x10)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 6(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x10)
fleq.d x13, f20, f19
csrrs x14, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, -752
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x17, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x15, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x18, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x18, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -1300
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 15(x9)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 0(x10)
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 44
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x13, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x20, x16, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x17, -473
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
fmsub.d f18, f15, f15, f13, dyn
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x13, 50
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x17, (x12)
csrrsi x15, time, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x14, x20
fence.i
li x10, 2415919032
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x14, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rne
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x17, (x9)
csrrsi x15, mtval2, 24
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x14
li x12, 2415919060
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x14, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 7(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x15, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 5(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 49
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f15, f14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2431762477 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2857706073 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 13(x9)
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1362
c.li x19, 11
fli.s f14, 0x1.0p-7
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x15, 989
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x18, f18, f16
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x13, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x18, x17, 348
li x16, 0 # SDModel boundary_value: integer boundary operand
minu x13, x16, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 21
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x14, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x19, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x15, x18
li x10, 2415919063
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x15, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmin.d f18, f13, f13
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 51
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x14, 19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 5
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, rdn
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 6
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 10(x10)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x14, x18, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x14, (x12)
fdiv.s f18, f18, f18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919058
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x18, (x8)
fmaxm.d f15, f15, f20
csrrs x13, fflags, x0
fltq.d x17, f16, f18
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 10(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x15, -1154
li x15, 8388436280004626611
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919037
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x13, (x10)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 52
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 11(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -863804578521227658 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2113450971080099699 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, dyn
csrrs x17, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 2(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x18, 43
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 19
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x12, 2415919042
li x16, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x17, (x12)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 2(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x14, (x9)
lui x18, 339968
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x19, x18, (x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x15, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x13, x16, 13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x15, -381
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x15, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
c.lui x18, 0xffffb
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
min x15, x16, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x16, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x20, (x8)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 7(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x20, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rdn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x20, cycle, 27
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x13, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 9
c.lui x15, 0xfffec
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x19, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f17, f15, f15, f18, rdn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
fence.i
lui x19, 53248
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x8)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 28
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x15
fsgnjx.s f17, f19, f19
csrrs x16, fflags, x0
lui x13, 880640
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x19, x17, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f19, f18
csrrs x18, fflags, x0
csrrsi x15, fcsr, 0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 51
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 7(x12)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 40
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 12(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rne
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x15
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 5(x10)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 12(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x13, 29
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, 17
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rtz
csrrs x14, fflags, x0
li x10, 2415919059
li x20, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x16, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x12, 2415919049
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x13, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1956283435 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rtz
csrrs x13, fflags, x0
fli.s f13, 0.3125
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x16, 1893
c.lui x17, 0xfffe8
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x18, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x17, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x18, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 3
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x19
csrrsi x13, mcause, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x19, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x13, x18, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fminm.d f13, f19, f15
csrrs x17, fflags, x0
feq.s x18, f14, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 5(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x15, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence r, iw
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 30
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x16
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 13(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x19, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
fmadd.d f20, f13, f13, f16, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f13, f14, f14
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x19
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 16(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 5
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
fli.s f14, 1.0
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x17
fence ior, i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
fmaxm.d f20, f16, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x20
fli.d f15, 32768.0
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x20, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 0(x8)
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x16, 1083
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 10(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 0(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rtz
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x17, -3
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x18, 6230470704219159479
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, instret, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x14, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x15, x19, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x19, 90
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 12
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x13, x14
fence r, rw
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x19, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x14, x17, 33
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x17, x18, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
add x18, x13, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 13(x11)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 9(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f19, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f15, f17
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 1874
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x18
fnmsub.d f13, f20, f20, f15, rtz
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, rup
csrrs x14, fflags, x0
fence.i
fence iw, rw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -19
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x18, 28
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 3(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rmm
csrrs x17, fflags, x0
fminm.s f14, f14, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x15, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 29
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x13
fminm.s f15, f13, f15
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x15, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)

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