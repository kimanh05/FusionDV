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
li x13, 0xe467458948baeaa5
li x14, 0xdc6d1b94ed0cdf1d
li x15, 0x70f31d26e04065af
li x16, 0xd58c38eab51f188e
li x17, 0xcf28f487a79d7dbe
li x18, 0x5ed675e535400e5e
li x19, 0x9ba8b43f2807722c
li x20, 0xccd1cf19193bd8f8
li x8, 0x112f84ab2cfd22b
fmv.d.x f13, x8
li x8, 0x553ee6beb5a1e157
fmv.d.x f14, x8
li x8, 0xefd6db67c064a54
fmv.d.x f15, x8
li x8, 0x995c5a4105a3c781
fmv.d.x f16, x8
li x8, 0xd909ab3438d58b73
fmv.d.x f17, x8
li x8, 0x5c6f283daedc0536
fmv.d.x f18, x8
li x8, 0xf240c3d84a5dc3ab
fmv.d.x f19, x8
li x8, 0x264790b92fdb0852
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcbb666b3b6dec5c0
sd x10, 0(x9)
li x10, 0x5ec3d0a5ee0dcc63
sd x10, 8(x9)
li x10, 0xbd9eb1a0ff0f14df
sd x10, 16(x9)
li x10, 0xa863a7c729ca7e93
sd x10, 24(x9)
li x10, 0x92794c08e90949e0
sd x10, 32(x9)
li x10, 0x2ebf47600e5720e2
sd x10, 40(x9)
li x10, 0xa50fc4e11a0803a8
sd x10, 48(x9)
li x10, 0x1dff1099dfbacd29
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x18
c.or x14, x15
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x15
c.lui x15, 0xfffeb
li x17, -1 # SDModel boundary_value: integer boundary operand
add x20, x17, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x18
fmin.s f15, f19, f18
csrrs x14, fflags, x0
li x10, 2415919041
lwu x17, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x19, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x16, x14, x17
fcvt.s.d f17, f19, rmm
csrrs x18, fflags, x0
c.srli x13, 8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x16
fli.d f15, 2.0
csrrs x19, fflags, x0
fmaxm.s f18, f17, f13
csrrs x19, fflags, x0
fence.i
sll x17, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 0(x12)
csrrs x13, fflags, x0
sh1add.uw x18, x13, x16
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x19, fflags, x0
li x12, 2415919064
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x18, (x9)
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x14, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
minu x15, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x17, x13
bset x16, x13, x19
li x9, 2415919034
c.ld x13, 16(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x9)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x19, 356352
slliw x14, x20, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 35
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x14, (x10)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 15(x11)
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x18, 47
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f16, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
max x14, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x13, x16, 18
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x14, x15, 39
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
sh2add.uw x14, x19, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x18
mulw x20, x15, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f16, f17, f15
csrrs x20, fflags, x0
fleq.d x20, f15, f17
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, -31
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f13, f14, f16
csrrs x19, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 2(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
ctzw x19, x20
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 14(x10)
c.nop
c.andi x13, -27
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x16, 1498
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x9)
csrrs x20, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x16, -109
fence.tso
remu x18, x19, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 16(x10)
fle.d x19, f14, f14
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x2, 2415919067
c.sdsp x16, 0(sp)
li x12, 2415919038
amomax.d.rl x13, x15, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x18, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 5(x9)
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x16
fsgnj.d f15, f13, f15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x18, fflags, x0
li x8, 2415919053
amoor.w.rl x14, x16, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x20, f19, rup
csrrs x14, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 16(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x19, -1126
fli.d f20, 4.0
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x15, (x9)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 3988414009958068889
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x17
fcvt.d.w f13, x17
csrrs x19, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 16(x12)
max x16, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x20, x18, 24
bseti x19, x15, 13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x8)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 13(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x14, x16, 1672
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x10)
li x11, 2415919039
amominu.d.aq x14, x14, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x18, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 2(x8)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x14, x14, -1309
fmaxm.d f16, f16, f16
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
max x15, x13, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 43
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x17, x15, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
csrrwi x14, dscratch0, 28
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x17
fltq.s x13, f19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f13, f14, f16, f16, dyn
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x16, (x11)
xori x16, x15, -1053
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x14, 1
fence.i
fclass.d x14, f14
csrrs x13, fflags, x0
fence.i
c.and x14, x13
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x14
fence.i
li x2, 2415919034
c.sdsp x14, 8(sp)
li x9, 2415919049
amomax.w x13, x18, (x9)
li x11, 2415919062
amoor.w x20, x18, (x11)
fadd.d f19, f16, f17, rtz
csrrs x13, fflags, x0
fmaxm.d f18, f18, f19
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x15, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x19
li x18, -7246533840073195512
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x18
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 6(x12)
and x13, x17, x19
fence.i
lui x19, 1040384
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
fli.s f13, 2.0
csrrs x18, fflags, x0
fcvt.d.s f20, f19
csrrs x18, fflags, x0
fmul.s f19, f14, f14, rup
csrrs x17, fflags, x0
bexti x20, x16, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
fcvt.w.d x19, f19, rtz
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fsgnj.d f13, f17, f17
csrrs x20, fflags, x0
fsub.d f18, f17, f18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x13, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x17
remu x20, x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 7(x12)
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x14, x17, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bset x18, x19, x19
fnmsub.s f16, f17, f17, f17, rup
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x10)
fmsub.s f17, f17, f17, f17, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 54
fleq.d x14, f16, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919059
amomin.w x17, x15, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x9)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x20, x20
sh2add x14, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
fcvt.l.s x16, f14, rtz
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x10)
li x10, 2415919046
amoadd.w.rl x13, x20, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
bexti x15, x17, 12
fli.s f20, 0x1.0p-8
csrrs x19, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x15, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x15, (x11)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 13(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x17, x16
fmin.d f19, f20, f14
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x14, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rtz
csrrs x13, fflags, x0
li x9, 2415919056
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x17, (x9)
fsqrt.s f19, f16, rdn
csrrs x20, fflags, x0
fence.i
sh2add.uw x18, x14, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x14, x13, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
fcvt.d.w f16, x16
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
li x12, 2415919065
amoxor.w.rl x19, x14, (x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x20, 54
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x20
fnmadd.s f14, f13, f13, f19, dyn
csrrs x16, fflags, x0
remw x13, x14, x14
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 14(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x20
flt.s x18, f18, f18
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
fnmadd.d f20, f18, f16, f14, rup
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x12)
fnmsub.s f15, f18, f13, f13, dyn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1851
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x13, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 2(x10)
slli.uw x20, x18, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x19
sh2add x20, x19, x13
li x11, 2415919067
sb x14, 14(x11)
fsqrt.s f17, f19, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x16, -1666
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x14
clz x18, x17
li x9, 2415919066
amoand.w x20, x19, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x16, 29
li x2, 2415919066
c.lwsp x14, 0(sp)
slt x14, x20, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rne
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x17, x16
fmaxm.d f17, f17, f14
csrrs x16, fflags, x0
fmaxm.s f15, f16, f16
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 3(x10)
fcvt.lu.d x13, f16, rmm
csrrs x17, fflags, x0
li x8, 2415919054
flw f15, 15(x8)
csrrs x14, fflags, x0
slli x20, x20, 13
li x10, 2415919041
amoand.w.rl x18, x17, (x10)
csrrsi x13, fflags, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x8, 2415919045
li x20, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x15, (x8)
fsub.d f16, f18, f15, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 2
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rtz
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
and x15, x17, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x18, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x19, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x19, x14, 756
fmsub.s f13, f13, f16, f14, dyn
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x19, 1576
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f18, x18
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
remw x20, x14, x20
fdiv.s f17, f16, f16, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f16, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 9(x10)
c.lui x14, 0xffff7
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x15, 247
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x20
sh1add x13, x19, x13
li x8, 2415919060
amoxor.w x19, x14, (x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 14(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x15, (x12)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 1(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x20, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x14, (x12)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x13
fle.s x14, f20, f20
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x17, x19, x18
c.mv x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 28
fence.tso
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x13, (x11)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 3(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x16, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x13, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
min x15, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rdn
csrrs x15, fflags, x0
li x11, 2415919065
lwu x18, 15(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, 11
ori x19, x13, 1137
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rdn
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x18, x13
fence.i
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919060
amoand.d.rl x17, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f15, f13, f13, dyn
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rdn
csrrs x14, fflags, x0
fmv.x.w x19, f13
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, dyn
csrrs x15, fflags, x0
fcvt.lu.s x13, f20, dyn
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x20, f13, rtz
csrrs x19, fflags, x0
add.uw x17, x15, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
li x12, 2415919046
li x18, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x20, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
sub x15, x14, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.b x15, x19
fmax.d f13, f18, f19
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4457136411730705488 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2552004728553423839 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x9)
bclri x14, x16, 16
minu x19, x18, x13
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x8)
li x12, 2415919064
c.sd x14, 0(x12)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x15
c.or x13, x14
fminm.s f19, f18, f17
csrrs x16, fflags, x0
fmin.d f15, f20, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1915
fli.s f15, 16.0
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x9)
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
max x17, x15, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 8(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x19, fflags, x0
fence orw, r
fmaxm.d f18, f14, f15
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f17, f20, f14, dyn
csrrs x17, fflags, x0
feq.d x17, f15, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x15, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x18, x20, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, dyn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x11, 2415919065
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x16, x15, 55
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x14, x14
fmin.s f16, f19, f19
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
bext x20, x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x13, x18
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add x18, x20, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x13, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x20, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x19
fcvt.s.l f15, x19, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rmm
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 34
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 4
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 53
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x18, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f19, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x13, (x8)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x11)
slli.uw x19, x19, 19
srli x17, x13, 2
fminm.s f13, f20, f17
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 1983
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2172497438 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3377114198 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x19, x15, 59
divu x18, x19, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x13, f14, f13
csrrs x15, fflags, x0
srai x14, x20, 38
fence.i
fle.s x15, f13, f13
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x16, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x14, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, dyn
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x20
fmaxm.s f15, f16, f15
csrrs x17, fflags, x0
mulh x19, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bseti x13, x17, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 13
lui x13, 544768
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x16, x18
fli.d f18, 0x1.0p-16
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x10)
csrrci x17, instret, 19
fsgnjx.d f16, f19, f15
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x17, x16, 28
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 12(x12)
csrrs x20, fflags, x0
fence.i
srlw x14, x13, x13
csrrwi x19, mcause, 17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x13, x13, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x20, x15
li x10, 2415919051
lwu x19, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x16
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 4(x12)
csrrs x14, fflags, x0
c.li x15, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919038
amominu.d.aqrl x15, x14, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x13, (x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
flt.s x15, f14, f18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f18, x18, rtz
csrrs x19, fflags, x0
li x9, 2415919066
li x14, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x15, (x9)
fence ir, irw
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 1(x9)
sh3add x18, x19, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f20, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f20, f15, f17, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919047
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x19, (x12)
fcvt.d.s f13, f18
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x20
bclr x15, x19, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 41
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x14, (x8)
sh2add x16, x14, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x18
remu x15, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x15, 6
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f15, f17, f16
csrrs x19, fflags, x0
fcvt.lu.s x18, f16, rtz
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x16, 4
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
fminm.s f19, f16, f19
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 13(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x10)
fsgnj.d f18, f13, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x19, x13, x20
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x14, (x10)
li x8, 2415919065
amoxor.w x19, x15, (x8)
fltq.d x14, f16, f16
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x16, x19, (x8)
fadd.d f14, f18, f16, rmm
csrrs x17, fflags, x0
li x9, 2415919053
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x18, (x9)
li x11, 2415919034
amoand.w.aqrl x15, x15, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x17, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x17, x15, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
max x16, x13, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
li x11, 2415919057
c.ld x14, 0(x11)
li x12, 2415919045
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x18, (x10)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
li x2, 2415919043
c.sdsp x13, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bexti x14, x19, 29
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x13
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x13
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x9)
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -18
fsub.s f18, f19, f18, dyn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x14, x16
fadd.s f17, f15, f15, dyn
csrrs x15, fflags, x0
fcvt.d.s f16, f16
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x14, x20
fence.i
fmsub.d f17, f15, f20, f16, dyn
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x19, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -2028
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x16, x20
sraiw x17, x16, 14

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