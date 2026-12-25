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
li x13, 0x879e2c49163dfb6d
li x14, 0x3b60e2a3322d0235
li x15, 0xa308327edd3e8035
li x16, 0xa3c85ff870e2b63
li x17, 0x4395a04d655eb2bc
li x18, 0x2beeab00e801673f
li x19, 0xd072f880676a37cc
li x20, 0xf65af86e5aad169e
li x8, 0xd1cdf8bfb528e0d2
fmv.d.x f13, x8
li x8, 0xdbccf02d9513538a
fmv.d.x f14, x8
li x8, 0x8c3cc923fce2bf77
fmv.d.x f15, x8
li x8, 0xd1ac78c56dd54094
fmv.d.x f16, x8
li x8, 0xcbf1b59d0ef139ab
fmv.d.x f17, x8
li x8, 0xa0757366ef22e24
fmv.d.x f18, x8
li x8, 0x2f2941a0dbad1cb8
fmv.d.x f19, x8
li x8, 0x4a649acaf3ecc1c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2be44f9f7445462e
sd x10, 0(x9)
li x10, 0x624ba277ca4eed08
sd x10, 8(x9)
li x10, 0x601b3bb18017bc25
sd x10, 16(x9)
li x10, 0x2fe6f799a9ae4831
sd x10, 24(x9)
li x10, 0xc60e1e1b7162a66a
sd x10, 32(x9)
li x10, 0x75809116c5d8cb30
sd x10, 40(x9)
li x10, 0xe777d2953a14ed3f
sd x10, 48(x9)
li x10, 0xdddb7606f0562634
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 10(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 13(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x17
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 1281
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x17, x17, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 34
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 0(x9)
csrrs x18, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x13, (x11)
fmsub.s f14, f19, f14, f14, dyn
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f13, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f17, f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
and x17, x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x8, 2415919070
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x14, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
fmin.d f15, f13, f13
csrrs x19, fflags, x0
fminm.s f13, f16, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f15, f14
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
and x20, x17, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
fmaxm.d f15, f17, f13
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x20, x15, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x17, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x18, (x12)
fleq.s x13, f15, f17
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x20, (x9)
fdiv.d f17, f18, f18, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 1411
fli.d f18, 128.0
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x13
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x12)
c.ebreak
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 716
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x20, 2
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x19, x18, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 16(x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7211334233940599061 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 136044750285787601 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x20, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x17, x18, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x14, x15, 58
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, dyn
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x20, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -637
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 21
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x17, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x20, x17
li x12, 2415919043
li x13, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x15, (x12)
lui x16, 249856
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x20, 0xfffed
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x14, x17, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x20, x15
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x13, (x9)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 16(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 15(x12)
fmsub.s f13, f16, f17, f17, dyn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x10)
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x13, -1157
fence.i
li x10, 2415919046
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x16, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x20, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x17, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f19, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 48
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3252824880 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3513947363 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x14, x16
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 11(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f19, f18, f18
csrrs x18, fflags, x0
fleq.d x18, f19, f19
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x15, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, 665
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x16, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x15, 28
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.tso
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x13, x18, 9
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x16, x19
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 2(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1619
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x15, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x16, x19, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x14, f13, f20
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -781
fltq.s x17, f14, f16
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 44
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x19, 479
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fltq.d x15, f20, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f18, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 4(x12)
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x14, 136
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x20, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x15, x19, -1305
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rmm
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xfffef
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x14, (x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x20, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -27
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x18, x13, -353
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x19, 44
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x15, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f14, f19, f18
csrrs x19, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x16, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 269
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x13, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 0(x12)
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x18, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x18
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f20, f17, f17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f15, f19, f20
csrrs x14, fflags, x0
li x10, 2415919067
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x14, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1136
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 10(x10)
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x14, 26
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 8(x12)
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 47
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x19, (x8)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 1(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 42
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x16, x13, 747
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 12
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x19
fdiv.d f18, f16, f16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x16, 917504
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x17, fflags, x0
fsgnjx.s f16, f17, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x15, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 15(x10)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x19, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 28
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x13
fnmsub.s f15, f16, f16, f20, rmm
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 12
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 46
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x19, x15
fminm.s f17, f18, f13
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x16, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x20, x14
fltq.d x20, f20, f15
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x19, x15
feq.d x16, f13, f13
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, -6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 11(x9)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 6(x9)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -1435
c.lui x16, 0xfffe8
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x18, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x8, 2415919066
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x19, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x16, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 1975
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x13, x13, x13
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 2(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x19, x15
lui x20, 397312
li x18, 0 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 5
fltq.d x17, f13, f20
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 6(x12)
fsub.s f18, f16, f16, dyn
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 25
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919063
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x15, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x16, x15, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x20, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x15, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x9)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x17, x14, -23
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x14, x17, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -12
fminm.s f16, f20, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x19, cycle, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x16, (x12)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 6(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
fence rw, w
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x19
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x19
fminm.s f20, f19, f19
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x20, (x12)
fmaxm.d f14, f15, f14
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x17, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 33
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 3(x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 206979325 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x13, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 9
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 2(x11)
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x20, dcsr, 0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x14
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 2(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x15
fmadd.s f19, f13, f17, f17, rdn
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 10(x11)
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x20, -1548
li x18, 0 # SDModel boundary_value: integer boundary operand
max x20, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rne
csrrs x20, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 46
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x14
li x11, 2415919060
li x19, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x14, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
fltq.d x18, f18, f20
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x18, x14, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, -22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x17
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 15(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 12(x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x14
lui x13, 573440
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 5(x12)
csrrs x13, fflags, x0
fltq.s x18, f13, f18
csrrs x15, fflags, x0
fmaxm.d f19, f15, f16
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 48
li x11, 2415919042
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x16, x19, x17
c.lui x19, 0x2
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x20, fflags, x0
fminm.d f13, f14, f19
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x16, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x20, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x17
c.ebreak
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x17
fleq.d x17, f14, f19
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x13, x20, x19
fmaxm.d f16, f19, f20
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2121188879551446252 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2648691657471281064 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x9)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x19, x14, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
fli.s f18, 0.3125
csrrs x15, fflags, x0
fltq.d x13, f15, f16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x16, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x18, x18, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, 2022
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x20, frm, 26
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x16, -1214
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 33
c.li x19, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x19
li x14, 1
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, frm, x14
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 6
fence.tso
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rmm
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x17
lui x14, 663552
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x16, 859
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919043
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x13, (x12)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x13, 45
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, dyn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x13
fltq.d x16, f17, f17
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 9
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 57
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -8
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
add x19, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 0(x8)
li x12, 2415919055
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x12)
li x9, 2415919045
li x17, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x13, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 1(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 39
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x17, -1956
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x16, 12
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x17, x19
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 18
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x10, 2415919070
li x14, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x13, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x18, (x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x16, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x16, x13, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
li x14, 0 # SDModel boundary_value: integer boundary operand
max x16, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x16, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 3
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3010444807 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 204932330 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 2(x11)
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x16
lui x14, 761856
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x18, x14, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x16, x15, 1773
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 11(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 0(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x14, 1535
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x15, x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x12, 2415919044
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x17, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f13, f15, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x18, x18, -613
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, dyn
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 9
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x13, x17
fsgnj.s f15, f16, f16
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x16, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x20, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x20, x17, x17
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x13, (x10)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x13, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x18, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x20, (x10)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -6
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x18, (x12)
li x11, 2415919051
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x11)
csrrci x17, time, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0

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