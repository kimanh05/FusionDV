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
li x13, 0x757efc7ed538dcea
li x14, 0x88ec8afcaa57be7b
li x15, 0x609878fba85cb167
li x16, 0x6e88e292b596093e
li x17, 0x286d97c1d6d189cb
li x18, 0x2d58f703b83deb5b
li x19, 0x8441a97707a65e09
li x20, 0x266099a5595a1058
li x8, 0xda944ff475ad543a
fmv.d.x f13, x8
li x8, 0x188fdcf79700eb23
fmv.d.x f14, x8
li x8, 0x6fb6e8b32a44d303
fmv.d.x f15, x8
li x8, 0x43615120e753fe63
fmv.d.x f16, x8
li x8, 0x73fbfc0f25d917d
fmv.d.x f17, x8
li x8, 0xed050c67e733cd4d
fmv.d.x f18, x8
li x8, 0xb8bcfeb731a357de
fmv.d.x f19, x8
li x8, 0x2af4b31559a18b95
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68e1488a8635a35d
sd x10, 0(x9)
li x10, 0xd51d27c9b59978ce
sd x10, 8(x9)
li x10, 0x232eb89a00b2c216
sd x10, 16(x9)
li x10, 0x8c36543ccf3a16a5
sd x10, 24(x9)
li x10, 0x946a8531931bd629
sd x10, 32(x9)
li x10, 0x404c079cdfe1dcc8
sd x10, 40(x9)
li x10, 0xca75ce9a75d3c5a5
sd x10, 48(x9)
li x10, 0x347f8827e067e816
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -1091
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x15, (x8)
li x16, 4
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x17, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x17
fmsub.d f17, f17, f14, f14, rdn
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 14(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x16, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x17
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2134139494 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 796299960 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x13, (x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 28
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -19
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 14(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x18, x15, x18
fmaxm.s f14, f16, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 7(x9)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x15, 20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x19, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x13, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rtz
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 1
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x20, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x16, (x9)
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 13(x12)
fmul.d f17, f13, f13, dyn
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x14, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x15, x14, 1443
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x11)
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 11
fleq.d x15, f19, f18
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x17, 949
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x19, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x18, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
max x17, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 943
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x10)
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rdn
csrrs x19, fflags, x0
csrrsi x14, mcause, 27
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x16, x18, 1446
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x19, (x8)
csrrwi x20, fflags, 20
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x19, x14, x14
fmaxm.s f15, f19, f17
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 27
csrrwi x16, mscratch, 15
li x11, 2415919044
li x16, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x16, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rne
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x14, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x14, 34
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -986681825038383475 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7434288795128589076 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x19, f14, f20
csrrs x15, fflags, x0
c.lui x19, 0xd
fleq.s x16, f16, f16
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 8
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x14
fminm.s f14, f18, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x16, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 14(x8)
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x19, x17
li x10, 2415919053
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x20, (x10)
fli.s f20, 0x1.0p-3
csrrs x17, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -1163
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x17, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 7
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x19
fli.d f17, 0.625
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 22
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fadd.s f15, f16, f16, rtz
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
minu x13, x16, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, -14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x20, x18, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 19
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x19, x14, 38
fltq.d x14, f17, f13
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x15, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 814
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x16, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x17, (x11)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 3(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 14(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x16, x17, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919046
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x19, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x18, x13, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 22
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x16, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fleq.d x15, f13, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
and x16, x16, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fmin.d f20, f14, f14
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1768
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -24
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x19, (x8)
fminm.s f14, f20, f13
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
fleq.s x18, f16, f19
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x14, (x11)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x19, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmaxm.s f20, f16, f20
csrrs x19, fflags, x0
fence.i
c.li x18, -14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x15, 880
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1920
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x14
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x14, f18, f15
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919060
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x14, -538
fleq.s x20, f14, f14
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x17, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x14, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x14
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 5
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3219773273 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2208752073 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x13, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x14
fence iorw, ir
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 43
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x13
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -8
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x17, x19
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x15, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x15, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x18
c.li x17, -18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x13, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
min x15, x14, x19
fltq.s x13, f20, f15
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rne
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919035
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x19, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x15, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x14, 1253
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x17, x20
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x17
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x10)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 11(x8)
feq.d x18, f20, f20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0xd
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 25
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 19
fmaxm.s f14, f20, f15
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7510568758697572045 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 12(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x18
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x17
fminm.d f14, f16, f13
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 22
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f15, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -320
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x19, x13
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 14(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x13, x19, 86
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrsi x18, cycle, 1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x13, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x18, x18, 6
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x14, -1340
c.li x17, 21
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x19, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 51
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 6
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x16, 15
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
add x13, x16, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x17, (x11)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x13
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 15
fltq.d x20, f19, f15
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rmm
csrrs x13, fflags, x0
li x16, -2389223643006210719
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 956
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x17, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x13, x17, x19
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -25
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f20, f13, f19
csrrs x17, fflags, x0
li x12, 2415919037
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x16, (x12)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rmm
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x13, 4
fli.s f17, 1.25
csrrs x19, fflags, x0
fleq.s x18, f16, f20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f17, f15, f15, rtz
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 21
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f13, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 1(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence iow, r
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x15, x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x18, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x18
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence i, rw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x16, 1888
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x13, x16, 1679
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
fence r, iw
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x13, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
fmaxm.d f14, f17, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2052444964 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919042
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x16
fminm.d f16, f18, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f18, f17
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x18, x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x20, 15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x20, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fminm.d f14, f18, f14
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f16, f13, f20, f20, rne
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -23
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x15, f14, f14
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x19, (x9)
c.li x15, 31
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x18, x16, -449
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x16, (x11)
li x12, 2415919034
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x18, (x12)
fltq.d x17, f14, f20
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 9(x8)
fmaxm.d f16, f20, f19
csrrs x19, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x14, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x18, -150
fltq.s x19, f13, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x20, f15, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, dyn
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x20
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x18, dscratch0, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5339743602443516399 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 10(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x20, x14, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 11(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x17, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x14, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x16, x19, 4
fleq.d x18, f17, f19
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1102
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x13, x20, x14
feq.s x16, f14, f14
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x13, 51
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 6(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rne
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
min x17, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x18, x20, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x13, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
min x20, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x18, 0x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x16, x15, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -851
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x13, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x17, x14
li x15, 1161818304338286815
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x19
fmaxm.s f16, f19, f18
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x18, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x14, 31
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x16, x17, x13
fmax.d f13, f18, f18
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f18, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x16, 380
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rmm
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -773
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f20, f19, f19
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x16
li x12, 2415919038
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f15, 0.3125
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
fltq.s x20, f15, f16
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1634020218119166164
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x14, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x14, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6982551863645629581 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -583816257805532348 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x16, (x9)
li x10, 2415919046
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x18, (x10)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 5(x11)
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x17
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x19, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fltq.s x14, f15, f15
csrrs x20, fflags, x0
c.ebreak
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x15, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 20
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 7(x11)
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x17, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, 3
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x18, 523
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 9(x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x17, x17
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x17
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x8)
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 5(x9)
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x20, x16, -45
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x17
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 6(x12)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 3(x8)
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x14
fmaxm.s f18, f14, f19
csrrs x20, fflags, x0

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