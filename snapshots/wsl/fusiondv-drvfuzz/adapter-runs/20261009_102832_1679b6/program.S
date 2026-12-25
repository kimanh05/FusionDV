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
li x13, 0x54c623ebe053862d
li x14, 0xfd95e81ccebaa012
li x15, 0x1121e976e02772b3
li x16, 0x157b9d324dfe18a7
li x17, 0xe0d95a946ae68c0
li x18, 0x8fba831f7b1c0d6d
li x19, 0x16ad0f61d59a01a7
li x20, 0xf23060d2a0eb1a5d
li x8, 0xec38f5e0d2176393
fmv.d.x f13, x8
li x8, 0x490f0019d75f45ac
fmv.d.x f14, x8
li x8, 0xdc86483e1480d8a2
fmv.d.x f15, x8
li x8, 0xa46de8f8d10229cc
fmv.d.x f16, x8
li x8, 0xa06f4db42134eec2
fmv.d.x f17, x8
li x8, 0xf4ca37ed96a72787
fmv.d.x f18, x8
li x8, 0x2995cb4b8d5d15c4
fmv.d.x f19, x8
li x8, 0x4be11d5b0a2b73b6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1cfa5db388f0f38f
sd x10, 0(x9)
li x10, 0xd63b8a0c4bfc0660
sd x10, 8(x9)
li x10, 0xbb30f81e7f2767d2
sd x10, 16(x9)
li x10, 0xd4dbccf8ec18aadb
sd x10, 24(x9)
li x10, 0x3edec8f41524b9d1
sd x10, 32(x9)
li x10, 0xda40d33010902265
sd x10, 40(x9)
li x10, 0x52815af5efe496fb
sd x10, 48(x9)
li x10, 0x94c4dfc08e2dd237
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 3(x11)
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x12, 2415919046
amoxor.d.aqrl x13, x14, (x12)
c.and x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f14, f17, f17, rtz
csrrs x13, fflags, x0
li x8, 2415919051
amomin.d.rl x20, x20, (x8)
fcvt.d.wu f20, x20
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x19
fsgnjn.s f20, f19, f15
csrrs x15, fflags, x0
li x10, 2415919046
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x20, (x10)
flt.s x16, f18, f17
csrrs x14, fflags, x0
li x2, 2415919041
c.lwsp x13, 0(sp)
sltiu x18, x13, -478
fdiv.d f13, f18, f17, rmm
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 16(x10)
fmaxm.d f13, f15, f13
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x13, (x9)
sll x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x19
froundnx.s f16, f13, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x17, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x13, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x14, x17
csrrsi x15, mtval2, 3
remw x16, x14, x15
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 13(x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x9, 2415919062
sw x16, 6(x9)
fsgnj.s f19, f13, f14
csrrs x16, fflags, x0
li x9, 2415919068
amominu.d.rl x20, x14, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x17
fsgnjn.s f20, f13, f13
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x13
fli.s f17, 0.875
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x19, x20, x17
li x9, 2415919065
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x20, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x16
fleq.s x18, f20, f18
csrrs x19, fflags, x0
addi x19, x16, -769
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x17, x15
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 7(x9)
fsqrt.s f15, f13, rup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f19, f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 61
c.lui x13, 0x14
fmsub.s f15, f16, f18, f16, rtz
csrrs x15, fflags, x0
fsgnjx.s f17, f15, f14
csrrs x13, fflags, x0
fmaxm.d f19, f14, f14
csrrs x13, fflags, x0
clz x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 0(x8)
fence.i
fence.i
or x19, x20, x19
c.subw x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 15
sh2add.uw x15, x19, x19
fmaxm.s f13, f16, f15
csrrs x16, fflags, x0
sh3add x18, x18, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f17, 2.0
csrrs x20, fflags, x0
fcvt.w.s x19, f19, dyn
csrrs x20, fflags, x0
sh2add.uw x14, x18, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919045
sb x14, 2(x11)
fcvtmod.w.d x17, f13, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7386975125797131014 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6961210377802377614 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x16, f18, f18
csrrs x14, fflags, x0
min x16, x16, x16
li x11, 2415919033
amomax.d.aq x20, x18, (x11)
c.li x18, 9
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x19, x18
mulh x17, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x15, x19, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x16, x19
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 14(x11)
fdiv.s f13, f13, f15, rdn
csrrs x19, fflags, x0
ctz x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rne
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x20
c.or x15, x14
mulw x19, x14, x14
c.addiw x15, 12
add x17, x19, x18
li x11, 2415919041
fsw f20, 0(x11)
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 62
fmul.s f18, f14, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add x20, x18, x17
sext.b x16, x20
li x9, 2415919066
lhu x14, 8(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
div x20, x20, x17
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x18, x19, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 27
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x13, x15, 45
li x10, 2415919039
amoor.w.rl x17, x19, (x10)
c.add x14, x20
fence.i
li x9, 2415919041
fld f15, 12(x9)
csrrs x18, fflags, x0
li x8, 2415919042
lwu x14, 3(x8)
fcvt.d.l f18, x13, rdn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x15, x18, (x11)
c.sub x14, x15
fsub.d f20, f20, f13, rne
csrrs x20, fflags, x0
bset x17, x20, x15
li x10, 2415919048
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
c.lui x15, 0xffff9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x20, x20, -1465
c.addw x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x15, x19, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 16
li x2, 2415919051
c.swsp x18, 4(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 46
li x10, 2415919039
amoswap.w.aq x17, x14, (x10)
li x8, 2415919049
sd x19, 2(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x16, (x12)
li x11, 2415919070
c.ld x14, 0(x11)
feq.s x14, f15, f15
csrrs x16, fflags, x0
or x19, x17, x17
li x2, 2415919052
c.lwsp x16, 12(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 17
li x12, 2415919054
sw x15, 1(x12)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x17, (x11)
fsgnjx.d f15, f18, f15
csrrs x14, fflags, x0
mul x13, x17, x15
fmsub.s f15, f19, f19, f19, dyn
csrrs x15, fflags, x0
li x9, 2415919064
lhu x18, 8(x9)
bseti x20, x20, 26
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x15, -361
minu x13, x16, x20
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slti x14, x16, -1613
lui x15, 667648
fcvt.d.l f14, x20, rup
csrrs x16, fflags, x0
fmadd.s f18, f16, f14, f13, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.l f17, x14, rmm
csrrs x18, fflags, x0
sext.b x18, x19
fmv.x.w x17, f13
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 12(x10)
xori x17, x20, -348
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f17, x20, rne
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x13, 44
li x11, 2415919045
lw x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x19, x17, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
remw x18, x13, x14
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 9(x9)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x8)
froundnx.s f13, f14, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x15, (x11)
srlw x16, x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x14, fflags, x0
fnmsub.s f13, f14, f16, f17, rup
csrrs x14, fflags, x0
fltq.d x19, f14, f14
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x17, -1830
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x17, x19
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 9(x9)
csrrs x15, fflags, x0
c.addiw x18, -30
fleq.d x16, f20, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
binvi x16, x16, 4
remu x18, x15, x13
fclass.s x14, f17
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 7(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x13, (x11)
binvi x15, x16, 54
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
bset x14, x15, x13
fnmadd.s f16, f19, f16, f15, rdn
csrrs x16, fflags, x0
li x10, 2415919034
amoxor.w.aq x19, x18, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 8(x8)
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 1(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rne
csrrs x14, fflags, x0
fsgnj.d f20, f18, f19
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x14, x16
mul x20, x13, x18
fdiv.d f20, f14, f15, rtz
csrrs x13, fflags, x0
li x9, 2415919056
amoxor.w x13, x20, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x14, fflags, x0
fmaxm.d f17, f18, f16
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x18
fence.i
li x10, 2415919037
amoxor.d.rl x20, x18, (x10)
li x10, 2415919040
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x18, (x10)
lui x13, 610304
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x17, -1349
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
cpop x15, x13
bclr x15, x20, x13
fcvt.wu.s x14, f13, dyn
csrrs x15, fflags, x0
c.andi x14, -15
fsqrt.s f19, f18, rtz
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x16, (x12)
fltq.d x13, f13, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f20, f14, rdn
csrrs x16, fflags, x0
orc.b x13, x14
fmv.x.d x15, f19
csrrs x20, fflags, x0
bexti x20, x19, 3
sh1add x17, x13, x18
fcvt.s.d f18, f15, dyn
csrrs x15, fflags, x0
li x10, 2415919068
sw x17, 1(x10)
fminm.d f17, f14, f18
csrrs x17, fflags, x0
fmax.s f18, f13, f18
csrrs x16, fflags, x0
max x16, x18, x14
li x12, 2415919033
amoor.w.aq x15, x17, (x12)
fminm.s f16, f13, f14
csrrs x20, fflags, x0
fence.tso
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x19, (x10)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 2(x9)
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x18, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 675
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
div x17, x18, x13
li x2, 2415919063
c.sdsp x20, 16(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 59
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x13, x20
srlw x16, x19, x15
fli.s f16, 1.25
csrrs x14, fflags, x0
fsgnj.s f19, f20, f19
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fle.s x18, f17, f16
csrrs x18, fflags, x0
add x17, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x17, f13
csrrs x14, fflags, x0
froundnx.d f16, f17, dyn
csrrs x19, fflags, x0
li x11, 2415919055
amoor.d.aqrl x19, x16, (x11)
sh2add.uw x15, x20, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
fminm.s f20, f20, f18
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 10(x10)
fence.tso
fli.d f20, 256.0
csrrs x17, fflags, x0
fence.i
fsgnjn.s f18, f15, f17
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919069
lhu x20, 1(x11)
fence.i
csrrwi x15, frm, 25
c.srai x14, 35
c.lui x16, 0x8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x20, x13, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 4
add x16, x15, x18
fltq.d x18, f15, f13
csrrs x20, fflags, x0
li x2, 2415919058
c.lwsp x16, 0(sp)
li x11, 2415919067
amoadd.d.aq x14, x17, (x11)
fmaxm.s f17, f15, f15
csrrs x13, fflags, x0
fnmsub.d f14, f18, f15, f19, dyn
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x16, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x14
flt.d x19, f15, f19
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x19, x14, (x8)
li x8, 2415919038
fsd f19, 5(x8)
csrrs x14, fflags, x0
clzw x16, x16
srlw x14, x14, x15
sext.b x20, x15
fcvt.d.lu f14, x20, rne
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x17, x17, x14
fcvt.s.d f20, f16, rtz
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x18, x18, (x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sext.b x18, x15
fltq.d x18, f15, f15
csrrs x17, fflags, x0
c.sub x14, x13
fnmsub.s f13, f16, f13, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x17, (x10)
fsgnj.s f14, f19, f15
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x19, f13, f20
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x14, x15, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x19, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
bseti x19, x16, 13
sh3add.uw x13, x18, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
c.srai x13, 3
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fnmsub.d f16, f19, f20, f18, dyn
csrrs x17, fflags, x0
c.slli x15, 39
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x14
li x8, 2415919053
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x13, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x15
slt x13, x16, x20
fence.i
li x8, 2415919066
sw x13, 11(x8)
fmaxm.s f19, f15, f15
csrrs x19, fflags, x0
fmv.x.w x16, f20
csrrs x20, fflags, x0
fmaxm.d f16, f14, f19
csrrs x15, fflags, x0
li x8, 2415919061
lbu x14, 11(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x20, x20
orc.b x20, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
add x18, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh1add.uw x15, x20, x15
sltu x14, x15, x18
add x16, x17, x14
fround.s f18, f17, dyn
csrrs x16, fflags, x0
fence.i
fnmadd.s f17, f16, f19, f19, rne
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 8(x11)
li x10, 2415919071
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x16, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x14, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 46
li x20, 4457770932793040657
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x16, 810
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 7
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x14, (x9)
slli x16, x14, 20
fcvt.d.w f14, x16
csrrs x20, fflags, x0
li x12, 2415919039
ld x13, 2(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x15
c.addi x14, -16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x20, (x11)
bseti x13, x13, 54
fmaxm.s f14, f13, f15
csrrs x17, fflags, x0
sh1add x14, x14, x16
fcvt.l.d x16, f16, rdn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rdn
csrrs x15, fflags, x0
andi x17, x19, -1881
min x18, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 50
sh1add x15, x13, x18
fcvt.lu.d x20, f19, rne
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x18, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x19, -1940
fcvt.s.wu f14, x16, rdn
csrrs x14, fflags, x0
divu x18, x13, x18
fence.i
li x11, 2415919072
lb x13, 7(x11)
srlw x14, x14, x15
li x9, 2415919052
lw x18, 7(x9)
c.mv x19, x13
fdiv.d f14, f13, f13, rtz
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x20, x15, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x13, fflags, x0
li x12, 2415919040
sh x15, 6(x12)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 3(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 23
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 35
li x10, 2415919061
amomin.d x17, x14, (x10)
fmadd.d f18, f13, f17, f20, dyn
csrrs x19, fflags, x0
remuw x15, x18, x19
xor x17, x14, x17
fsgnjx.d f16, f17, f17
csrrs x20, fflags, x0
feq.s x19, f20, f20
csrrs x19, fflags, x0
fclass.d x18, f20
csrrs x20, fflags, x0
sh1add.uw x16, x15, x16
c.ebreak
li x8, 2415919064
amomaxu.d.rl x16, x18, (x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x13
binvi x13, x18, 27
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x20, f17, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919048
fld f16, 15(x8)
csrrs x16, fflags, x0
fmadd.d f14, f14, f17, f19, rne
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x13, x14
fle.s x20, f16, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x17
li x11, 2415919041
c.lw x15, 4(x11)
c.mv x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x14
div x18, x15, x18
clzw x17, x14
fleq.s x17, f14, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x17, x20, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x14, x20, x14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.s f16, f14, f20, f17, rne
csrrs x16, fflags, x0
li x11, 2415919072
c.sw x14, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
bexti x14, x15, 31
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
fsgnj.d f15, f13, f14
csrrs x13, fflags, x0
li x8, 2415919061
sb x16, 6(x8)
srliw x17, x20, 8
c.srli x14, 13
fsgnjn.d f15, f18, f15
csrrs x13, fflags, x0
li x12, 2415919052
amomax.d x13, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f14, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x19, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
minu x19, x13, x16
clzw x19, x15
li x13, -1728821465167523584
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, dpc, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fnmsub.d f19, f13, f13, f20, dyn
csrrs x17, fflags, x0
c.sub x15, x13
csrrwi x16, dpc, 23
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
sub x18, x15, x17
li x10, 2415919070
c.sw x13, 8(x10)
slti x13, x18, 1852
fmadd.d f14, f14, f13, f17, rup
csrrs x13, fflags, x0
sll x20, x19, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x20, x16
mulh x15, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x13, f18, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919070
sh x15, 9(x8)
fsgnj.d f17, f14, f17
csrrs x18, fflags, x0
fmax.s f14, f17, f17
csrrs x14, fflags, x0
fle.d x18, f19, f19
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 16(x8)
csrrs x19, fflags, x0
sub x17, x15, x20
mulhsu x17, x16, x15
fcvt.s.lu f15, x16, rtz
csrrs x20, fflags, x0
li x2, 2415919038
c.swsp x20, 8(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
mulhu x19, x20, x20
fle.d x17, f16, f16
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x8, 2415919045
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x16, (x8)
fli.d f15, 1.25
csrrs x16, fflags, x0
li x10, 2415919063
lb x20, 13(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x20, fflags, x0
slti x13, x18, 1662
cpopw x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x14, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
and x19, x15, x19
binvi x19, x16, 20
li x2, 2415919052
c.sdsp x18, 0(sp)
li x8, 2415919065
amoand.w.aqrl x19, x17, (x8)
li x8, 2415919060
amomin.d x17, x14, (x8)
fminm.s f15, f16, f15
csrrs x19, fflags, x0
slti x17, x17, -1882
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fleq.d x19, f20, f14
csrrs x18, fflags, x0
fminm.s f14, f14, f14
csrrs x17, fflags, x0
flt.s x19, f16, f16
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x13, x20, x17
c.li x15, -13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 16(x8)
csrrs x20, fflags, x0
mul x13, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f18, f20, rup
csrrs x13, fflags, x0
fmsub.d f18, f13, f18, f15, rup
csrrs x19, fflags, x0
fround.d f13, f18, rdn
csrrs x17, fflags, x0
li x2, 2415919045
c.swsp x19, 0(sp)
li x12, 2415919034
sh x15, 2(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x14, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
cpop x20, x16
fence.i
fcvt.d.w f13, x17
csrrs x17, fflags, x0
li x8, 2415919037
amoadd.d.rl x17, x16, (x8)
slti x17, x20, -1323
fli.s f15, 0x1.0p-3
csrrs x19, fflags, x0
fcvt.l.d x15, f18, rdn
csrrs x19, fflags, x0
or x19, x16, x15
fmax.d f13, f19, f19
csrrs x13, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x19, -461
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli.uw x15, x13, 17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1713
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x16, fflags, x0
srai x15, x14, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919067
c.ld x13, 16(x10)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 10(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x19, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919068
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x15, (x9)
sh3add.uw x19, x16, x19
li x11, 2415919050
lbu x20, 14(x11)
addiw x16, x13, -519
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rdn
csrrs x19, fflags, x0
fle.d x19, f19, f14
csrrs x17, fflags, x0
li x15, 6728067168525032190
csrrc x15, time, x15
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919035
sw x18, 10(x10)
srai x19, x16, 5
fmaxm.d f13, f19, f15
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rdn
csrrs x15, fflags, x0
li x12, 2415919063
ld x15, 15(x12)
xor x19, x13, x13
li x10, 2415919054
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x20, (x10)
fcvt.s.w f16, x18, rmm
csrrs x16, fflags, x0
fence.i
andi x18, x16, 771
fle.s x17, f19, f14
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, rtz
csrrs x14, fflags, x0
c.xor x15, x13
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 3(x12)
csrrs x16, fflags, x0
c.sub x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x16, x14, x20
add x13, x13, x16
fcvt.s.l f18, x19, rup
csrrs x17, fflags, x0
li x2, 2415919034
c.lwsp x14, 12(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.l f20, x16, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x13
fsgnjn.d f18, f19, f16
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
max x16, x18, x13
sext.h x16, x15
li x8, 2415919057
fsw f17, 1(x8)
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x18, x18
fcvt.l.d x13, f14, rmm
csrrs x13, fflags, x0
sh2add x20, x17, x13
li x2, 2415919032
c.lwsp x14, 4(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x15, x19, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x20, x20, (x8)
lui x14, 901120
sub x16, x18, x19
li x10, 2415919043
amoand.w x18, x18, (x10)
mulhsu x15, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x17, (x12)
fltq.s x15, f20, f14
csrrs x17, fflags, x0
c.mv x15, x19
li x8, 2415919064
amomax.d x13, x15, (x8)
zext.h x16, x20
fsqrt.d f15, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919059
ld x13, 10(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x18, x15, x18
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 4(x10)
csrrs x16, fflags, x0
sraw x16, x18, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
addi x16, x16, 274
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
fmul.d f19, f17, f13, rdn
csrrs x16, fflags, x0
fnmadd.d f15, f15, f20, f16, dyn
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x14, 29
fmax.s f20, f15, f18
csrrs x19, fflags, x0
rem x16, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1271187016 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2804927459 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919066
lbu x20, 10(x10)
fmv.d.x f13, x19
csrrs x15, fflags, x0
fcvt.w.d x19, f17, rtz
csrrs x15, fflags, x0
li x11, 2415919049
amoswap.w.rl x15, x15, (x11)
li x9, 2415919036
amoor.w.rl x15, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f20, f13, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
bset x15, x18, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x13, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 25
fcvt.s.lu f13, x13, dyn
csrrs x15, fflags, x0
cpop x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x15, -1817
fcvt.d.wu f16, x14
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x18, x20, x16
fmaxm.s f17, f18, f13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f19, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3333948529 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2116200792 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f18, f19, f20, rdn
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x17, x13
fcvt.s.lu f20, x14, rne
csrrs x15, fflags, x0
li x10, 2415919043
lh x13, 2(x10)
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x20
fcvt.wu.d x19, f16, rne
csrrs x19, fflags, x0
li x8, 2415919033
amoor.w.rl x17, x20, (x8)
ori x17, x18, -1532
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f14, x20
csrrs x14, fflags, x0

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