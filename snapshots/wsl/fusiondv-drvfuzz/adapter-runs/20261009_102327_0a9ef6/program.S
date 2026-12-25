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
li x13, 0x51ced1d3cf62a65a
li x14, 0x329552c889b81b6
li x15, 0xde7bc13067cb7cfb
li x16, 0xc850d72f859d16be
li x17, 0x1239917b2ff45c5
li x18, 0x7074a36bdb70db92
li x19, 0x3875677d27640994
li x20, 0xdfba26f785e96338
li x8, 0xc99c7f13736f523d
fmv.d.x f13, x8
li x8, 0xb8fdc2120193c092
fmv.d.x f14, x8
li x8, 0x6164b0d2fa68a42e
fmv.d.x f15, x8
li x8, 0x5725001b1d99ba83
fmv.d.x f16, x8
li x8, 0xf53dca8a6c5e2a38
fmv.d.x f17, x8
li x8, 0x321e843d2b0c330c
fmv.d.x f18, x8
li x8, 0x1807b73ed1d529d2
fmv.d.x f19, x8
li x8, 0x16ec03afc75a0bc7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf651f35a734cbc0d
sd x10, 0(x9)
li x10, 0x66de837a45c1e722
sd x10, 8(x9)
li x10, 0x4f6bc1f742f3f33f
sd x10, 16(x9)
li x10, 0x57d0798ea9add4b5
sd x10, 24(x9)
li x10, 0x2c7a04324116d260
sd x10, 32(x9)
li x10, 0x146d45e50f9edd0d
sd x10, 40(x9)
li x10, 0x7ce3c7ea5ab4dc9c
sd x10, 48(x9)
li x10, 0x193d6dd57a47772a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x8)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
csrrwi x17, mtval, 23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x20, fflags, x0
sra x16, x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x19, x15
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x18
clz x14, x17
fleq.s x15, f14, f19
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x18, x15, x15
li x11, 2415919067
sd x16, 3(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1642
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x14, x20, x15
fmv.w.x f20, x19
csrrs x20, fflags, x0
li x10, 2415919056
sw x13, 5(x10)
sraiw x18, x16, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f18, f13, f18
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
max x19, x17, x14
mulhu x18, x17, x20
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 1(x12)
fmin.d f18, f13, f16
csrrs x17, fflags, x0
fli.d f18, 1.75
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x20, x16, x13
fmin.s f18, f15, f16
csrrs x19, fflags, x0
fltq.d x13, f13, f17
csrrs x13, fflags, x0
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
li x12, 2415919064
amomaxu.w.rl x15, x13, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x17, x18, x19
fltq.s x19, f16, f18
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x19, x13
binv x14, x14, x18
fsgnj.d f16, f16, f17
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919068
c.swsp x14, 12(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
sh1add x13, x13, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x16, x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x19
fleq.d x14, f14, f19
csrrs x15, fflags, x0
fnmadd.s f15, f19, f16, f19, rup
csrrs x13, fflags, x0
fdiv.d f15, f18, f15, rtz
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 6
clzw x19, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x19, -710
fsgnj.s f19, f15, f17
csrrs x17, fflags, x0
sub x16, x14, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
and x13, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x18, x14, -1351
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x14, (x10)
fclass.d x13, f16
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x20, 28
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x20
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x9)
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x15, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add.uw x13, x20, x16
li x11, 2415919034
amoadd.w x18, x13, (x11)
divuw x19, x16, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x14, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x17, x16, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2446838562021636044 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f18, f18, f13, f19, rmm
csrrs x18, fflags, x0
c.lui x20, 0x1e
sext.b x19, x17
li x2, 2415919061
c.swsp x15, 16(sp)
srli x18, x15, 40
c.ebreak
c.ebreak
froundnx.d f16, f17, rtz
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x14
fdiv.d f14, f18, f15, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x20, 0xfffe0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f14, f20, rdn
csrrs x20, fflags, x0
fmadd.d f20, f17, f15, f19, rmm
csrrs x19, fflags, x0
fnmadd.s f16, f18, f17, f15, rmm
csrrs x17, fflags, x0
fcvtmod.w.d x20, f19, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x16
fcvt.wu.d x18, f19, rdn
csrrs x18, fflags, x0
c.xor x15, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 13(x8)
fcvtmod.w.d x15, f20, rtz
csrrs x20, fflags, x0
srliw x19, x13, 16
slli x19, x16, 37
sh1add.uw x16, x13, x18
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x19
fsgnjn.s f13, f14, f14
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x20, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x15, 484
fli.d f17, 0x1.0p-8
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x18, -1973
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 21
fcvt.d.s f18, f16
csrrs x19, fflags, x0
mulhu x16, x16, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rtz
csrrs x20, fflags, x0
fence.i
li x10, 2415919056
lb x16, 12(x10)
fmin.d f16, f17, f15
csrrs x16, fflags, x0
sraw x14, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x18, f17, f18
csrrs x19, fflags, x0
sll x17, x14, x18
xor x20, x15, x14
clz x18, x18
divw x16, x18, x16
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x13, (x8)
fsgnj.s f13, f17, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f16, f19
csrrs x20, fflags, x0
c.addiw x18, -13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x19, x17, (x8)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1076
li x10, 2415919061
c.sw x13, 16(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
ctzw x17, x18
li x2, 2415919072
c.sdsp x13, 16(sp)
xori x19, x14, 825
ctzw x16, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
bclr x18, x14, x16
li x9, 2415919060
amomax.d.aq x15, x19, (x9)
c.ebreak
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 8(x11)
csrrs x14, fflags, x0
clz x15, x17
fsgnjx.s f14, f16, f17
csrrs x14, fflags, x0
fcvt.s.d f14, f19, rmm
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
mulhsu x17, x17, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
c.add x15, x15
feq.s x16, f13, f18
csrrs x15, fflags, x0
sh1add.uw x20, x15, x14
sll x13, x15, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x8, 2415919036
c.ld x13, 0(x8)
sltiu x14, x16, -744
sllw x13, x16, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 40
fnmadd.d f16, f16, f16, f17, rup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x15, x17
fence.i
li x9, 2415919044
flw f16, 6(x9)
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rne
csrrs x13, fflags, x0
c.addw x15, x15
fleq.d x20, f19, f19
csrrs x19, fflags, x0
fcvt.w.s x13, f20, dyn
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x8)
li x8, 2415919071
amomin.d.aqrl x18, x17, (x8)
slt x18, x19, x13
bext x13, x17, x17
c.srai x15, 7
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
fltq.d x15, f16, f17
csrrs x17, fflags, x0
fcvt.d.w f13, x19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
slliw x15, x16, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x14
sltiu x15, x19, 781
c.addi x14, 8
slli.uw x15, x19, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f19, f16, f19, rtz
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 0(x8)
fsub.s f15, f19, f19, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x17, f19
csrrs x19, fflags, x0
remw x17, x14, x15
fence.i
bexti x18, x18, 54
fmadd.s f14, f18, f13, f14, dyn
csrrs x13, fflags, x0
li x8, 2415919065
lh x18, 5(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x14, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x18, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x14, x20, x20
addi x20, x16, 1728
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
fence.i
li x10, 2415919051
amoswap.w.aqrl x16, x17, (x10)
fminm.s f16, f14, f14
csrrs x14, fflags, x0
li x9, 2415919067
amominu.w.aq x16, x15, (x9)
fmv.x.w x13, f16
csrrs x20, fflags, x0
c.xor x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x18, fflags, x0
fminm.s f18, f19, f15
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 48
fcvt.d.s f17, f18
csrrs x18, fflags, x0
fence.i
fadd.s f13, f19, f14, dyn
csrrs x20, fflags, x0
c.subw x15, x15
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f20, f16, f16
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x19, (x11)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x9)
div x13, x19, x16
li x11, 2415919055
lh x13, 5(x11)
c.addw x15, x13
binv x13, x17, x16
fence.i
fsqrt.s f17, f18, rup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rmm
csrrs x19, fflags, x0
c.and x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x14, x15, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x19, 1408
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919057
flw f19, 0(x12)
csrrs x14, fflags, x0
li x10, 2415919032
amominu.w.aqrl x19, x20, (x10)
c.slli x18, 4
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x15, x14
xor x18, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x15, fflags, x0
fmsub.d f13, f13, f13, f16, rdn
csrrs x13, fflags, x0
cpop x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x16, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 60
c.ebreak
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x8)
fence.tso
div x20, x18, x17
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x14
li x8, 2415919062
amoxor.w.aqrl x15, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x14
fence.tso
sh1add.uw x17, x16, x19
li x11, 2415919046
fsw f20, 12(x11)
csrrs x17, fflags, x0
fmv.d.x f14, x19
csrrs x20, fflags, x0
fminm.s f19, f15, f18
csrrs x18, fflags, x0
srl x19, x16, x15
sh3add.uw x16, x17, x15
srliw x20, x18, 9
fltq.d x19, f13, f18
csrrs x15, fflags, x0
fli.d f18, 0x1.0p-15
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x18
fmax.s f16, f18, f15
csrrs x17, fflags, x0
li x11, 2415919057
amomax.d.aqrl x19, x17, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x16, fflags, x0
fcvt.s.wu f18, x16, dyn
csrrs x18, fflags, x0
sraw x15, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
bseti x14, x20, 8
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rne
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x18, (x9)
li x9, 2415919064
lb x14, 1(x9)
bclr x17, x14, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f13, f13, f20, f17, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 19
csrrci x20, dscratch0, 7
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
slt x17, x17, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x16, (x9)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 13(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x16, x14, x14
c.addi x20, 20
li x8, 2415919070
amomaxu.w.aq x15, x13, (x8)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x16
fleq.s x13, f17, f18
csrrs x14, fflags, x0
rem x20, x15, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
mulw x17, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919049
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x15, (x8)
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 53
fence.i
fcvt.d.s f13, f17
csrrs x16, fflags, x0
fcvt.s.w f18, x15, dyn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 1516
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -11
fminm.s f16, f13, f19
csrrs x17, fflags, x0
fcvt.d.wu f17, x19
csrrs x17, fflags, x0
srl x20, x17, x20
fadd.d f15, f13, f14, rne
csrrs x15, fflags, x0
slt x20, x15, x15
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x12)
divw x16, x14, x20
feq.d x14, f19, f17
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
li x12, 2415919043
lbu x17, 15(x12)
li x9, 2415919056
amomaxu.w x18, x15, (x9)
fmv.w.x f16, x19
csrrs x13, fflags, x0
cpop x17, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
froundnx.d f15, f19, dyn
csrrs x13, fflags, x0
fsgnjn.d f13, f18, f18
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x15, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 3
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
fsub.d f18, f19, f19, rup
csrrs x16, fflags, x0
fence.tso
fli.s f16, 1.0
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -1789
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, rne
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 11(x8)
fmsub.d f15, f19, f20, f18, rdn
csrrs x13, fflags, x0
li x10, 2415919043
amomaxu.d.aq x19, x13, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x17
srli x15, x14, 46
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
sltiu x13, x16, 208
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x20
mulh x17, x18, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x19, (x9)
li x12, 2415919032
amoadd.w.aqrl x19, x19, (x12)
fltq.d x18, f18, f18
csrrs x19, fflags, x0
fcvt.d.l f15, x13, rne
csrrs x16, fflags, x0
fence.i
fcvt.s.wu f18, x18, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, 22
li x11, 2415919055
c.sw x14, 12(x11)
slt x15, x16, x17
c.srli x13, 38
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x20, (x8)
fleq.d x19, f13, f14
csrrs x19, fflags, x0
c.slli x18, 32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f14, f18, f14, rdn
csrrs x18, fflags, x0
li x10, 2415919072
amomin.d x14, x14, (x10)
cpop x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f18, f18, rtz
csrrs x18, fflags, x0
li x10, 2415919056
c.lw x14, 16(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x18, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 19
fmaxm.d f17, f16, f19
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 9(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x19, f13, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x16, x18
sh3add x18, x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 60
li x12, 2415919066
flw f18, 15(x12)
csrrs x20, fflags, x0
fmadd.d f20, f17, f14, f20, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x16, -12
fli.s f20, 0x1.0p-15
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x13, x20
c.addi x20, 19
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x13, f17, rmm
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x13, 2046
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
fcvt.d.w f16, x20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x18
li x10, 2415919068
amomaxu.d x17, x15, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, dyn
csrrs x18, fflags, x0
or x17, x16, x17
c.or x14, x14
li x12, 2415919058
amoadd.w x19, x15, (x12)
fleq.s x18, f15, f14
csrrs x17, fflags, x0
li x10, 2415919043
amominu.w.aqrl x13, x18, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x16, x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x14, x20
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x18, (x8)
li x2, 2415919041
c.swsp x15, 16(sp)
c.ebreak
fsqrt.s f20, f14, dyn
csrrs x20, fflags, x0
c.addw x13, x13
fence.tso
fmv.x.d x14, f18
csrrs x14, fflags, x0
fence io, irw
li x10, 2415919061
c.sd x15, 0(x10)
bclr x16, x18, x14
fnmsub.s f14, f19, f19, f17, rne
csrrs x15, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919066
amoadd.d x16, x17, (x10)
rem x14, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2306456909 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 626149869 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhsu x17, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x15, fflags, x0
fmul.s f13, f17, f13, dyn
csrrs x14, fflags, x0
fli.s f14, 0x1.0p-16
csrrs x15, fflags, x0
fcvt.w.d x18, f16, dyn
csrrs x20, fflags, x0
div x17, x18, x18
c.li x17, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f16, f20, f15
csrrs x15, fflags, x0
li x2, 2415919060
c.sdsp x20, 8(sp)
fence.i
sh2add.uw x20, x18, x13
fnmsub.s f20, f18, f15, f15, dyn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x20, x13, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.mv x16, x16
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 6(x9)
sh3add x14, x13, x13
fmadd.s f19, f13, f19, f16, rtz
csrrs x18, fflags, x0
fcvt.d.w f20, x14
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x16
fmul.d f20, f14, f17, rtz
csrrs x14, fflags, x0
li x9, 2415919063
c.lw x14, 16(x9)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
xor x14, x19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x18, (x11)
fcvt.s.wu f18, x20, rtz
csrrs x20, fflags, x0
bset x18, x19, x16
sh2add x13, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
fsub.s f16, f17, f17, rdn
csrrs x16, fflags, x0
li x12, 2415919065
amomaxu.d.rl x15, x14, (x12)
li x8, 2415919053
amoxor.d.aqrl x17, x14, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x14, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
bset x16, x18, x16
fli.s f14, 0.625
csrrs x18, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 6(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x13, x16
srlw x19, x17, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
c.subw x15, x14
fcvt.l.s x16, f20, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x15, x16, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x10)
fcvt.wu.s x13, f20, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x13, f18, f16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rtz
csrrs x17, fflags, x0
add x15, x14, x18
srai x16, x18, 30
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x13, x19
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 7(x11)
fence.i
orc.b x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x15
li x12, 2415919067
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x15, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x18, x19
bclri x14, x20, 17
c.and x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x14
li x9, 2415919069
c.ld x15, 16(x9)
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x15
bclr x13, x14, x15
li x9, 2415919068
amomaxu.d x19, x14, (x9)
c.addi x17, -6
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x13
fcvt.s.w f20, x17, rmm
csrrs x14, fflags, x0
bexti x14, x14, 63
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x14, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, dyn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x17, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x19, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x16, x20
li x10, 2415919051
fsw f16, 10(x10)
csrrs x20, fflags, x0
li x8, 2415919052
c.sw x15, 12(x8)
li x2, 2415919072
c.ldsp x19, 16(sp)
fmaxm.d f17, f18, f19
csrrs x13, fflags, x0
fadd.s f16, f14, f19, rmm
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
fmaxm.s f14, f20, f16
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x10, 2415919060
amoand.d.aqrl x14, x19, (x10)
c.addw x13, x14
froundnx.d f15, f13, rdn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x14, (x9)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 10(x11)
csrrs x15, fflags, x0
fmsub.d f13, f16, f19, f19, rmm
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x19
slli.uw x13, x16, 26
li x9, 2415919059
flw f14, 10(x9)
csrrs x17, fflags, x0
fnmadd.s f19, f18, f18, f13, rup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x19, (x9)
li x18, -9223372036854775788
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, mcause, x18
feq.d x15, f13, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x15, x19, 30
c.and x15, x15
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 14(x10)
sh2add x14, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 13(x9)
csrrs x16, fflags, x0
fsqrt.s f19, f20, dyn
csrrs x14, fflags, x0
fsgnj.s f19, f15, f20
csrrs x18, fflags, x0
ctzw x15, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fli.s f15, 0.875
csrrs x15, fflags, x0
fmax.d f14, f19, f13
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x18, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x20
add.uw x20, x16, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x19, (x11)
c.slli x16, 23
fcvt.w.d x17, f13, rtz
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x18
c.li x14, -11
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x18
fsub.s f15, f15, f17, rtz
csrrs x17, fflags, x0
flt.d x16, f14, f17
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x17, 226
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
ori x14, x14, 2022
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 8
fcvt.s.d f19, f18, dyn
csrrs x13, fflags, x0
max x16, x16, x13
ori x18, x18, -812
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -639
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -322551176881566584 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x19, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x18, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x12)
min x20, x15, x20
li x12, 2415919056
lwu x19, 3(x12)
flt.d x19, f16, f18
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x18, 117161284244745205
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval2, x18
addw x18, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x14, (x11)
binv x20, x16, x20
fsgnjx.d f18, f14, f17
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x19, x16
fnmadd.s f19, f20, f16, f16, rdn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 33
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 16(x9)
csrrs x14, fflags, x0
binvi x20, x20, 8
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rmm
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x19, x19, 1349
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x12)
srai x15, x17, 7
feq.d x16, f13, f16
csrrs x17, fflags, x0
fence.i
fmaxm.d f18, f20, f14
csrrs x18, fflags, x0
fmaxm.d f14, f17, f20
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x19, f13, f17
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 54
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1840825007108971469 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7480026603998333939 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x14, f17, f17
csrrs x20, fflags, x0
slt x14, x19, x17
li x10, 2415919039
amomaxu.d.rl x14, x20, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x14, x18, x13
fmv.d.x f20, x18
csrrs x17, fflags, x0
fcvt.s.l f13, x17, rup
csrrs x14, fflags, x0
fle.d x20, f18, f14
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x18
li x12, 2415919061
amoxor.w.aq x20, x17, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x15, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x17, x13
sh1add x20, x17, x17
li x11, 2415919043
amoand.w.rl x16, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x19, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 11(x8)
csrrs x20, fflags, x0
li x9, 2415919041
sd x14, 5(x9)
remu x19, x19, x20
fmaxm.s f16, f18, f14
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)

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