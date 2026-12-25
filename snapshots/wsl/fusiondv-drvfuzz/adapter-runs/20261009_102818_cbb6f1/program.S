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
li x13, 0x5140f575d03cc43a
li x14, 0x3f407544da45184e
li x15, 0xe03288ea5cae80f8
li x16, 0x6f8eca7fd1f098f5
li x17, 0x9b52882835a425b5
li x18, 0x759550e710561b9c
li x19, 0x25250eccb7207fa6
li x20, 0xea312fa338273ee1
li x8, 0x7bc27477dc993df1
fmv.d.x f13, x8
li x8, 0xb57bde370306c133
fmv.d.x f14, x8
li x8, 0x79958e50770515d
fmv.d.x f15, x8
li x8, 0x7b1f45cb05634c0
fmv.d.x f16, x8
li x8, 0xd283d7bec4be2d80
fmv.d.x f17, x8
li x8, 0x6885640d98d8a39b
fmv.d.x f18, x8
li x8, 0x3ecc8042fdf592ee
fmv.d.x f19, x8
li x8, 0xf30761a86ba57577
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfd77f52a18d5b5de
sd x10, 0(x9)
li x10, 0x91bbd541c84e75ff
sd x10, 8(x9)
li x10, 0x17594d60824f6420
sd x10, 16(x9)
li x10, 0x88b207f6c9529802
sd x10, 24(x9)
li x10, 0x5fbf041cd82751c8
sd x10, 32(x9)
li x10, 0xe8a01eacf2807ff
sd x10, 40(x9)
li x10, 0xc7fa37b7c17f9206
sd x10, 48(x9)
li x10, 0x4d8b6ce54c8398f7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fleq.d x13, f17, f20
csrrs x15, fflags, x0
fence.i
cpop x17, x13
flt.d x13, f18, f19
csrrs x14, fflags, x0
cpop x19, x17
fcvt.d.w f19, x14
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x16, x17, x16
sh2add x16, x16, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
min x15, x20, x18
li x10, 2415919069
fsd f16, 4(x10)
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x15
c.srli x14, 63
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rdn
csrrs x18, fflags, x0
c.addiw x17, -11
li x12, 2415919051
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x16, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x19
divw x18, x20, x16
li x8, 2415919060
sw x15, 8(x8)
fence.i
fnmsub.d f19, f16, f15, f17, dyn
csrrs x13, fflags, x0
li x11, 2415919056
amomax.d.aqrl x18, x15, (x11)
sltu x14, x19, x15
sll x14, x17, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x18, 8
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x15
li x12, 2415919060
c.sw x14, 8(x12)
sub x18, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rne
csrrs x19, fflags, x0
li x9, 2415919049
sh x17, 1(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x15, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x19, 30
flt.s x18, f17, f14
csrrs x17, fflags, x0
fcvt.lu.d x13, f18, rmm
csrrs x17, fflags, x0
bclri x17, x13, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iow, i
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x17, x19, -854
lui x18, 126976
csrrsi x19, mtval2, 5
li x10, 2415919044
amominu.d.aqrl x19, x13, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x17
fence orw, or
clz x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f15, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x16, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 45
sh1add x17, x20, x20
addiw x14, x19, 1103
fround.d f20, f17, dyn
csrrs x19, fflags, x0
fmaxm.s f20, f14, f16
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 43
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
sltu x17, x19, x14
c.xor x14, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x14, 10
slt x15, x18, x17
fsgnjn.d f20, f16, f18
csrrs x17, fflags, x0
fsgnj.d f20, f17, f14
csrrs x17, fflags, x0
li x11, 2415919047
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x17, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x17, x15
rem x14, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x20, -1805
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x10)
csrrs x16, fflags, x0
add x16, x14, x16
bext x15, x15, x13
c.slli x17, 13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x16, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x20, x20, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x20, x13
ori x20, x19, -305
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rmm
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
sltiu x14, x19, -436
sh2add.uw x18, x13, x16
li x8, 2415919063
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x14, (x8)
feq.d x17, f13, f20
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x20, 11
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x18
csrrci x20, dscratch0, 26
li x10, 2415919032
amoadd.w.rl x18, x17, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
rem x19, x19, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x15
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x14, x15
fmul.d f18, f15, f15, rmm
csrrs x17, fflags, x0
li x10, 2415919032
lbu x14, 7(x10)
fdiv.d f13, f18, f15, rmm
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x20, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 40
li x18, 2525547248708862568
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, dpc, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 7
c.srli x15, 30
li x11, 2415919034
amoor.d.aq x14, x17, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x20, f16, f16
csrrs x16, fflags, x0
bseti x15, x19, 30
fmadd.s f13, f16, f19, f15, rne
csrrs x16, fflags, x0
mulhu x20, x13, x19
fcvt.s.w f14, x15, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x16, x19, x19
froundnx.s f19, f20, rmm
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x20, x19
fence.tso
sh2add x15, x15, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x13
fence.i
subw x15, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x17, (x10)
srl x14, x14, x19
c.nop
fsgnjx.s f18, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f19, f14, f15, rtz
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
addw x19, x18, x13
li x8, 2415919056
c.ld x13, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x17, f20, f16
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x16, -271
bext x18, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
max x16, x19, x18
sh3add x17, x13, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x17, x18
li x12, 2415919066
flw f17, 16(x12)
csrrs x18, fflags, x0
li x12, 2415919036
amoswap.d.aq x16, x15, (x12)
sh1add.uw x19, x13, x18
mulw x20, x17, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x9, 2415919072
c.ld x13, 16(x9)
fcvt.l.s x18, f19, rmm
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x19, x18, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x17
bexti x20, x13, 9
minu x14, x13, x16
bseti x18, x20, 58
li x14, 8863640884627767402
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x13
fcvt.s.w f16, x19, rdn
csrrs x16, fflags, x0
li x12, 2415919068
ld x16, 15(x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -24
rem x14, x16, x13
fmaxm.s f18, f20, f16
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x16
fadd.d f17, f18, f15, rne
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
c.srai x14, 46
fleq.s x16, f17, f14
csrrs x13, fflags, x0
li x9, 2415919057
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x18, (x9)
minu x16, x19, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x15, x19, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x20, x20
li x9, 2415919041
amoswap.w.rl x18, x18, (x9)
li x12, 2415919043
amomaxu.d.aqrl x15, x20, (x12)
li x9, 2415919070
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x16, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x13, x17, -1840
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f20, f15, rdn
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x20
divw x17, x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x13, fflags, x0
ctzw x19, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x11)
sltu x17, x19, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 9
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 8(x8)
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x13, x20, 1160
remw x15, x20, x15
fnmsub.d f16, f20, f18, f18, rne
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x18, (x12)
li x9, 2415919071
amomax.d.rl x17, x20, (x9)
li x11, 2415919061
fsw f16, 15(x11)
csrrs x19, fflags, x0
fmin.d f15, f14, f18
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x19, x19, x20
fcvt.s.w f15, x18, rup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 18
fsqrt.d f20, f18, rne
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
fence.tso
fdiv.d f20, f14, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x19, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rtz
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
subw x17, x20, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x9, 2415919046
sd x13, 1(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -9
remw x13, x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x14, fflags, x0
clzw x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919049
flw f14, 10(x9)
csrrs x17, fflags, x0
fence.i
c.addiw x18, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
li x9, 2415919050
amoand.d.aqrl x19, x19, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x19
slliw x20, x15, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x15, (x10)
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x15
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x11)
csrrs x20, fflags, x0
sraw x13, x15, x20
min x14, x14, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x18, x16
mulhu x17, x13, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x15, x20, 2
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x13, x13
froundnx.d f13, f14, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f16, x13
csrrs x20, fflags, x0
fcvt.s.lu f15, x18, rmm
csrrs x19, fflags, x0
fence.i
sllw x13, x14, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
srliw x20, x18, 8
li x9, 2415919064
amoadd.d x13, x13, (x9)
fround.s f16, f18, dyn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 31
fence.i
li x10, 2415919033
c.ld x13, 0(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 0(x12)
li x9, 2415919045
amoand.w.rl x15, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f15, f18, f15, rne
csrrs x19, fflags, x0
li x8, 2415919061
sb x20, 9(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 4
mulh x13, x18, x18
subw x17, x14, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x16, -928
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
c.slli x14, 54
li x11, 2415919048
sh x17, 11(x11)
c.ebreak
c.lui x15, 0xfffef
fsqrt.d f13, f16, dyn
csrrs x18, fflags, x0
li x2, 2415919044
c.swsp x16, 4(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x20, f17, f20
csrrs x13, fflags, x0
csrrci x18, dpc, 4
slliw x16, x19, 20
fmax.d f18, f17, f17
csrrs x13, fflags, x0
fsqrt.d f17, f15, rup
csrrs x19, fflags, x0
li x9, 2415919046
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x18, (x9)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 1(x10)
csrrs x20, fflags, x0
li x10, 2415919054
amoxor.w.aqrl x16, x13, (x10)
slti x19, x14, -447
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 11
sh1add.uw x16, x17, x18
fcvt.d.wu f17, x20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2173903528 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x18, (x10)
remuw x16, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x17, x14
fcvt.w.s x13, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 4(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x13, (x8)
li x11, 2415919067
amoswap.d.aqrl x17, x14, (x11)
sh3add x13, x14, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x18, x19
fence.tso
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 8(x12)
csrrs x18, fflags, x0
li x8, 2415919065
sb x17, 4(x8)
fsgnjx.s f16, f14, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x20, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
fsgnjn.d f18, f18, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x19
feq.d x18, f16, f17
csrrs x14, fflags, x0
rem x19, x17, x20
fcvt.s.lu f17, x18, rup
csrrs x14, fflags, x0
fsgnjx.s f19, f17, f17
csrrs x15, fflags, x0
fltq.s x17, f13, f17
csrrs x19, fflags, x0
li x10, 2415919071
amominu.d x15, x17, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
fsgnj.s f17, f14, f14
csrrs x14, fflags, x0
fmsub.s f15, f20, f17, f17, dyn
csrrs x15, fflags, x0
fmaxm.s f18, f17, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srli x14, x17, 40
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x17, 46
fltq.s x19, f15, f19
csrrs x15, fflags, x0
sext.b x14, x13
fmaxm.d f15, f19, f13
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x17
cpopw x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 1988
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x15, (x11)
fsgnjx.d f14, f16, f15
csrrs x16, fflags, x0
li x9, 2415919032
fsd f19, 11(x9)
csrrs x16, fflags, x0
li x2, 2415919032
c.ldsp x17, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x13, x13
fcvt.s.d f19, f13, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f13, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
sext.b x17, x15
fcvt.l.s x15, f16, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f14, f15, f15, rtz
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 4
fmaxm.d f17, f13, f13
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x15, x14, 1930
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x19, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919068
fsd f16, 11(x12)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x16, f20, f13
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x16, x19
feq.d x18, f17, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919065
fld f16, 15(x9)
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 449
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x20, x18, x16
fle.d x20, f16, f15
csrrs x13, fflags, x0
sh1add.uw x13, x16, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, -19
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x13, x14, -702
fcvt.lu.s x14, f18, rne
csrrs x13, fflags, x0
fmsub.s f15, f13, f20, f15, dyn
csrrs x13, fflags, x0
andi x13, x14, 915
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x19, (x8)
fmax.s f19, f16, f16
csrrs x14, fflags, x0
c.lui x16, 0xd
c.li x15, 4
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x20
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 10(x9)
c.srai x14, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f16, x16
csrrs x18, fflags, x0
srai x20, x18, 20
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x19, x16, 688
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 2(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x17
fmaxm.d f17, f14, f17
csrrs x19, fflags, x0
c.mv x15, x19
sh2add.uw x20, x20, x17
fcvt.d.wu f17, x13
csrrs x16, fflags, x0
srl x20, x16, x16
fcvt.d.l f14, x14, rne
csrrs x18, fflags, x0
fnmadd.d f14, f15, f18, f15, dyn
csrrs x16, fflags, x0
fleq.s x14, f14, f13
csrrs x20, fflags, x0
li x12, 2415919056
amomin.d.aq x15, x13, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x16, x17, (x10)
sext.b x19, x13
mulw x18, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x18, x18, -2033
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x14, x16, -2017
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 16(x9)
fltq.s x16, f13, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919052
sw x15, 4(x10)
fence i, iw
fclass.s x19, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f13, f20, rtz
csrrs x18, fflags, x0
sext.h x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rne
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x20
fli.d f16, 4.0
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -17
c.sub x15, x15
fcvt.lu.d x17, f18, rmm
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 9
fmin.s f13, f20, f14
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x15
c.li x19, 29
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x16, 9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x17, (x11)
fcvt.wu.d x19, f17, rtz
csrrs x19, fflags, x0
fence.i
fcvt.lu.s x13, f16, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919066
amoand.w.aqrl x20, x19, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x14, (x12)
li x11, 2415919032
li x16, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x14, (x11)
fence.i
li x11, 2415919063
lbu x18, 11(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 25
fmaxm.s f16, f19, f19
csrrs x18, fflags, x0
fleq.s x19, f13, f15
csrrs x19, fflags, x0
c.li x14, -5
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpop x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 5(x10)
c.addi x17, 31
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 1
lui x18, 212992
c.xor x14, x15
maxu x17, x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
max x19, x15, x15
fmul.d f19, f14, f15, dyn
csrrs x18, fflags, x0
fnmadd.s f17, f13, f16, f16, rmm
csrrs x19, fflags, x0
froundnx.d f18, f16, rne
csrrs x13, fflags, x0
slt x15, x14, x17
fsgnj.d f16, f17, f13
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 9(x12)
fdiv.d f20, f17, f20, rmm
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 21
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
max x17, x16, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 15(x10)
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x19, x20, 0
li x9, 2415919064
ld x16, 3(x9)
fcvt.l.d x17, f18, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f20, x15, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, 24
csrrwi x18, mtval, 0
li x11, 2415919064
amominu.w x16, x15, (x11)
c.or x15, x13
fcvt.s.l f16, x18, rne
csrrs x20, fflags, x0
fmv.w.x f15, x15
csrrs x13, fflags, x0
li x11, 2415919053
amomin.d.aqrl x16, x20, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x19
li x11, 2415919034
amoadd.d.aq x17, x18, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f20, f14, f18, f13, dyn
csrrs x20, fflags, x0
fli.d f18, 1.0
csrrs x19, fflags, x0
fnmsub.d f13, f14, f16, f19, rmm
csrrs x18, fflags, x0
fsub.s f16, f18, f18, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f18, f13, f14, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x19, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 21
srlw x14, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x14, x14, -189
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rdn
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, 23
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x18, x16, 800
mulw x15, x20, x13
li x2, 2415919071
c.ldsp x14, 8(sp)
fsgnjn.s f14, f18, f15
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 5(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x17, (x9)
sext.h x16, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 15(x9)
csrrs x15, fflags, x0
fleq.s x14, f14, f19
csrrs x18, fflags, x0
sub x19, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x19, x13
mulhsu x14, x18, x14
fcvt.lu.d x16, f19, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 8(x10)
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 13(x10)
srli x15, x19, 3
fmv.x.w x20, f20
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 22
li x18, 7916555840096901089
csrrs x19, cycle, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f16, f14, f14
csrrs x19, fflags, x0
sh2add.uw x16, x17, x16
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x13, x14
c.li x19, 8
binvi x13, x20, 25
fence.i
csrrwi x13, mtval2, 2
slti x16, x14, 1856
fmv.x.d x14, f17
csrrs x18, fflags, x0
divuw x18, x14, x14
fmaxm.d f14, f14, f16
csrrs x15, fflags, x0
fsgnjx.s f16, f16, f13
csrrs x16, fflags, x0
li x8, 2415919033
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x20, (x8)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 11(x12)
li x8, 2415919048
amomax.w.aqrl x20, x18, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x19, x16, 1664
li x8, 2415919057
amoswap.w.aq x16, x14, (x8)
fmaxm.d f14, f17, f14
csrrs x15, fflags, x0
sext.h x14, x18
c.sub x14, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x15, f14, f16
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 3
bexti x16, x17, 3
fmv.w.x f19, x18
csrrs x15, fflags, x0
min x17, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x14, x19
fmv.d.x f16, x19
csrrs x18, fflags, x0
remuw x13, x13, x14
froundnx.d f19, f20, dyn
csrrs x20, fflags, x0
fround.s f17, f19, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x20
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x16, x14
bexti x18, x15, 33
fdiv.d f17, f20, f19, dyn
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x14
srlw x16, x15, x13
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 10(x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
minu x19, x16, x18
li x9, 2415919041
lw x13, 9(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x14, x20, x17
zext.h x14, x14
li x9, 2415919064
sd x13, 11(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f13, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919060
amomax.d.aqrl x15, x13, (x11)
c.lui x18, 0xfffe0
feq.s x18, f15, f16
csrrs x20, fflags, x0
fmaxm.s f19, f13, f14
csrrs x18, fflags, x0
sext.h x19, x19
fence.i
srlw x17, x13, x17
fclass.s x18, f13
csrrs x16, fflags, x0
fmaxm.d f14, f13, f15
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x16, -1436
fadd.d f17, f14, f20, rmm
csrrs x13, fflags, x0
fmv.w.x f18, x15
csrrs x14, fflags, x0
fence.i
fround.d f19, f15, rdn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x15, x19
li x9, 2415919046
fld f15, 13(x9)
csrrs x17, fflags, x0
c.lui x15, 0xfffec
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f15, f14, f16, rdn
csrrs x13, fflags, x0
li x12, 2415919060
amoswap.w.rl x13, x13, (x12)
li x9, 2415919072
c.ld x13, 8(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
mulw x13, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x19, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x15, (x9)
fle.d x15, f18, f18
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x14, x16
fence.i
fmul.d f13, f16, f15, dyn
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x17, 1990
fcvtmod.w.d x13, f16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
bseti x15, x19, 54
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x17
c.lui x17, 0xf
fnmsub.s f19, f16, f14, f13, rup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x14, x19, x15
and x15, x14, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x13, x20
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x16, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x16, (x8)
froundnx.s f18, f20, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x13, x14, x13
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 1(x11)
sltu x18, x20, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x13, fflags, x0
bext x15, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919034
amoxor.d.aq x14, x16, (x9)
fence.i
fdiv.s f18, f17, f15, rup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x17, x13
li x8, 2415919071
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x14, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1505132063 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 982703006 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrci x13, dpc, 10
fround.s f18, f14, dyn
csrrs x17, fflags, x0
fnmadd.d f15, f13, f16, f18, rne
csrrs x13, fflags, x0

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