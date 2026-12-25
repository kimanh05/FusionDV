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
li x13, 0xb182f887947829d1
li x14, 0x6d623566d06ffbab
li x15, 0xab419c7c95919e1c
li x16, 0x940092d3bf52ae7e
li x17, 0x3ace747bf950ea6f
li x18, 0x5bc4a3ce1f37ad88
li x19, 0x5dce43c5f63a62a
li x20, 0x6579f442fa709cbf
li x8, 0x6a7103501700b904
fmv.d.x f13, x8
li x8, 0xd33775973c9f5508
fmv.d.x f14, x8
li x8, 0x7a5d0e0a72d97bd0
fmv.d.x f15, x8
li x8, 0x6e89f736bdddb589
fmv.d.x f16, x8
li x8, 0x2b785413abfe5f77
fmv.d.x f17, x8
li x8, 0x55cab6272598f990
fmv.d.x f18, x8
li x8, 0xb6cf0d09bdcb6547
fmv.d.x f19, x8
li x8, 0x4234a7cbcbb20951
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfb81c6744657ac0d
sd x10, 0(x9)
li x10, 0xbf8a344c5c497515
sd x10, 8(x9)
li x10, 0x65bb659f360bfad5
sd x10, 16(x9)
li x10, 0x89add5521f4fdd3b
sd x10, 24(x9)
li x10, 0xc36eb94df493304a
sd x10, 32(x9)
li x10, 0x7b311170c0dd4b49
sd x10, 40(x9)
li x10, 0x68c25d80581d95dd
sd x10, 48(x9)
li x10, 0x18965ec259eddb37
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x20
fnmadd.s f17, f17, f13, f18, dyn
csrrs x16, fflags, x0
lui x20, 679936
fmadd.s f18, f13, f16, f15, rne
csrrs x15, fflags, x0
fround.d f13, f16, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f18, f13, f17, f13, rup
csrrs x17, fflags, x0
div x13, x15, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fence.tso
srli x19, x15, 15
ctzw x14, x19
li x10, 2415919043
lbu x13, 10(x10)
li x10, 2415919037
amomin.d.rl x18, x16, (x10)
feq.d x15, f13, f18
csrrs x20, fflags, x0
andi x20, x20, -1994
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 8
mulw x15, x20, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f17, x13
csrrs x20, fflags, x0
li x8, 2415919059
amoor.d x18, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f15, f17, f18
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x15, 28
li x10, 2415919065
amoadd.d x19, x14, (x10)
fcvt.l.d x15, f18, dyn
csrrs x20, fflags, x0
feq.s x15, f17, f14
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f18, f18, f20
csrrs x14, fflags, x0
sh1add x14, x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 28
li x10, 2415919070
flw f15, 4(x10)
csrrs x20, fflags, x0
max x15, x17, x16
fence ior, rw
sh1add x15, x20, x16
fli.d f16, nan
csrrs x16, fflags, x0
fence.i
fmaxm.s f19, f17, f15
csrrs x17, fflags, x0
froundnx.s f13, f17, rdn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x16, (x10)
sh3add.uw x14, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x17, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x16, x16, 1277
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 11
fcvt.s.lu f19, x13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x14, x17
fmaxm.d f16, f13, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 5067263021038165866 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f20, f15, f13
csrrs x16, fflags, x0
sraiw x16, x20, 20
mulhsu x13, x18, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x16, (x11)
mul x15, x16, x19
li x8, 2415919045
amoadd.w.rl x20, x18, (x8)
c.nop
fli.d f20, 0.75
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sub x19, x16, x14
fminm.s f13, f19, f13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1179291177 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1023526282 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
xori x14, x13, 1515
li x20, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 27
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x16, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x20, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 27
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 10
csrrci x16, time, 21
fcvt.s.w f20, x13, dyn
csrrs x17, fflags, x0
sltiu x13, x16, -788
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 1515
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f20, f14, f14
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 13
fclass.s x19, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x17, fflags, x0
flt.s x18, f13, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919044
c.sw x15, 0(x8)
li x8, 2415919072
amominu.d.aqrl x16, x14, (x8)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 1(x10)
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x20, x18, x16
bseti x19, x15, 41
sltiu x15, x15, 1103
fcvt.lu.d x16, f19, rtz
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -12
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x17, 1507
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x8)
subw x13, x13, x20
fmax.s f20, f14, f13
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x16
sll x15, x18, x20
srai x19, x19, 46
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1920601704 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2581371290 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f14, f18, f14, rmm
csrrs x20, fflags, x0
fround.s f17, f13, dyn
csrrs x19, fflags, x0
fdiv.d f14, f13, f13, rne
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 2(x10)
fence w, w
c.add x19, x14
fcvt.wu.d x14, f15, rtz
csrrs x16, fflags, x0
fcvt.wu.s x19, f17, rmm
csrrs x18, fflags, x0
fcvt.lu.s x19, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x16, (x12)
fmin.d f17, f19, f13
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -540397601519791100
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, dpc, x17
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 11(x10)
csrrs x17, fflags, x0
fence.i
fmin.s f18, f16, f19
csrrs x16, fflags, x0
li x8, 2415919047
sw x18, 9(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
addw x14, x19, x20
li x11, 2415919064
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x16, (x11)
ctzw x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f14, x15, dyn
csrrs x18, fflags, x0
zext.h x14, x14
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 6(x9)
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x17, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x18, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x19
flt.s x13, f16, f17
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
froundnx.d f20, f17, rdn
csrrs x18, fflags, x0
li x15, 1914527997104969289
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch0, x15
fence.i
li x2, 2415919045
c.lwsp x13, 16(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x17, x17
sh2add.uw x14, x18, x20
c.lui x19, 0x13
cpopw x16, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x18
li x8, 2415919043
sw x20, 0(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rne
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x13, x14
c.xor x15, x13
li x12, 2415919052
amomaxu.d x18, x16, (x12)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x18, x15
srliw x19, x19, 29
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x16, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 2
and x17, x19, x13
c.srai x14, 23
fsqrt.s f13, f20, dyn
csrrs x18, fflags, x0
fleq.d x14, f19, f18
csrrs x15, fflags, x0
fclass.d x14, f18
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x20, x15, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x18, (x12)
li x11, 2415919069
amoor.w.aq x17, x14, (x11)
fnmsub.s f20, f17, f13, f13, rmm
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 14(x12)
fmaxm.s f14, f18, f15
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x19, (x12)
ctz x15, x19
min x19, x17, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x20
sraiw x14, x13, 28
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x19
fcvt.w.d x20, f14, rne
csrrs x18, fflags, x0
li x10, 2415919038
lb x15, 9(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 37
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x19, (x9)
fnmadd.d f14, f19, f17, f18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f14, 3.0
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x19, -847
fsgnjx.s f17, f20, f18
csrrs x13, fflags, x0
c.addw x13, x13
li x2, 2415919049
c.sdsp x15, 16(sp)
fmul.d f13, f20, f20, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x17
fmsub.s f18, f16, f16, f19, rdn
csrrs x14, fflags, x0
fence.i
sll x13, x18, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x14, x17, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x13, x20
sra x14, x14, x18
sh2add.uw x16, x14, x17
fmsub.s f18, f17, f20, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919057
amomax.d.rl x20, x19, (x12)
fmv.w.x f18, x13
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1459
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, 587
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x16
li x8, 2415919049
amoadd.w x13, x13, (x8)
fcvtmod.w.d x19, f17, rtz
csrrs x19, fflags, x0
zext.h x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x18, x17, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
fmaxm.s f16, f13, f14
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x16, f18, f18
csrrs x13, fflags, x0
li x9, 2415919040
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x13, (x9)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x18, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 12(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 51
fcvt.d.wu f18, x20
csrrs x19, fflags, x0
fnmadd.d f16, f15, f19, f16, rdn
csrrs x15, fflags, x0
sext.h x15, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x13, fflags, x0
ctz x14, x20
cpopw x17, x20
fcvt.d.l f20, x14, rtz
csrrs x15, fflags, x0
bset x19, x15, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -145
fcvt.s.lu f14, x16, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
fence.tso
fltq.d x17, f17, f17
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x17
fnmsub.d f20, f19, f17, f15, dyn
csrrs x13, fflags, x0
c.xor x15, x15
addw x14, x14, x20
sh1add.uw x19, x17, x18
or x18, x18, x19
fnmsub.s f18, f14, f16, f20, dyn
csrrs x13, fflags, x0
sltiu x20, x18, 515
fdiv.s f13, f14, f16, rtz
csrrs x15, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x18
c.sub x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x14, f19, f19
csrrs x20, fflags, x0
slt x13, x14, x15
li x9, 2415919060
amomin.w.rl x19, x17, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f20, f18, f13
csrrs x15, fflags, x0
feq.s x19, f19, f17
csrrs x20, fflags, x0
fmaxm.s f16, f20, f17
csrrs x15, fflags, x0
fmsub.d f13, f16, f19, f20, dyn
csrrs x16, fflags, x0
fmax.s f16, f20, f20
csrrs x14, fflags, x0
fsqrt.s f18, f14, rdn
csrrs x20, fflags, x0
froundnx.d f16, f18, dyn
csrrs x13, fflags, x0
fence.tso
fsgnjn.s f14, f18, f18
csrrs x18, fflags, x0
sll x18, x17, x17
bclri x20, x20, 32
slliw x14, x15, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
mulhu x14, x15, x18
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 12(x10)
slli.uw x18, x16, 26
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
binv x15, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 0(x8)
csrrs x13, fflags, x0
fle.s x14, f15, f15
csrrs x13, fflags, x0
fmaxm.d f18, f18, f18
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x15, fflags, x0
divuw x18, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f15, f19, f18, rup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
fcvt.s.wu f18, x15, rup
csrrs x14, fflags, x0
bclri x18, x19, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 42
fltq.d x18, f13, f13
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.h x13, x14
fminm.s f18, f16, f14
csrrs x15, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x14, fflags, x0
c.andi x14, 13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x17, -1074
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x19, x17, -954
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 20
fsqrt.s f19, f14, dyn
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 2(x8)
csrrs x14, fflags, x0
sltu x19, x20, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x19
sext.b x16, x16
fnmsub.d f17, f15, f15, f16, rmm
csrrs x17, fflags, x0
li x9, 2415919040
flw f19, 0(x9)
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x18, x18
li x10, 2415919064
amoand.d.aq x19, x17, (x10)
binvi x15, x19, 13
bclr x19, x20, x19
zext.h x13, x17
c.lui x14, 0xb
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x19, x20, 6
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x16, x13, -1249
c.ebreak
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x14, (x9)
bexti x19, x14, 3
li x10, 2415919034
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x13, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x15, 15
fsgnjn.d f20, f19, f19
csrrs x19, fflags, x0
mulw x19, x16, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x19
c.sub x14, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 8(x11)
ctzw x18, x14
fcvt.s.lu f19, x18, dyn
csrrs x16, fflags, x0
srlw x14, x15, x15
c.lui x18, 0x12
zext.h x19, x16
fcvt.wu.d x14, f13, rtz
csrrs x15, fflags, x0
ctzw x16, x16
fmax.d f19, f17, f15
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 31
li x9, 2415919070
amomaxu.w.rl x13, x20, (x9)
li x12, 2415919063
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x20, (x12)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x13, x19, x19
fence.i
c.ebreak
flt.s x14, f17, f16
csrrs x15, fflags, x0
andi x19, x20, -1257
mulhsu x19, x20, x14
c.xor x15, x15
add x19, x20, x13
c.sub x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x16, (x8)
li x11, 2415919059
amoswap.d.rl x19, x13, (x11)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 16(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 36
fltq.d x19, f18, f20
csrrs x14, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x12, 2415919053
lwu x13, 13(x12)
fsub.s f15, f17, f15, rup
csrrs x17, fflags, x0
fround.d f13, f14, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slt x17, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x18, f15, rne
csrrs x13, fflags, x0
mulhu x17, x17, x20
li x9, 2415919036
c.sw x14, 0(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x15, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x19, x18
li x10, 2415919038
amomax.d x15, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x18, -59
fminm.s f14, f18, f19
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rdn
csrrs x20, fflags, x0
fle.s x15, f16, f18
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 5(x12)
c.srai x15, 37
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x9, 2415919068
c.lw x14, 0(x9)
li x9, 2415919035
amomax.w.aq x18, x13, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x20
fence.i
fcvt.d.s f20, f20
csrrs x17, fflags, x0
fdiv.d f18, f19, f18, dyn
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x18, 1180
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.d f14, f17, dyn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x15, x14, -1053
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x15, 2014
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x19
mulhu x18, x16, x14
fli.d f20, 128.0
csrrs x18, fflags, x0
lui x20, 167936
li x9, 2415919066
amominu.d x15, x14, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x14, fflags, x0
fsgnjx.s f16, f14, f13
csrrs x19, fflags, x0
li x10, 2415919052
amomaxu.d x14, x18, (x10)
li x9, 2415919065
fld f20, 10(x9)
csrrs x19, fflags, x0
li x10, 2415919054
amoand.d x14, x16, (x10)
froundnx.d f16, f20, dyn
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f13, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
mulh x20, x18, x16
fence.tso
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
fminm.d f14, f18, f15
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fli.s f15, 2.5
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
min x20, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x20
fmaxm.s f15, f13, f18
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, -15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x13
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 7(x12)
csrrs x15, fflags, x0
fcvt.l.d x18, f19, dyn
csrrs x15, fflags, x0
fence.i
divw x16, x20, x17
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x16
fsgnjn.s f20, f13, f13
csrrs x20, fflags, x0
fence or, r
sh2add.uw x18, x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 29
srlw x15, x16, x20
li x9, 2415919038
sd x17, 8(x9)
flt.d x18, f13, f17
csrrs x15, fflags, x0
fsub.s f15, f18, f17, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x18, -719
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x10)
fcvt.lu.d x20, f18, rup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x14
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x2, 2415919071
c.sdsp x17, 16(sp)
sub x19, x13, x17
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
sll x18, x13, x18
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 1(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x19, -482
bext x20, x18, x20
li x8, 2415919066
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x13, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x20, 1345
fence.i
fminm.d f18, f13, f13
csrrs x17, fflags, x0
fcvt.lu.d x19, f15, rne
csrrs x14, fflags, x0
fcvt.w.d x13, f13, rdn
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x18, fflags, x0
fdiv.d f15, f19, f15, rne
csrrs x15, fflags, x0
remu x19, x20, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919059
c.lw x14, 16(x11)
li x9, 2415919066
lb x15, 3(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rmm
csrrs x13, fflags, x0
fltq.s x19, f13, f13
csrrs x16, fflags, x0
subw x19, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x13, 1230
fmaxm.s f20, f19, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x14, x15, x18
c.li x17, -8
min x20, x19, x20
li x9, 2415919069
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x14, (x9)
li x12, 2415919034
amomaxu.d x13, x16, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -307
li x9, 2415919046
amoand.d x13, x19, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -3
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x8, 2415919049
amoxor.w.aq x14, x18, (x8)
slliw x15, x14, 2
fence.i
fcvt.s.wu f16, x14, dyn
csrrs x14, fflags, x0
fsub.d f16, f13, f14, rne
csrrs x18, fflags, x0
mulhu x19, x17, x19
divw x19, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x18, -6491502576641806380
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, time, x18
sh1add.uw x17, x17, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 26
li x9, 2415919060
lb x15, 3(x9)
li x2, 2415919061
c.ldsp x14, 0(sp)
fmul.d f17, f16, f15, dyn
csrrs x16, fflags, x0
li x11, 2415919055
fsd f20, 2(x11)
csrrs x19, fflags, x0
clzw x20, x14
fmaxm.s f13, f13, f19
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4729065071082536115 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -8584124458849476749 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x14
fcvt.s.w f18, x14, rup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x15, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 1482
li x8, 2415919036
amoadd.w x20, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f14, x19, dyn
csrrs x18, fflags, x0
andi x14, x20, 670
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fcvt.l.d x15, f20, rup
csrrs x15, fflags, x0
fsqrt.d f16, f15, dyn
csrrs x19, fflags, x0
ctzw x15, x16
c.addw x14, x14
fcvt.s.lu f14, x17, rne
csrrs x17, fflags, x0
csrrsi x18, mtval2, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f14, f17
csrrs x18, fflags, x0
li x11, 2415919061
fld f20, 6(x11)
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x13, x19
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x19, x14
li x12, 2415919068
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x19, (x12)
c.li x16, -17
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 27
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x18, x18
fsub.s f15, f15, f19, rup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x16
li x15, -953504851152148396
csrrw x13, instret, x15
min x18, x19, x19
froundnx.s f18, f20, rtz
csrrs x18, fflags, x0
xor x17, x16, x19
add x20, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x15, 56
fmv.d.x f17, x17
csrrs x18, fflags, x0
slt x13, x20, x20
fsub.s f14, f17, f16, dyn
csrrs x20, fflags, x0
csrrwi x16, dcsr, 25
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x19, fflags, x0
c.lui x13, 0x12
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x16, (x11)
c.srli x14, 19
sraiw x17, x13, 30
fcvt.w.s x14, f15, rne
csrrs x19, fflags, x0
and x20, x20, x17
fcvt.wu.d x17, f13, rdn
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919066
amoand.d.rl x18, x19, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x18, x17
li x9, 2415919033
amoor.w.aqrl x16, x19, (x9)
c.addi16sp sp, 16
c.or x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x14, (x8)
fmul.d f16, f14, f14, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x19
li x10, 2415919068
amomax.w x18, x16, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -12
fsub.d f19, f19, f13, rne
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x19
c.or x14, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x19, x19, 611
fnmadd.s f13, f17, f17, f14, rne
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x14, f19
csrrs x19, fflags, x0
fnmsub.s f17, f18, f16, f15, rup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x18, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
c.ebreak
or x19, x13, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rup
csrrs x13, fflags, x0
srli x15, x18, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919063
sh x19, 6(x9)
sh1add x18, x18, x19
fsgnjn.s f15, f17, f19
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x10)
ori x19, x19, -1714
li x12, 2415919048
amoadd.d.aq x14, x13, (x12)
c.andi x15, -23
fence.i
fsqrt.s f16, f15, dyn
csrrs x18, fflags, x0
slliw x14, x19, 11
c.nop
bexti x20, x16, 14
bclr x20, x17, x13
fnmsub.d f14, f20, f13, f14, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f15, f16, f17
csrrs x18, fflags, x0
sraiw x19, x14, 29
add.uw x17, x18, x20
fminm.d f19, f18, f14
csrrs x16, fflags, x0
sll x18, x19, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 53
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x15, x13
li x10, 2415919062
li x14, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x19, (x10)
fleq.d x19, f17, f20
csrrs x16, fflags, x0
slt x14, x17, x16
li x12, 2415919055
flw f20, 8(x12)
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f13, f17, f17, rup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
fsgnj.s f18, f15, f17
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x15, -1432
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x9)
csrrs x17, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f15, x15, dyn
csrrs x13, fflags, x0
addi x19, x19, -791
li x8, 2415919062
c.ld x15, 16(x8)
sltu x14, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x13, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rtz
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 10(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x15, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
sllw x15, x17, x19
froundnx.d f16, f15, rmm
csrrs x15, fflags, x0
li x9, 2415919034
sb x16, 0(x9)
fcvt.s.lu f18, x20, rdn
csrrs x15, fflags, x0
remw x14, x16, x16
li x11, 2415919034
amomin.w.aq x20, x19, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x13, (x11)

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