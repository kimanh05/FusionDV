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
li x13, 0xbd73e2cdac4e2aac
li x14, 0x4b9c98885f8454ff
li x15, 0x845b9e27ba5b25b9
li x16, 0x26ab3ce6804f2d5b
li x17, 0xd478d1acc0d71dfc
li x18, 0x5de5f9c002bfebed
li x19, 0xfe4ac238780eb660
li x20, 0x777c8bb948514bd7
li x8, 0x1218e171af9887e4
fmv.d.x f13, x8
li x8, 0x214a48c08b7ce6c6
fmv.d.x f14, x8
li x8, 0xc8950a1ee4c60a6
fmv.d.x f15, x8
li x8, 0xd2db3bd813b3830b
fmv.d.x f16, x8
li x8, 0x92017c2b4fdfd409
fmv.d.x f17, x8
li x8, 0x8c522cf76778f3e9
fmv.d.x f18, x8
li x8, 0x3613915ecd57391
fmv.d.x f19, x8
li x8, 0x33b9908b0154d114
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6661f6099f4890fd
sd x10, 0(x9)
li x10, 0x3895e8eb2ceb2584
sd x10, 8(x9)
li x10, 0x50da0f88a754c373
sd x10, 16(x9)
li x10, 0xdc14c89bfcb6e456
sd x10, 24(x9)
li x10, 0x65a8cade48d4b5ed
sd x10, 32(x9)
li x10, 0x1fdd2f259ac1e44e
sd x10, 40(x9)
li x10, 0xaa4034ade6a755de
sd x10, 48(x9)
li x10, 0x83290a48cb7cedc7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919071
amoand.d x20, x18, (x10)
froundnx.d f19, f17, rne
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
min x15, x20, x13
fmin.s f14, f19, f16
csrrs x16, fflags, x0
li x11, 2415919055
lb x17, 4(x11)
bexti x20, x14, 51
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 56
or x19, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x17, frm, 23
fli.d f20, 0.625
csrrs x17, fflags, x0
flt.s x20, f19, f20
csrrs x19, fflags, x0
li x8, 2415919064
amoand.w x16, x17, (x8)
li x2, 2415919062
c.sdsp x18, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x18
c.subw x15, x15
bclri x16, x13, 25
fclass.d x15, f20
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
flt.s x17, f15, f18
csrrs x18, fflags, x0
c.lui x13, 0x12
li x11, 2415919068
fsw f18, 12(x11)
csrrs x20, fflags, x0
fnmadd.d f20, f14, f13, f15, dyn
csrrs x13, fflags, x0
fround.s f14, f13, rtz
csrrs x15, fflags, x0
bclri x15, x14, 49
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f13, x18
csrrs x17, fflags, x0
li x10, 2415919036
fld f17, 11(x10)
csrrs x19, fflags, x0
li x12, 2415919059
amomax.w.aqrl x19, x13, (x12)
binv x14, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x14
fleq.d x18, f13, f15
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x17, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rdn
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x14, x20, x17
c.add x14, x14
fsgnjn.d f17, f16, f19
csrrs x17, fflags, x0
fence.i
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x15, (x11)
fmv.w.x f15, x20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f17, f17, f15, rdn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 18
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.l.s x18, f15, rtz
csrrs x19, fflags, x0
li x2, 2415919044
c.ldsp x14, 16(sp)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 14
clz x14, x15
fdiv.s f15, f13, f17, rup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x13, x19
fcvt.s.lu f16, x16, dyn
csrrs x14, fflags, x0
fmadd.s f17, f19, f13, f13, dyn
csrrs x13, fflags, x0
li x11, 2415919071
lbu x17, 0(x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 18
div x15, x15, x19
sh2add.uw x16, x16, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x16
fnmsub.s f17, f13, f15, f17, rne
csrrs x16, fflags, x0
fmaxm.d f20, f13, f20
csrrs x19, fflags, x0
fmax.s f14, f19, f18
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919068
sb x15, 2(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2746070356 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3569419340 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f15, f18, f20
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -959
fence.i
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 13(x8)
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x20
fcvt.w.d x13, f15, rtz
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x9, 2415919069
fsw f16, 1(x9)
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x18, (x12)
li x11, 2415919049
fsd f15, 4(x11)
csrrs x13, fflags, x0
c.li x14, -5
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2544236785926143297 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7162444498913788928 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919044
c.sw x14, 16(x12)
fli.s f18, 128.0
csrrs x16, fflags, x0
bseti x20, x15, 63
li x11, 2415919072
sh x19, 7(x11)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 1(x9)
csrrs x18, fflags, x0
fleq.d x17, f14, f13
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
slti x16, x18, -1506
fnmsub.s f17, f15, f20, f17, dyn
csrrs x17, fflags, x0
fmin.d f20, f17, f17
csrrs x19, fflags, x0
bset x13, x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 36
fcvt.d.l f14, x18, dyn
csrrs x18, fflags, x0
max x19, x18, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x13, x19, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 31
c.li x20, -17
li x16, -5562902801534121884
csrrs x13, instret, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919048
sw x20, 15(x10)
add.uw x19, x18, x19
fmin.d f13, f20, f19
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
add x16, x15, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
fltq.s x20, f19, f20
csrrs x17, fflags, x0
fnmadd.s f13, f20, f17, f17, rtz
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x13
li x11, 2415919056
sw x17, 11(x11)
c.srli x13, 47
li x2, 2415919054
c.swsp x13, 12(sp)
fnmsub.d f14, f16, f14, f13, dyn
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 13(x8)
csrrs x19, fflags, x0
remw x18, x14, x13
mulw x15, x17, x18
li x10, 2415919060
amomaxu.d.aqrl x19, x17, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x18
fcvt.s.d f19, f15, dyn
csrrs x18, fflags, x0
mul x20, x14, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x20
fmul.d f13, f17, f13, dyn
csrrs x17, fflags, x0
fround.d f13, f14, rtz
csrrs x16, fflags, x0
sh1add x14, x13, x18
li x12, 2415919039
c.ld x15, 8(x12)
fence or, rw
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x18
fcvt.s.w f20, x18, rtz
csrrs x15, fflags, x0
li x9, 2415919063
lwu x13, 7(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x14, 1122
binv x16, x17, x19
remuw x18, x19, x19
ori x13, x14, 579
mulhu x13, x15, x14
li x10, 2415919041
lhu x20, 16(x10)
fround.d f17, f14, dyn
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 12(x11)
fadd.d f14, f14, f19, dyn
csrrs x16, fflags, x0
slti x19, x18, -1240
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x20, 55
li x12, 2415919047
amoand.d.rl x19, x19, (x12)
li x11, 2415919065
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x19, (x11)
fli.s f17, 0x1.0p-16
csrrs x20, fflags, x0
fminm.s f13, f19, f17
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x12, 2415919052
sb x19, 4(x12)
clzw x15, x19
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x9)
cpopw x17, x17
fcvt.wu.s x20, f13, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x20, x13, x18
fcvt.l.d x14, f15, rtz
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x19, (x10)
li x8, 2415919047
amoor.d.aqrl x16, x17, (x8)
fcvt.s.wu f14, x16, rup
csrrs x19, fflags, x0
fcvt.lu.d x19, f20, rtz
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x13
li x2, 2415919039
c.swsp x16, 8(sp)
c.nop
li x12, 2415919039
lw x15, 16(x12)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 3(x8)
fle.d x18, f17, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
cpop x17, x16
fmul.s f13, f18, f20, rmm
csrrs x14, fflags, x0
c.andi x15, 15
c.li x18, -6
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add x20, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x14, x14, x18
c.addi x14, -7
fmv.w.x f15, x18
csrrs x17, fflags, x0
feq.s x20, f17, f17
csrrs x19, fflags, x0
li x12, 2415919045
amominu.d.rl x18, x13, (x12)
fmin.s f20, f14, f13
csrrs x15, fflags, x0
sltu x14, x18, x16
fmax.d f14, f15, f13
csrrs x19, fflags, x0
li x12, 2415919035
c.sd x15, 8(x12)
fmul.d f18, f14, f14, rtz
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x16, x18
min x13, x17, x19
fround.d f16, f16, dyn
csrrs x20, fflags, x0
ctz x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x20
fsgnj.s f19, f16, f16
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x15, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x13, f18, f15
csrrs x18, fflags, x0
li x12, 2415919066
lhu x17, 0(x12)
or x14, x19, x17
li x10, 2415919038
amoor.w x19, x14, (x10)
fmax.d f17, f14, f18
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x14, x20, x13
min x15, x15, x15
slt x17, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 15
c.nop
fmsub.s f15, f17, f16, f15, rdn
csrrs x17, fflags, x0
fleq.d x18, f16, f19
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x19, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x19, 169
fsub.d f15, f18, f18, rmm
csrrs x19, fflags, x0
fcvt.d.s f14, f13
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x12)
csrrs x19, fflags, x0
li x10, 2415919059
amoor.d.rl x13, x16, (x10)
fmaxm.d f14, f19, f16
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x20, x17
subw x17, x19, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x12, 2415919071
sh x13, 12(x12)
fence i, r
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x14, (x12)
flt.d x17, f18, f20
csrrs x20, fflags, x0
slli.uw x17, x15, 30
c.li x20, -10
c.lui x14, 0xffffa
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x17
li x12, 2415919038
amoadd.w x13, x19, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x8, 2415919039
amomin.w.rl x19, x14, (x8)
li x11, 2415919058
sd x17, 15(x11)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 1(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x19, x14, 4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x19, x13
sext.h x20, x15
maxu x17, x18, x20
c.or x15, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x20
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 14(x12)
li x2, 2415919053
c.swsp x13, 8(sp)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x13, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919047
amomin.w x17, x16, (x12)
fcvt.lu.d x16, f19, rtz
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x19, 7
sltu x18, x15, x19
c.and x15, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x14, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x15, x20, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x14, 31
fnmadd.s f15, f15, f13, f14, rtz
csrrs x14, fflags, x0
fnmsub.s f16, f20, f13, f13, dyn
csrrs x16, fflags, x0
fminm.d f19, f13, f16
csrrs x17, fflags, x0
fmaxm.s f20, f15, f16
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
remw x16, x14, x15
sh2add x16, x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, dyn
csrrs x20, fflags, x0
fcvt.s.w f20, x20, dyn
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x20, (x12)
fclass.d x15, f18
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x18
slliw x18, x13, 10
fround.s f19, f15, rne
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 5(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.xor x14, x14
fminm.d f14, f16, f16
csrrs x17, fflags, x0
li x9, 2415919032
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x20, (x9)
zext.h x19, x17
li x8, 2415919048
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x8)
fmax.d f14, f14, f19
csrrs x16, fflags, x0
slliw x17, x19, 15
fmax.d f18, f19, f18
csrrs x15, fflags, x0
addi x13, x18, -1003
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rdn
csrrs x16, fflags, x0
c.xor x15, x14
fround.d f15, f15, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x15, x17, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x18, x15, x18
c.addi16sp sp, 16
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x16
li x12, 2415919072
amoswap.w x14, x18, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x15, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f18, f13, f20, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2314333857 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1144797175 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x13, -1 # SDModel boundary_value: integer boundary operand
max x16, x13, x15
li x11, 2415919042
lw x17, 5(x11)
fcvt.s.wu f19, x20, rdn
csrrs x17, fflags, x0
clzw x14, x20
fcvt.d.wu f13, x17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x15
c.lui x19, 0x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x14, f17
csrrs x19, fflags, x0
fltq.d x20, f20, f17
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x14, x19
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x11)
li x10, 2415919032
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x19, (x10)
fli.s f16, nan
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x20
fmul.d f15, f19, f19, dyn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x19, x15
fence.i
fcvt.s.wu f18, x19, dyn
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
sll x18, x20, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 13(x11)
cpopw x18, x16
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x8)
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x16, x20
srlw x19, x16, x14
fli.d f13, 1.25
csrrs x15, fflags, x0
divw x16, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 15
c.lui x15, 0xd
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x20, x14
li x9, 2415919057
fsw f16, 14(x9)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x19, x20, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x17, x13
fcvt.s.w f14, x15, rdn
csrrs x17, fflags, x0
fence.tso
fcvt.s.wu f13, x18, rdn
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
xori x18, x14, -1593
fnmadd.s f16, f16, f18, f18, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x18, x17, x20
bexti x19, x20, 41
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, -6
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 8
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x18, x17, 57
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919054
amoswap.d.rl x14, x14, (x8)
li x9, 2415919045
lwu x15, 16(x9)
sraiw x16, x15, 16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x14, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
bext x13, x17, x13
fence.i
fcvt.s.d f14, f16, dyn
csrrs x13, fflags, x0
fminm.d f14, f17, f15
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x14, f19, rtz
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 9(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
orc.b x16, x15
fmul.s f20, f18, f17, dyn
csrrs x18, fflags, x0
fmaxm.d f20, f15, f15
csrrs x14, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x15
fdiv.d f14, f15, f18, rne
csrrs x13, fflags, x0
binvi x19, x20, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x14, (x9)
cpopw x19, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rup
csrrs x18, fflags, x0
fcvt.d.l f14, x17, dyn
csrrs x17, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x19, -263
fli.s f15, nan
csrrs x20, fflags, x0
lui x20, 356352
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f19, f19, f18
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919044
amomin.w.rl x13, x17, (x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x20
c.addi16sp sp, 16
fcvt.w.s x16, f15, rmm
csrrs x20, fflags, x0
fsub.s f15, f19, f20, rup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x17
fleq.d x13, f14, f15
csrrs x17, fflags, x0
fclass.d x20, f14
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x9, 2415919071
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x18, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1413
fltq.d x16, f13, f15
csrrs x15, fflags, x0
xori x15, x15, -154
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 11(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x13, (x11)
div x16, x20, x15
li x11, 2415919071
c.sw x14, 12(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 57
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -8
li x9, 2415919067
li x16, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x9)
fence.i
fsub.d f20, f20, f17, dyn
csrrs x16, fflags, x0
sraiw x19, x13, 22
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x20, x15, 90
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x13, x15, 1729
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
fmv.x.w x16, f20
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 12(x12)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 10(x10)
csrrs x18, fflags, x0
fmv.x.w x17, f17
csrrs x14, fflags, x0
fnmadd.d f18, f13, f14, f13, dyn
csrrs x17, fflags, x0
li x8, 2415919050
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x17, (x8)
fleq.d x20, f20, f15
csrrs x16, fflags, x0
c.lui x14, 0x19
froundnx.d f17, f17, rne
csrrs x14, fflags, x0
fmax.s f14, f13, f19
csrrs x15, fflags, x0
andi x19, x15, 944
fcvt.lu.d x13, f14, rtz
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x20
fcvt.lu.d x16, f13, rne
csrrs x19, fflags, x0
fence.i
li x10, 2415919070
fld f18, 7(x10)
csrrs x18, fflags, x0
li x11, 2415919034
amoswap.d x13, x18, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
slliw x20, x15, 0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
bclr x19, x19, x16
fnmsub.d f18, f19, f14, f16, rtz
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x16, x19, (x12)
ctzw x13, x19
flt.d x20, f18, f14
csrrs x20, fflags, x0
fcvt.s.wu f17, x20, rtz
csrrs x17, fflags, x0
fcvt.lu.d x15, f15, rdn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rne
csrrs x20, fflags, x0
remuw x14, x18, x17
li x9, 2415919034
amoxor.w.aq x18, x13, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919051
c.lwsp x18, 4(sp)
slliw x19, x18, 12
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919051
amomaxu.d.rl x18, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.l f19, x17, rne
csrrs x14, fflags, x0
sltiu x16, x15, -699
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x13, f17, f15
csrrs x18, fflags, x0
lui x20, 397312
clz x14, x15
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.wu f15, x15
csrrs x16, fflags, x0
xori x16, x18, 894
fsqrt.d f19, f19, rup
csrrs x18, fflags, x0
fcvt.s.lu f20, x19, rdn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x13, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x16, x17
li x8, 2415919050
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x14, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x14
fleq.d x18, f16, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f14, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x20, (x8)
fmaxm.s f20, f16, f19
csrrs x13, fflags, x0
li x9, 2415919051
fsw f13, 4(x9)
csrrs x20, fflags, x0
slti x15, x17, -852
csrrwi x13, mscratch, 28
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919036
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x19, (x8)
li x11, 2415919037
amoswap.w.aq x19, x14, (x11)
li x12, 2415919040
li x20, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x15, (x12)
fadd.s f16, f18, f19, rne
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x15
li x11, 2415919066
amoxor.w.rl x16, x16, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x14, fflags, x0
li x12, 2415919052
amoand.d.aqrl x18, x13, (x12)
fence iorw, rw
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x15, (x8)
fclass.d x17, f19
csrrs x14, fflags, x0
fle.d x20, f16, f16
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x16
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 9(x8)
fminm.d f20, f15, f13
csrrs x20, fflags, x0
fence.tso
fence.i
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fnmadd.d f16, f20, f18, f13, dyn
csrrs x16, fflags, x0
fmul.s f17, f14, f19, rdn
csrrs x13, fflags, x0
li x10, 2415919061
sb x19, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x17, x14, x15
div x19, x14, x13
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x16
c.nop
add x14, x19, x16
li x8, 2415919037
lh x13, 6(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x16
lui x16, 147456
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpop x19, x13
li x12, 2415919038
sb x19, 0(x12)
c.li x19, -5
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x20, (x10)
lui x13, 897024
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
divw x15, x13, x17
fsgnjn.d f19, f20, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh2add.uw x16, x15, x20
fcvt.d.lu f13, x20, rtz
csrrs x17, fflags, x0
li x8, 2415919057
c.sd x15, 16(x8)
fmin.s f20, f20, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919046
lb x17, 15(x11)
fcvt.lu.d x17, f17, dyn
csrrs x18, fflags, x0
fmaxm.s f19, f17, f18
csrrs x14, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
li x11, 2415919046
amoadd.d x20, x14, (x11)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, 1315
li x19, 1140923524
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f18, f15, f16, f13, rdn
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
li x9, 2415919035
amominu.w.aq x13, x17, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1511
slliw x18, x19, 17
froundnx.d f14, f16, rtz
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f19, x14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x13, x17, x16
fsqrt.d f16, f15, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2415919057
li x17, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x16, (x8)
sub x16, x17, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x13
li x10, 2415919063
amomax.w.aq x17, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x13, x16, x13
li x9, 2415919042
amoswap.d.aqrl x20, x19, (x9)
addw x19, x14, x14
li x9, 2415919066
sw x18, 13(x9)
fmv.d.x f15, x17
csrrs x16, fflags, x0
csrrsi x14, mtval, 13
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 15(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5131376330054275407 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2454153094895019007 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x17, (x8)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 7(x12)
li x8, 2415919039
amoand.d x17, x13, (x8)
li x12, 2415919052
sw x16, 11(x12)
li x12, 2415919035
flw f19, 14(x12)
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x13, (x11)
li x8, 2415919067
lh x16, 3(x8)
binv x15, x13, x18
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 3(x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x20, f18
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x14, x13, -1948
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x14, x14, 33
sh2add x18, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x14, x20
mulhsu x14, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919052
c.swsp x14, 12(sp)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x10)
fadd.s f16, f20, f19, rdn
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 6(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x19, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x17, x15
fminm.s f19, f15, f16
csrrs x15, fflags, x0
sh2add x17, x17, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x14
fround.d f17, f20, dyn
csrrs x17, fflags, x0
fleq.d x20, f17, f20
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x13, x19, 529
binv x19, x19, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x19, x19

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