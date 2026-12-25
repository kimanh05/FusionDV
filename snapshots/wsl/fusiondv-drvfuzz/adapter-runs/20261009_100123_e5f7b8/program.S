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
li x13, 0x2b1054f9659ddd83
li x14, 0x80d409c16d4f72dc
li x15, 0xbe9be76c6cb1ad55
li x16, 0xbad59929362524c7
li x17, 0xe659707459053ee4
li x18, 0x7791399b2e68dcde
li x19, 0x17fabdf8e3abc2a5
li x20, 0x2c63c34a05c6f787
li x8, 0x69883ed9c510049
fmv.d.x f13, x8
li x8, 0xaedcd7a9a600adc7
fmv.d.x f14, x8
li x8, 0x5c92b65b9d08eb08
fmv.d.x f15, x8
li x8, 0xbad972c7361c2981
fmv.d.x f16, x8
li x8, 0x370f2667c07af5e4
fmv.d.x f17, x8
li x8, 0xfbc19a7da3b41ac9
fmv.d.x f18, x8
li x8, 0x6782b70d4e52852
fmv.d.x f19, x8
li x8, 0x1a62008c9aaa2958
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd293dac617058b71
sd x10, 0(x9)
li x10, 0x70a43d1c0d2c3f12
sd x10, 8(x9)
li x10, 0xc85998690d9b1d0e
sd x10, 16(x9)
li x10, 0xc3edffe4b24fbd19
sd x10, 24(x9)
li x10, 0xf2e71b6ee8463396
sd x10, 32(x9)
li x10, 0xd5debe029dc6f3e4
sd x10, 40(x9)
li x10, 0x634da4c67798b64f
sd x10, 48(x9)
li x10, 0xae41335ed828abe3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fminm.s f14, f20, f20
csrrs x14, fflags, x0
fnmadd.d f13, f19, f15, f15, rup
csrrs x18, fflags, x0
flt.s x17, f20, f14
csrrs x14, fflags, x0
c.srai x14, 60
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x18, (x10)
srl x18, x18, x20
fli.d f14, 2.0
csrrs x17, fflags, x0
fcvt.lu.d x15, f16, dyn
csrrs x18, fflags, x0
minu x13, x16, x17
fmaxm.s f18, f15, f13
csrrs x15, fflags, x0
froundnx.s f20, f15, dyn
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x13, (x11)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 15(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 453
c.srli x15, 31
fleq.d x19, f16, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x17, x16, -1255
fsub.s f18, f18, f20, rup
csrrs x16, fflags, x0
fcvt.s.w f15, x20, dyn
csrrs x17, fflags, x0
fmv.w.x f14, x13
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 14(x9)
mulhu x13, x14, x14
bseti x15, x20, 51
fcvt.w.d x15, f15, rne
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x15, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 37
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rne
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x16, fflags, x0
fnmsub.s f19, f20, f18, f13, dyn
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x13, x20, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 1
li x9, 2415919049
lbu x20, 14(x9)
cpop x14, x17
xori x17, x14, -786
xori x16, x15, 833
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence rw, ior
sext.h x20, x19
fle.s x19, f19, f14
csrrs x17, fflags, x0
fltq.s x17, f20, f13
csrrs x18, fflags, x0
fle.s x15, f15, f19
csrrs x16, fflags, x0
sext.h x17, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
and x18, x16, x16
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 11(x10)
and x20, x20, x17
fmin.d f15, f13, f14
csrrs x13, fflags, x0
remuw x19, x14, x17
mulhsu x13, x14, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x13, x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rmm
csrrs x14, fflags, x0
li x10, 2415919038
c.lw x15, 12(x10)
fli.s f16, 1.75
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x15
fdiv.d f18, f15, f13, rne
csrrs x13, fflags, x0
fltq.d x17, f13, f18
csrrs x15, fflags, x0
c.li x17, 10
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x13, fflags, x0
c.lui x20, 0xfffe7
li x11, 2415919052
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x18, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919060
c.sdsp x17, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x20, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x13, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x17, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f19, f20, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 1(x10)
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -1054
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 0(x11)
li x11, 2415919071
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x20, (x11)
srai x20, x19, 41
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x18, x13, 182
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
cpopw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
c.srai x14, 7
c.srli x13, 41
max x20, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f20, f17, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3954313393680080316 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4111935158982520589 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
zext.h x19, x14
fence.i
c.li x15, -21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
ctzw x13, x20
ctz x13, x16
srlw x20, x18, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x13, (x9)
ctzw x20, x14
remw x13, x17, x17
sltu x18, x20, x19
sraw x15, x17, x20
sraw x18, x17, x19
fminm.s f19, f16, f19
csrrs x19, fflags, x0
li x2, 2415919061
c.sdsp x13, 16(sp)
lui x20, 12288
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x19, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x15, (x11)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x8)
fence.i
li x10, 2415919071
sd x19, 5(x10)
fmv.x.w x16, f18
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
and x14, x20, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
binv x15, x19, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.add x15, x20
fmax.d f16, f16, f16
csrrs x20, fflags, x0
fsub.d f19, f18, f15, dyn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x14
sh2add.uw x20, x18, x20
fnmsub.d f13, f16, f15, f17, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919050
fsw f16, 15(x9)
csrrs x15, fflags, x0
minu x15, x17, x17
ori x19, x14, -865
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x18, x18
sraw x20, x16, x20
fmul.d f18, f13, f14, dyn
csrrs x19, fflags, x0
li x2, 2415919039
c.lwsp x13, 0(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x16, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x17, x18, 521
fltq.s x15, f20, f15
csrrs x19, fflags, x0
fsub.s f19, f18, f18, rne
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltiu x15, x19, -306
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 22
slt x20, x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x17, x14, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x16, 41
fcvt.d.l f16, x14, rmm
csrrs x14, fflags, x0
mulhu x20, x17, x15
fence.i
slti x19, x20, 439
li x11, 2415919064
amomin.w.aq x19, x17, (x11)
li x11, 2415919070
amoswap.d.rl x20, x17, (x11)
fminm.s f19, f15, f15
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rdn
csrrs x16, fflags, x0
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x13, x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x17, -632
fsgnj.s f14, f16, f17
csrrs x16, fflags, x0
li x10, 2415919054
c.ld x15, 8(x10)
li x12, 2415919045
amominu.w.aqrl x15, x17, (x12)
minu x14, x13, x18
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 784642134 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4273843670 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 4
fmv.d.x f18, x13
csrrs x16, fflags, x0
li x8, 2415919049
sh x20, 2(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x15, f15, f15
csrrs x15, fflags, x0
sh1add x14, x20, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x15, (x8)
sh1add.uw x17, x18, x13
rem x14, x15, x15
li x8, 2415919054
amoadd.d.aq x17, x19, (x8)
c.srai x15, 59
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x20
fcvt.s.w f15, x13, dyn
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add x18, x19, x20
sh3add x20, x13, x18
fcvt.wu.d x19, f20, dyn
csrrs x18, fflags, x0
sltu x14, x18, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x16, x18, x18
li x12, 2415919070
c.sd x13, 8(x12)
fminm.s f14, f18, f19
csrrs x13, fflags, x0
fsgnjx.s f16, f14, f17
csrrs x20, fflags, x0
max x18, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 0(x9)
c.srai x14, 8
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 0(x11)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x10, 2415919042
lhu x15, 14(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f18, f13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x15, f20, f15
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x19, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x20, -494
fcvt.d.wu f14, x15
csrrs x19, fflags, x0
addiw x13, x19, 890
fence.i
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x13
fminm.s f15, f15, f20
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x20, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x19
lui x18, 503808
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 8(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
max x15, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f13, f17, f20
csrrs x16, fflags, x0
li x8, 2415919057
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x20, (x8)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x18, -4629428535512918844
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x20, fflags, x0
li x8, 2415919057
fsw f17, 8(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x14, 12
li x17, 0 # SDModel boundary_value: integer boundary operand
min x18, x17, x16
remw x17, x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x11, 2415919046
amoand.w.aqrl x17, x16, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 63
li x8, 2415919046
c.lw x15, 4(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x16, x17
div x18, x16, x15
fmv.w.x f15, x18
csrrs x18, fflags, x0
fsgnj.d f19, f18, f16
csrrs x18, fflags, x0
fmsub.s f17, f17, f20, f15, rdn
csrrs x19, fflags, x0
divu x14, x17, x19
li x12, 2415919069
lh x17, 12(x12)
fcvt.lu.s x16, f18, rdn
csrrs x15, fflags, x0
fclass.s x19, f20
csrrs x16, fflags, x0
maxu x14, x14, x15
li x12, 2415919068
fsd f13, 15(x12)
csrrs x17, fflags, x0
fence.tso
li x14, 1073972424
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, dcsr, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 47
subw x14, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.b x14, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x18, (x11)
fsub.d f18, f16, f20, rtz
csrrs x14, fflags, x0
c.subw x15, x13
li x10, 2415919033
fld f15, 16(x10)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f20, f18, f20, f16, rdn
csrrs x20, fflags, x0
sllw x19, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x13, f15, dyn
csrrs x18, fflags, x0
max x19, x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919038
amoand.d.aq x19, x20, (x11)
li x8, 2415919069
flw f16, 0(x8)
csrrs x16, fflags, x0
fadd.d f20, f20, f20, rdn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
sll x16, x19, x17
slli x13, x14, 37
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x14
li x11, 2415919035
fld f17, 15(x11)
csrrs x15, fflags, x0
sra x19, x15, x19
xori x18, x20, -1757
lui x16, 364544
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x18
fnmsub.s f13, f20, f14, f14, rne
csrrs x15, fflags, x0
bexti x15, x15, 38
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7338944837813120749 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7752838904392634202 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x13, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x18, x15, x16
fmsub.d f18, f13, f16, f13, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
min x17, x19, x16
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x18, (x12)
c.nop
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x12, 2415919072
lhu x20, 12(x12)
fsqrt.d f19, f14, rmm
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x13, x15, 45
ctzw x14, x13
bext x14, x17, x15
fmul.s f20, f13, f15, rne
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x10)
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltu x13, x19, x19
fleq.s x19, f19, f16
csrrs x15, fflags, x0
li x11, 2415919037
amomax.d.aqrl x13, x20, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
sllw x19, x18, x15
feq.d x13, f18, f18
csrrs x16, fflags, x0
c.mv x14, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 2(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fle.s x14, f14, f19
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 23
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
max x20, x16, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x20, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x14
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x14
c.nop
li x10, 2415919047
lh x20, 13(x10)
fclass.s x18, f14
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 26
divu x15, x19, x19
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x8)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli.uw x15, x13, 50
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
fmv.w.x f14, x20
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rtz
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 49
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x17, x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x14, x20
ctz x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f13, f14, f13, f20, dyn
csrrs x13, fflags, x0
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x16, f15, f15
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x10, 2415919067
amoswap.d.aq x19, x20, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rup
csrrs x14, fflags, x0
li x11, 2415919048
amominu.w.aq x14, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x15, x13
li x8, 2415919035
sw x15, 15(x8)
fmaxm.s f20, f15, f13
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x15, (x8)
bclri x13, x15, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x13, x20, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 893
li x11, 2415919055
amominu.w.aq x19, x15, (x11)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 10(x8)
fle.d x19, f17, f13
csrrs x17, fflags, x0
froundnx.s f16, f17, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 57
fence.i
slliw x13, x17, 3
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, rdn
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
ctzw x19, x17
c.addi x17, -18
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x16, 253952
sub x15, x19, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x18
csrrwi x13, cycle, 12
fleq.d x14, f16, f20
csrrs x13, fflags, x0
slli x17, x13, 60
fminm.s f15, f15, f20
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 15(x10)
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x14, x18, x18
remu x15, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x15, -1568
sh3add.uw x17, x14, x19
li x11, 2415919050
lh x14, 11(x11)
li x9, 2415919033
amomax.d x13, x16, (x9)
c.ebreak
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f16, x13
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x17
srai x19, x15, 17
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x19, (x10)
remu x19, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sub x14, x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 0(x8)
fence.i
remw x13, x17, x16
li x20, -9223372036854775799
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, mcause, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x17, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x16, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x18, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x14, -40
sraw x20, x17, x16
fsqrt.d f16, f20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x13, x13, x13
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x10)
add.uw x20, x18, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x19, x16
li x2, 2415919035
c.ldsp x18, 16(sp)
slti x18, x17, -1022
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x20, x14
c.subw x15, x13
bclr x14, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x20
fltq.s x20, f19, f18
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x19, -1772
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x16, f15, f13
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f20, f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f16, f19, f20, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x14, x18, 51
fclass.s x13, f19
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x20, -73
bext x18, x14, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x13, fflags, x0
li x12, 2415919068
amoand.w.rl x14, x14, (x12)
li x8, 2415919041
amoswap.w.aq x15, x17, (x8)
li x11, 2415919072
lw x14, 1(x11)
c.lui x20, 0xfffe3
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 6(x12)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x13
fli.d f14, 0.4375
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x14, (x12)
li x8, 2415919038
c.ld x15, 0(x8)
fsgnj.s f19, f13, f19
csrrs x16, fflags, x0
fsqrt.s f13, f20, rdn
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x10, 2415919068
sh x14, 13(x10)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x17, x14, x16
sllw x19, x14, x13
c.lui x14, 0xfffeb
li x2, 2415919036
c.swsp x16, 0(sp)
slliw x19, x20, 14
fcvt.lu.d x13, f16, rne
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x13, (x8)
fadd.s f17, f17, f15, rmm
csrrs x15, fflags, x0
li x11, 2415919060
amoxor.d.rl x14, x17, (x11)
c.and x13, x15
li x9, 2415919057
amomin.d x19, x18, (x9)
fcvt.d.lu f19, x18, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
fmsub.s f13, f17, f20, f13, rup
csrrs x17, fflags, x0
slli x16, x13, 47
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x12, 2415919038
amomin.d.aqrl x19, x20, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 18
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x18, (x11)
bexti x17, x20, 21
sh1add x19, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032
lbu x17, 3(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x17, x13
fcvtmod.w.d x15, f17, rtz
csrrs x15, fflags, x0
fsub.s f18, f14, f15, rup
csrrs x18, fflags, x0
fltq.s x13, f14, f16
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x17, (x11)
c.li x13, 3
fsgnjn.d f20, f15, f20
csrrs x14, fflags, x0
fsub.d f15, f20, f16, rdn
csrrs x17, fflags, x0
lui x17, 122880
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
fltq.d x15, f19, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919043
fld f20, 16(x12)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
fltq.s x14, f16, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x17, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x18
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x13, -1816
binv x13, x20, x18
fcvtmod.w.d x19, f16, rtz
csrrs x14, fflags, x0
c.ebreak
li x16, 1124219596
csrrc x14, dcsr, x16
ctzw x17, x19
li x12, 2415919054
fsw f15, 9(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x18, (x12)
li x13, -8203384920664280756
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x13
fcvt.w.d x17, f20, rup
csrrs x16, fflags, x0
zext.h x16, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x18
sllw x13, x14, x17
fcvt.lu.d x19, f17, rmm
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fltq.s x16, f15, f20
csrrs x13, fflags, x0
c.xor x13, x14
slliw x19, x17, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rmm
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
froundnx.d f13, f20, rdn
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 5(x9)
fnmadd.s f18, f13, f15, f14, dyn
csrrs x20, fflags, x0
fence.i
fence.i
fmin.d f13, f13, f17
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x17, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x13, 0
fence.i
csrrci x13, dcsr, 3
fltq.d x20, f18, f14
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x19, x14, x16
divuw x13, x13, x15
bext x17, x20, x14
c.and x13, x14
fmin.d f14, f18, f15
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x17, (x8)
csrrci x18, dcsr, 28
and x18, x13, x20
add x18, x14, x16
feq.d x15, f17, f17
csrrs x17, fflags, x0
c.and x13, x15
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 7(x8)
csrrs x18, fflags, x0
li x9, 2415919037
amoand.d.rl x19, x16, (x9)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x8)
fleq.d x20, f15, f15
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f20, f14, rup
csrrs x18, fflags, x0
li x9, 2415919065
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x17, (x9)
c.addw x14, x13
c.nop
fleq.d x13, f18, f17
csrrs x17, fflags, x0
li x8, 2415919045
amominu.w.aqrl x16, x17, (x8)
li x12, 2415919040
fsw f14, 7(x12)
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.d x19, f15, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x11, 2415919052
sh x20, 13(x11)
fsub.d f20, f13, f14, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x14, (x9)
fence.i
fadd.d f17, f13, f13, dyn
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x15, fflags, x0
fcvtmod.w.d x18, f14, rtz
csrrs x19, fflags, x0
fsgnjn.d f18, f18, f19
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x13, x19, x14
or x20, x17, x15
fmaxm.s f20, f13, f20
csrrs x13, fflags, x0
mul x14, x19, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
fsgnj.s f16, f15, f14
csrrs x18, fflags, x0
sub x20, x20, x14
fnmadd.d f15, f14, f17, f13, dyn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x18
fmaxm.s f20, f20, f19
csrrs x14, fflags, x0
sll x13, x14, x15
fcvt.lu.s x16, f18, rdn
csrrs x17, fflags, x0
li x9, 2415919052
amoor.w.aqrl x14, x14, (x9)
fcvt.s.l f13, x20, dyn
csrrs x18, fflags, x0
fclass.d x20, f14
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x15, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 50
fsub.d f16, f19, f15, rdn
csrrs x20, fflags, x0
li x9, 2415919064
ld x18, 8(x9)
addiw x18, x16, -633
andi x18, x20, -543
sh1add x16, x18, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fminm.d f14, f14, f16
csrrs x16, fflags, x0
mulh x18, x20, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x16, x19, 49
li x11, 2415919053
amoxor.d.rl x19, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 31
froundnx.d f17, f15, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x20, (x11)
fcvt.s.l f15, x16, rmm
csrrs x14, fflags, x0
c.li x14, 29
c.li x16, 30
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
fmaxm.s f17, f16, f13
csrrs x16, fflags, x0
fcvt.d.l f15, x19, rne
csrrs x19, fflags, x0
fround.d f15, f19, rup
csrrs x20, fflags, x0
fminm.s f15, f18, f18
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x10)
fmin.s f17, f19, f20
csrrs x16, fflags, x0
fsgnjx.d f18, f18, f20
csrrs x17, fflags, x0
sh3add.uw x20, x15, x15
fle.d x16, f15, f19
csrrs x20, fflags, x0
addiw x14, x18, 841
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x17
fmin.d f15, f14, f14
csrrs x18, fflags, x0
slli x13, x18, 53
fmsub.s f19, f18, f20, f14, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
xor x18, x18, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
max x16, x17, x19
fence.i
li x12, 2415919054
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x13, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x19, x17
sext.b x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x14
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x10)
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x18, fflags, x0
li x8, 2415919064
amoadd.d x15, x19, (x8)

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