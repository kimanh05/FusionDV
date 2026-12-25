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
li x13, 0xc0b9907ec940feba
li x14, 0x796dce966ea6fa5
li x15, 0xf338d517251a91db
li x16, 0xb7dcd9bbf202de6a
li x17, 0x9e90bf3c92e5a496
li x18, 0x65f8d3b6c964aef
li x19, 0x5f606fde6aeac432
li x20, 0x667405c650976a2d
li x8, 0x8878cd5a99bd4737
fmv.d.x f13, x8
li x8, 0x2f42ba32bcb6ad2e
fmv.d.x f14, x8
li x8, 0x66296cc3430884e9
fmv.d.x f15, x8
li x8, 0xc1f6238c6542d9e6
fmv.d.x f16, x8
li x8, 0x5d4b3f362e51b057
fmv.d.x f17, x8
li x8, 0x8e3a57e51dd6002
fmv.d.x f18, x8
li x8, 0x8a0d9755487c272e
fmv.d.x f19, x8
li x8, 0xd75f04b83b27fe94
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x26d3e88a877d1427
sd x10, 0(x9)
li x10, 0xec9fab1367d309b0
sd x10, 8(x9)
li x10, 0xc698ee3c76c23870
sd x10, 16(x9)
li x10, 0x68792ecafcec329a
sd x10, 24(x9)
li x10, 0x96f027fa64baabbb
sd x10, 32(x9)
li x10, 0x4ae1d1b788df50b8
sd x10, 40(x9)
li x10, 0xb824de6deffb55b4
sd x10, 48(x9)
li x10, 0xb6499a4710619b10
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh1add.uw x20, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f13, f19
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x18
clz x13, x15
c.li x16, 25
fli.s f18, 1.0
csrrs x17, fflags, x0
fminm.s f15, f20, f18
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x17, x14
slt x15, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919063
ld x16, 4(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence i, ior
fround.d f19, f20, rne
csrrs x17, fflags, x0
fmv.w.x f19, x13
csrrs x16, fflags, x0
and x20, x18, x17
fltq.d x13, f17, f17
csrrs x18, fflags, x0
fadd.d f18, f13, f20, rtz
csrrs x14, fflags, x0
fminm.s f19, f17, f15
csrrs x15, fflags, x0
fmaxm.s f13, f20, f13
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 2(x10)
fminm.s f13, f17, f19
csrrs x14, fflags, x0
fsgnjx.s f20, f20, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rne
csrrs x15, fflags, x0
li x19, 147
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x19
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 13(x9)
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
or x15, x17, x14
mulhu x16, x18, x19
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x19
fmsub.s f19, f17, f17, f15, rtz
csrrs x19, fflags, x0
li x11, 2415919058
amomin.w.aq x16, x15, (x11)
fli.d f18, 32768.0
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x18, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x17, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 48
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x18, (x9)
fleq.d x16, f19, f20
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x20, x19
c.addi x18, 27
sh2add x15, x19, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x17, x14
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 15(x12)
li x10, 2415919058
amominu.w.aqrl x15, x17, (x10)
li x11, 2415919062
lhu x19, 4(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -316
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x13, (x8)
fclass.d x13, f15
csrrs x18, fflags, x0
lui x17, 413696
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 30
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 54
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x18
fcvt.w.d x17, f15, rdn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x13, 62
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x18, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.d.l f16, x16, rne
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x17, x16, 20
fsgnj.s f18, f20, f15
csrrs x13, fflags, x0
c.add x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f18, f17, f18, f18, rdn
csrrs x14, fflags, x0
li x9, 2415919033
lbu x13, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 8
sh1add x13, x19, x14
fminm.d f17, f17, f16
csrrs x13, fflags, x0
c.xor x14, x14
c.mv x16, x18
li x20, -6635887811154132282
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x20
fence.i
bclri x14, x16, 34
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x14, fflags, x0
max x16, x20, x17
li x9, 2415919048
amoxor.d.aqrl x14, x20, (x9)
or x16, x13, x18
div x17, x19, x19
li x9, 2415919060
amomax.d.aqrl x18, x16, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x20
fle.s x18, f20, f14
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 22
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 51
zext.h x15, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x18, (x12)
fmax.d f15, f17, f17
csrrs x13, fflags, x0
fli.s f13, 1.75
csrrs x18, fflags, x0
li x12, 2415919059
amoxor.w x18, x19, (x12)
fleq.d x15, f16, f20
csrrs x18, fflags, x0
flt.s x19, f15, f16
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 2(x10)
fli.s f13, 0.625
csrrs x13, fflags, x0
li x8, 2415919069
amomaxu.w.aq x18, x15, (x8)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 15(x11)
fmadd.d f17, f14, f14, f17, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 609097314 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3825166092 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x14, f19, f20
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
cpop x13, x19
fmax.s f14, f14, f17
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x18
add.uw x14, x18, x17
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x10)
c.addiw x17, -23
li x11, 2415919052
lb x15, 0(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
bext x19, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x19
min x13, x15, x16
fnmadd.s f15, f19, f20, f16, rne
csrrs x17, fflags, x0
li x20, 12
csrrs x19, fflags, x20
li x11, 2415919062
sw x18, 6(x11)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x12)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x20, x18, 1367
csrrsi x15, dscratch1, 26
fli.s f16, 8.0
csrrs x15, fflags, x0
and x15, x13, x13
bset x19, x13, x15
li x2, 2415919037
c.sdsp x18, 0(sp)
li x8, 2415919042
lbu x13, 7(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f14, f17, f14, f14, rne
csrrs x14, fflags, x0
fence.i
fence iow, ow
li x12, 2415919052
amomax.d.aqrl x13, x17, (x12)
flt.s x15, f17, f19
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3793849471 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2258156007 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
divw x20, x19, x18
divuw x20, x19, x18
lui x19, 524288
div x13, x20, x17
fltq.s x17, f16, f15
csrrs x14, fflags, x0
li x8, 2415919065
sb x13, 1(x8)
and x17, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x16, x14
c.or x14, x15
li x9, 2415919058
amominu.d x15, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
c.mv x14, x17
c.ebreak
li x10, 2415919071
lw x13, 13(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
fence iw, or
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x18, x13, x19
fminm.d f15, f16, f17
csrrs x13, fflags, x0
addi x20, x14, -1714
subw x13, x16, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x16
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x16
fcvt.wu.s x13, f16, rmm
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 4(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x20
fmaxm.d f14, f16, f18
csrrs x15, fflags, x0
fmul.s f16, f16, f19, rmm
csrrs x19, fflags, x0
c.addiw x18, -20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x18, (x12)
li x9, 2415919067
lh x20, 16(x9)
slli.uw x19, x20, 41
sh3add.uw x19, x13, x14
li x11, 2415919053
c.sw x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x18, x13
fmaxm.d f13, f16, f14
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x20, fflags, x0
li x9, 2415919038
sb x19, 7(x9)
fmax.d f18, f13, f13
csrrs x15, fflags, x0
divuw x18, x16, x17
froundnx.d f20, f19, rne
csrrs x14, fflags, x0
cpop x13, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x17
fcvt.d.w f14, x15
csrrs x14, fflags, x0
li x10, 2415919049
lhu x16, 3(x10)
fcvt.lu.d x17, f13, rup
csrrs x14, fflags, x0
fmaxm.d f17, f13, f13
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 3
li x11, 2415919071
amoxor.d x16, x14, (x11)
srliw x20, x15, 20
li x11, 2415919036
lwu x16, 2(x11)
li x10, 2415919051
amoor.d.aqrl x19, x16, (x10)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x14
fsgnjn.d f14, f14, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919044
amoxor.w x15, x18, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 8(x10)
c.addi x14, -16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919065
amomin.w.rl x13, x14, (x10)
fli.s f18, 0.25
csrrs x14, fflags, x0
fcvt.s.lu f17, x20, rtz
csrrs x19, fflags, x0
li x12, 2415919071
c.sw x13, 16(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
bext x17, x17, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x17
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 16(x9)
csrrs x14, fflags, x0
li x9, 2415919070
amoxor.w.aq x17, x20, (x9)
ori x17, x16, -458
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f17, 0.75
csrrs x18, fflags, x0
fmax.s f15, f18, f13
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x15
srl x17, x19, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x16, x20, x20
li x8, 2415919060
amomaxu.d.aqrl x16, x20, (x8)
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fsqrt.d f13, f20, rdn
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fsgnjx.s f16, f20, f14
csrrs x13, fflags, x0
li x10, 2415919061
sw x14, 3(x10)
froundnx.s f18, f17, dyn
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 15
li x10, 2415919071
lwu x13, 2(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x13, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x19, x19, x14
zext.h x20, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x13
li x8, 2415919064
amominu.d.rl x18, x16, (x8)
li x10, 2415919054
sw x15, 5(x10)
fcvt.wu.d x14, f13, rtz
csrrs x13, fflags, x0
c.addi16sp sp, 16
sext.h x14, x17
fmadd.s f17, f19, f17, f20, rup
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 3(x9)
csrrs x20, fflags, x0
fcvt.s.w f14, x15, dyn
csrrs x16, fflags, x0
sltu x20, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x14, f17, f18
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x14
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x13, (x12)
fence.i
fmadd.s f20, f15, f16, f18, rmm
csrrs x18, fflags, x0
bseti x14, x15, 39
fnmsub.d f20, f20, f16, f16, dyn
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x15, x16
fcvt.wu.d x16, f14, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x10)
fmadd.s f20, f13, f13, f20, dyn
csrrs x18, fflags, x0
fmax.s f13, f16, f18
csrrs x19, fflags, x0
remu x19, x17, x16
orc.b x18, x14
c.lui x14, 0xfffff
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x20, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x19, 24
fminm.s f20, f13, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f19, f16, f17
csrrs x18, fflags, x0
fence.i
c.li x18, -12
addw x20, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x13, f19, f16
csrrs x20, fflags, x0
fence r, orw
li x11, 2415919039
lw x15, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x9)
li x12, 2415919071
fsw f15, 4(x12)
csrrs x18, fflags, x0
li x12, 2415919041
amoor.d.aqrl x19, x19, (x12)
fcvt.lu.d x16, f14, rne
csrrs x17, fflags, x0
c.subw x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2415919068
lhu x17, 2(x8)
bset x19, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f14, x20
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x16, x15, 1185
li x11, 2415919044
amoor.d.aqrl x16, x19, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x15
li x12, 2415919034
amoxor.w.aq x15, x19, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x15, fflags, x0
li x15, 11
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x18, fflags, x15
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x12)
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x19, x15, x15
mulhu x20, x20, x20
fcvt.lu.d x13, f13, rdn
csrrs x20, fflags, x0
bexti x19, x17, 17
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x17, x15
remw x18, x15, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 10
cpop x19, x17
li x9, 2415919050
amoor.d.aq x18, x14, (x9)
li x10, 2415919041
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x13, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x13, (x10)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x8)
fmadd.s f18, f17, f19, f16, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
fli.s f19, 0.625
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x14
remu x18, x17, x16
fcvt.d.wu f20, x20
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 7
ori x18, x13, -278
fmaxm.d f13, f20, f15
csrrs x16, fflags, x0
divw x19, x14, x14
sltiu x18, x15, -625
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
fle.d x17, f20, f13
csrrs x18, fflags, x0
fcvt.d.w f14, x20
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 41
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919042
sh x15, 2(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
srli x18, x14, 26
fcvt.s.wu f17, x16, rmm
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919064
c.sd x14, 16(x11)
fcvt.l.d x20, f17, rup
csrrs x15, fflags, x0
srli x13, x13, 62
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
addiw x19, x16, 653
fltq.d x14, f16, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rmm
csrrs x16, fflags, x0
zext.h x19, x16
li x8, 2415919057
amominu.d.rl x14, x15, (x8)
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x20, x19
c.lui x17, 0xffffa
li x8, 2415919070
lh x15, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x14, f14, f13
csrrs x20, fflags, x0
fmadd.s f20, f15, f16, f20, rmm
csrrs x14, fflags, x0
csrrwi x18, dscratch0, 10
remw x15, x13, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x18, x17
fle.d x15, f15, f19
csrrs x18, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x14, x20, x16
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x19, x20
csrrci x20, frm, 9
zext.h x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919039
c.lw x14, 4(x9)
sub x13, x15, x14
li x11, 2415919045
amoadd.w.rl x15, x14, (x11)
clzw x19, x20
fcvt.s.wu f15, x15, dyn
csrrs x15, fflags, x0
fmv.x.w x19, f16
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1278498028999518924 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x18, x17, x13
xor x19, x13, x14
cpopw x15, x15
li x9, 2415919052
amoand.d.aq x15, x13, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
sh1add.uw x15, x16, x19
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
fence.i
rem x17, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x15, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
fmadd.d f19, f18, f17, f14, rmm
csrrs x16, fflags, x0
li x10, 2415919046
amoand.d x13, x15, (x10)
li x12, 2415919034
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x17, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
min x17, x16, x20
c.lui x17, 0x3
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x20, x13
xor x18, x20, x14
rem x19, x17, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 60
fmv.d.x f17, x16
csrrs x19, fflags, x0
c.mv x16, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
sraiw x16, x14, 15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x14, 61
add x14, x20, x16
c.li x17, 3
bexti x18, x19, 10
c.ebreak
li x12, 2415919061
lw x15, 10(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
or x18, x19, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x19, x14
srliw x17, x19, 11
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x19
feq.d x16, f17, f14
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x18, 35
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x13, x15, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x19
fence.i
fnmsub.s f14, f20, f17, f17, dyn
csrrs x13, fflags, x0
fence w, w
fmadd.d f15, f13, f15, f13, rtz
csrrs x13, fflags, x0
li x9, 2415919037
sb x15, 3(x9)
divw x17, x15, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 5
fence.i
bset x18, x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x20, (x10)
div x18, x20, x20
c.subw x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x19, f16, f18
csrrs x18, fflags, x0
fcvt.lu.s x14, f15, dyn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x18
c.and x14, x15
li x11, 2415919058
lw x13, 14(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 0(x10)
fminm.d f18, f16, f20
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x14
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 0(x11)
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
fclass.d x13, f18
csrrs x20, fflags, x0
c.slli x17, 60
sub x13, x16, x15
c.addi x18, -14
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 6(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
fcvt.d.l f20, x20, dyn
csrrs x13, fflags, x0
fsgnjn.d f14, f14, f18
csrrs x18, fflags, x0
sh2add.uw x15, x13, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x15, x20, x13
fmv.d.x f13, x15
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1886662538860046327
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch0, x14
fcvt.l.d x16, f14, dyn
csrrs x13, fflags, x0
slli.uw x15, x14, 31
c.nop
li x11, 2415919055
amomaxu.d x16, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -91
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f18, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f17, f18, f13
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
c.mv x16, x14
c.andi x15, -15
fmul.s f20, f15, f14, rmm
csrrs x16, fflags, x0
sext.h x20, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x18, fflags, x0
divuw x13, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2374324773626056 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4114818246918314948 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x16, -1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919054
amoxor.d.aqrl x16, x17, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x19, fflags, x0
fdiv.d f13, f14, f16, rdn
csrrs x17, fflags, x0
fleq.d x16, f20, f18
csrrs x13, fflags, x0
li x8, 2415919060
c.ld x13, 8(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x17
fcvt.d.lu f14, x19, rup
csrrs x16, fflags, x0
li x11, 2415919062
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x18, (x11)
fsub.d f16, f19, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 3(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x14
add.uw x20, x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x2, 2415919048
c.ldsp x13, 0(sp)
li x8, 2415919057
fld f18, 11(x8)
csrrs x16, fflags, x0
fminm.d f16, f19, f16
csrrs x13, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1668088783312895990 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x13, 21
max x16, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x19
sltu x18, x19, x18
sext.b x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f20, f15
csrrs x13, fflags, x0
li x10, 2415919052
amoor.w.rl x15, x17, (x10)
li x12, 2415919043
c.lw x14, 16(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 0(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 1
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x17, fflags, x0
fence.i
clzw x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x14, (x12)
sh2add.uw x20, x13, x17
fence.i
srai x13, x17, 5
fround.d f18, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
li x11, 2415919033
amoswap.w.aq x19, x19, (x11)
c.nop
fmv.x.w x16, f18
csrrs x19, fflags, x0
slliw x16, x19, 9
li x12, 2415919048
amominu.d.rl x20, x18, (x12)
fcvt.w.d x18, f14, rup
csrrs x17, fflags, x0
li x11, 2415919054
amoor.d x19, x14, (x11)
fmaxm.s f15, f19, f14
csrrs x17, fflags, x0
li x12, 2415919052
amoand.d.aq x15, x14, (x12)
fmv.w.x f19, x16
csrrs x18, fflags, x0
fcvt.d.l f15, x16, rdn
csrrs x17, fflags, x0
li x11, 2415919065
ld x13, 11(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919063
amoswap.d.aqrl x16, x18, (x9)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x17, x19
li x2, 2415919033
c.ldsp x16, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x17, fflags, x0
c.sub x14, x14
li x8, 2415919068
sd x16, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x13
fle.d x16, f19, f18
csrrs x17, fflags, x0
remuw x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 1433
binv x14, x13, x16
c.lui x17, 0xffff1
min x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.w f20, x16, rtz
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x18, x14
c.lui x20, 0xfffe9
bclr x20, x13, x13
c.mv x19, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x17
li x9, 2415919056
amomaxu.d x13, x14, (x9)
li x2, 2415919044
c.sdsp x14, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x10, 2415919037
amoor.d x19, x18, (x10)
fclass.s x17, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x15, (x10)
fmv.x.w x20, f17
csrrs x15, fflags, x0
c.addw x15, x15
csrrci x18, fflags, 19
andi x18, x20, -805
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f16, f19, f15, dyn
csrrs x13, fflags, x0
addiw x13, x20, 667
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x20
fsgnjx.s f15, f13, f17
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
fcvt.s.d f19, f20, dyn
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x20, fflags, x0
xori x18, x17, -1291
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, rne
csrrs x17, fflags, x0
li x12, 2415919064
amoand.d x13, x17, (x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f17, f19, f13, f18, rtz
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x15
div x17, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x20, f16, f20
csrrs x16, fflags, x0
fence iw, orw
li x12, 2415919052
amoadd.w.aq x18, x19, (x12)
fnmsub.d f16, f20, f19, f18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f15, f16
csrrs x18, fflags, x0
divu x20, x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x14, (x12)
li x8, 2415919046
c.ld x15, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x14, (x10)
srliw x14, x15, 13
li x12, 2415919057
lwu x17, 0(x12)
fltq.s x18, f13, f15
csrrs x18, fflags, x0
li x2, 2415919060
c.lwsp x16, 0(sp)
fdiv.d f15, f17, f17, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 27
fle.s x19, f20, f18
csrrs x15, fflags, x0
fcvt.d.l f18, x18, rdn
csrrs x13, fflags, x0
c.srli x15, 53
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x15, x17, 928
orc.b x19, x18
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x16, -603
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0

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