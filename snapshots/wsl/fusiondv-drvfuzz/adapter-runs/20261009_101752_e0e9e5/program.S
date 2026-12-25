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
li x13, 0x704d75aadfed8e2c
li x14, 0x636f08509c2a808c
li x15, 0x94517dc2258d4853
li x16, 0xaeafbabb740c0ba6
li x17, 0xa4450b05602dee99
li x18, 0xe616e4d756cf1d44
li x19, 0xa3771562d279af98
li x20, 0xf563bdcd85931379
li x8, 0x21d910f26e78a91
fmv.d.x f13, x8
li x8, 0xc685ed208c1f66d5
fmv.d.x f14, x8
li x8, 0x67ad5a58893c5ec1
fmv.d.x f15, x8
li x8, 0xffe4077fde71a266
fmv.d.x f16, x8
li x8, 0xfa482b5ee36aa4ff
fmv.d.x f17, x8
li x8, 0x310069a2cb04297a
fmv.d.x f18, x8
li x8, 0x63e05d80f3d9e6d1
fmv.d.x f19, x8
li x8, 0x84207f7d0000b4d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x698559fc9aed4787
sd x10, 0(x9)
li x10, 0xed1dbcb6d067530
sd x10, 8(x9)
li x10, 0x53ae3df5bab6898
sd x10, 16(x9)
li x10, 0x65d131a1cf842d59
sd x10, 24(x9)
li x10, 0x1d20918e79e908bf
sd x10, 32(x9)
li x10, 0x319e63d6c2b09374
sd x10, 40(x9)
li x10, 0x414e145cbf29e53e
sd x10, 48(x9)
li x10, 0x1b3e824074656479
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x20, fflags, x0
fle.s x17, f19, f13
csrrs x15, fflags, x0
ctz x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x13, fflags, x0
rem x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x19, f14, f14
csrrs x14, fflags, x0
fminm.d f18, f14, f18
csrrs x17, fflags, x0
divu x16, x20, x13
c.li x19, -13
c.lui x20, 0xfffec
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 1(x10)
fence.i
fle.s x15, f15, f18
csrrs x14, fflags, x0
addiw x17, x19, 1285
fmin.s f13, f20, f13
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f15, f19, f20, dyn
csrrs x13, fflags, x0
feq.s x18, f16, f17
csrrs x19, fflags, x0
maxu x16, x15, x15
mul x14, x15, x13
fle.d x16, f13, f18
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x19, 1032192
li x10, 2415919048
amoadd.w.aqrl x15, x15, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2415919049
lwu x14, 9(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x13, (x8)
li x2, 2415919041
c.ldsp x19, 8(sp)
fsgnjx.s f14, f13, f15
csrrs x16, fflags, x0
fence.i
li x15, 4171097198368108498
csrrw x14, mscratch, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x12, 2415919061
lw x17, 3(x12)
orc.b x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x16
fle.d x14, f13, f13
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 14(x11)
fli.s f15, 3.0
csrrs x19, fflags, x0
sh3add.uw x20, x13, x19
sh2add x14, x17, x18
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
ctzw x19, x17
sub x13, x17, x14
zext.h x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh1add x16, x18, x17
fcvt.s.wu f19, x15, rtz
csrrs x19, fflags, x0
fcvt.w.s x20, f16, rmm
csrrs x17, fflags, x0
c.subw x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x15, 36
fminm.s f18, f17, f17
csrrs x16, fflags, x0
cpopw x18, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 27
li x10, 2415919035
c.sd x14, 16(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x15, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x16, x14, x15
fdiv.s f15, f14, f17, rup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 53
c.li x16, 13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919061
sb x13, 13(x8)
c.li x20, -22
sh3add.uw x19, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x17, x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 33
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 11(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.addiw x14, -13
xor x20, x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rup
csrrs x19, fflags, x0
fcvtmod.w.d x14, f19, rtz
csrrs x18, fflags, x0
li x12, 2415919055
c.lw x13, 4(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x20, x18, x20
fmsub.d f19, f20, f20, f19, rtz
csrrs x20, fflags, x0
li x8, 2415919050
amoand.w.aqrl x16, x15, (x8)
fsgnj.d f18, f20, f19
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f13, x16, dyn
csrrs x14, fflags, x0
fround.d f16, f20, dyn
csrrs x18, fflags, x0
zext.h x13, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x15, x20
c.li x14, -2
or x19, x16, x13
fsgnjx.s f13, f19, f20
csrrs x18, fflags, x0
fnmsub.s f19, f17, f16, f20, rup
csrrs x17, fflags, x0
fmaxm.d f13, f20, f15
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919069
amoadd.w x17, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x17, x18, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x18
li x12, 2415919052
amominu.w.rl x16, x16, (x12)
add x18, x14, x17
fcvt.s.w f14, x15, rdn
csrrs x14, fflags, x0
c.subw x13, x13
li x10, 2415919059
lbu x14, 13(x10)
ori x16, x18, -2032
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 10(x10)
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x13
mulw x14, x18, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x18, 241664
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x18, x18, x19
sh2add.uw x13, x16, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
fcvt.d.w f14, x18
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x10)
fence.i
li x9, 2415919060
sw x13, 6(x9)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 6(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x13, f14, f14
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x17, (x10)
fnmadd.d f20, f16, f18, f17, dyn
csrrs x20, fflags, x0
li x17, 1074280788
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, dcsr, x17
flt.d x15, f15, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x20, f15, rdn
csrrs x15, fflags, x0
li x9, 2415919049
sw x19, 14(x9)
fsub.s f14, f14, f16, dyn
csrrs x14, fflags, x0
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rdn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 26
li x12, 2415919062
amominu.w x20, x17, (x12)
mulhsu x14, x13, x13
li x10, 2415919059
li x15, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x20, (x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 14(x11)
addi x15, x19, -1357
li x10, 2415919041
amoand.w.aq x15, x15, (x10)
ctzw x13, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x14, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x17, fflags, x0
ctz x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 41
fminm.d f13, f13, f14
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x15, x15, 10
divuw x17, x14, x13
li x11, 2415919068
amoand.d.aq x18, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919045
c.ld x13, 8(x8)
binvi x20, x17, 61
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3466756367 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2259762816 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x17, x17
fminm.d f19, f20, f16
csrrs x20, fflags, x0
li x2, 2415919033
c.swsp x15, 0(sp)
add.uw x15, x18, x17
fcvt.d.l f20, x17, dyn
csrrs x14, fflags, x0
fsqrt.d f19, f20, rne
csrrs x13, fflags, x0
cpop x15, x19
fcvt.lu.d x16, f13, rtz
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 2415919038
amomaxu.d x13, x20, (x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x20
fmaxm.s f14, f16, f20
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x18, x20, x19
binvi x14, x14, 26
fence r, io
fround.d f14, f17, rdn
csrrs x17, fflags, x0
c.lui x19, 0xffff5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f13, f16, rdn
csrrs x14, fflags, x0
fsub.d f15, f17, f17, rup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919041
lbu x13, 10(x9)
c.and x15, x15
fcvt.d.lu f19, x14, dyn
csrrs x16, fflags, x0
or x13, x19, x16
c.mv x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x15, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 22
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 18
li x12, 2415919065
amomaxu.w.rl x14, x16, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x19
fclass.d x15, f19
csrrs x15, fflags, x0
sh2add.uw x14, x14, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x20, x13
c.srli x15, 61
fmadd.d f18, f19, f16, f16, rtz
csrrs x15, fflags, x0
fmsub.s f14, f13, f13, f15, dyn
csrrs x20, fflags, x0
li x8, 2415919037
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x14, (x8)
fmin.s f16, f17, f20
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 6(x12)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 11(x9)
csrrs x20, fflags, x0
li x13, -4211324312802514586
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x13
bset x15, x16, x17
li x11, 2415919054
amomaxu.w.rl x13, x20, (x11)
subw x20, x19, x15
bext x17, x15, x19
li x10, 2415919068
c.ld x14, 16(x10)
fmin.s f15, f14, f17
csrrs x15, fflags, x0
c.li x14, 29
fsgnj.d f14, f19, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x15, x19, x20
fltq.s x19, f20, f13
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 11
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
fcvt.lu.s x15, f19, dyn
csrrs x18, fflags, x0
li x8, 2415919053
flw f18, 16(x8)
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x11)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x10)
c.lui x19, 0xffff4
fence.i
c.lui x17, 0x11
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x16, fflags, x0
flt.s x19, f15, f14
csrrs x20, fflags, x0
c.li x16, -9
fli.d f18, 0.4375
csrrs x14, fflags, x0
cpop x18, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x20, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x15, x20
fleq.d x14, f20, f17
csrrs x20, fflags, x0
fmsub.d f19, f17, f17, f20, dyn
csrrs x14, fflags, x0
addiw x14, x20, -1976
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x14, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919054
amomax.w.rl x19, x15, (x10)
fround.d f13, f17, rup
csrrs x20, fflags, x0
fli.d f20, 0.875
csrrs x20, fflags, x0
fsgnj.s f14, f13, f13
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fsqrt.d f17, f19, rne
csrrs x14, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x17
c.srai x14, 12
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x16, (x10)
ori x14, x18, 1451
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 44
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 9(x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x14, x15
bexti x19, x14, 29
c.ebreak
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x20, x17
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x9)
sltiu x14, x19, 875
fminm.d f16, f13, f14
csrrs x15, fflags, x0
li x8, 2415919063
c.ld x14, 0(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 57
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x20
fsgnjx.s f16, f20, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x14, (x11)
fminm.d f14, f17, f18
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x19
fence r, r
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 6(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 9(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x17, fflags, x0
fcvt.d.wu f18, x18
csrrs x15, fflags, x0
lui x14, 81920
rem x19, x15, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x2, 2415919072
c.sdsp x20, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
fnmsub.s f20, f15, f13, f18, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x9)
fsgnjx.d f13, f18, f18
csrrs x16, fflags, x0
addw x17, x18, x15
c.ebreak
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x19, (x11)
fcvt.w.s x17, f17, rne
csrrs x18, fflags, x0
li x18, -3823718926428328678
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, mscratch, x18
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 2(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x18, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x13, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x18, 745
li x8, 2415919071
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x16, (x8)
max x15, x15, x19
bclr x16, x15, x16
li x8, 2415919070
fsw f16, 9(x8)
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
c.li x14, 17
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x14, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x16, (x10)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 16(x9)
fcvt.d.w f17, x13
csrrs x13, fflags, x0
fminm.d f16, f15, f14
csrrs x19, fflags, x0
fence.i
ctzw x13, x20
and x15, x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
fence.i
li x10, 2415919070
fsw f16, 15(x10)
csrrs x14, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
orc.b x18, x15
fsgnjn.s f13, f16, f19
csrrs x16, fflags, x0
fmaxm.s f13, f13, f17
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
c.nop
add.uw x16, x19, x16
andi x18, x15, -1418
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
binv x15, x13, x13
fsgnj.d f18, f19, f17
csrrs x13, fflags, x0
srli x16, x19, 35
fminm.s f13, f17, f14
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -366
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919045
fsd f17, 7(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
max x13, x17, x13
fence.i
fminm.s f18, f19, f15
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x18
li x9, 2415919070
amoand.d.aqrl x16, x14, (x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x8)
fcvt.d.w f20, x14
csrrs x15, fflags, x0
csrrsi x20, fcsr, 19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x15, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x15, (x12)
li x11, 2415919043
sw x16, 16(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
slti x15, x15, 707
fleq.d x15, f13, f17
csrrs x19, fflags, x0
li x11, 2415919056
amomin.w.aq x16, x15, (x11)
zext.h x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x14, x20
sltiu x14, x13, -1633
bclri x15, x15, 11
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x16
lui x15, 217088
flt.s x17, f13, f18
csrrs x16, fflags, x0
sub x18, x19, x20
fmul.d f20, f19, f14, rtz
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x18
fmin.s f13, f13, f13
csrrs x19, fflags, x0
fcvt.s.lu f20, x16, dyn
csrrs x17, fflags, x0
fmaxm.s f17, f17, f13
csrrs x13, fflags, x0
fcvt.w.s x17, f18, rne
csrrs x20, fflags, x0
fcvt.l.d x19, f19, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x17, x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x18
fmul.d f20, f13, f18, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.b x16, x18
li x9, 2415919069
flw f20, 2(x9)
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x10, 2415919049
amoxor.d x13, x16, (x10)
fmadd.s f17, f15, f17, f17, dyn
csrrs x18, fflags, x0
fence.i
li x12, 2415919039
amomaxu.w x18, x16, (x12)
fsqrt.s f17, f13, rmm
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fminm.s f20, f18, f20
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x9)
csrrs x15, fflags, x0
li x2, 2415919065
c.ldsp x15, 16(sp)
c.addiw x19, -14
li x10, 2415919038
amoor.w.rl x15, x14, (x10)
rem x16, x13, x15
li x11, 2415919055
amomaxu.d x15, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bext x15, x17, x18
li x10, 2415919053
amomaxu.d x16, x16, (x10)
li x11, 2415919066
ld x18, 5(x11)
li x8, 2415919034
c.sd x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919060
sd x16, 4(x12)
fence.i
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1477
fcvt.l.s x15, f17, rtz
csrrs x18, fflags, x0
fcvt.s.w f16, x18, rmm
csrrs x13, fflags, x0
li x11, 2415919043
lbu x14, 4(x11)
li x9, 2415919050
amoadd.d.aqrl x17, x17, (x9)
orc.b x13, x14
li x10, 2415919052
flw f15, 5(x10)
csrrs x17, fflags, x0
fleq.d x14, f16, f13
csrrs x15, fflags, x0
orc.b x20, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
fsgnjx.s f19, f15, f19
csrrs x16, fflags, x0
fmadd.d f14, f19, f18, f18, rup
csrrs x16, fflags, x0
xor x20, x17, x14
fround.d f17, f17, rne
csrrs x18, fflags, x0
fcvt.d.l f18, x18, rdn
csrrs x14, fflags, x0
sh3add.uw x19, x17, x16
mulhsu x13, x19, x15
fmsub.s f16, f19, f20, f16, dyn
csrrs x13, fflags, x0
fcvt.d.w f15, x13
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x8)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x8)
sltiu x15, x17, 1267
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x17
fleq.s x19, f15, f20
csrrs x18, fflags, x0
or x19, x15, x17
li x12, 2415919041
amomin.d.aqrl x20, x19, (x12)
fcvt.s.wu f15, x19, rmm
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x8)
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x18, x15, 29
li x2, 2415919053
c.swsp x19, 12(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f14, f16, f14
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x19
li x9, 2415919058
fsw f17, 4(x9)
csrrs x13, fflags, x0
cpop x13, x20
mulh x13, x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 14
fsgnjn.s f13, f19, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919059
fsw f16, 15(x11)
csrrs x16, fflags, x0
sltu x14, x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fence.i
fmadd.s f14, f13, f15, f16, rdn
csrrs x14, fflags, x0
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f18, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919069
flw f17, 13(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x13, x19, x18
sraiw x18, x16, 10
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x20
ori x16, x13, 823
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -105
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x13, (x11)
fence.i
fence.tso
fsqrt.s f13, f16, dyn
csrrs x13, fflags, x0
slliw x20, x20, 21
li x8, 2415919069
amomin.w.aq x19, x19, (x8)
c.nop
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x14, -555
fltq.s x13, f20, f20
csrrs x16, fflags, x0
slli.uw x16, x13, 19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x16
slli x16, x18, 59
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x18, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x15
fence.i
fmin.d f17, f20, f14
csrrs x16, fflags, x0
li x11, 2415919042
lhu x17, 7(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x15
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x17
li x8, 2415919049
fsd f14, 4(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x14, f20, f18
csrrs x14, fflags, x0
li x11, 2415919062
amoand.w.aq x14, x19, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x8, 2415919072
lwu x17, 3(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 20
fnmadd.s f15, f14, f14, f19, dyn
csrrs x15, fflags, x0
fleq.s x16, f19, f19
csrrs x15, fflags, x0
sext.b x15, x16
fsgnjx.s f19, f18, f17
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x16
li x8, 2415919061
amomaxu.d.aqrl x18, x17, (x8)
li x10, 2415919067
amoxor.w.aqrl x19, x19, (x10)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 18
fmv.x.w x13, f17
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x13, 39
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x16, (x8)
flt.s x18, f19, f13
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x8, 2415919061
lhu x19, 5(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x19
maxu x15, x16, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
div x19, x16, x13
c.addi x14, 2
feq.d x14, f17, f17
csrrs x18, fflags, x0
fsgnjx.d f16, f18, f18
csrrs x13, fflags, x0
minu x20, x18, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x13, (x8)
li x9, 2415919033
c.lw x15, 0(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x20, 902
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x17, fflags, x0
fminm.s f20, f15, f20
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 16(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x16, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x14, (x10)
slliw x13, x15, 4
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 4(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x13
sh1add.uw x17, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x20, (x9)
sltu x20, x16, x17
fmaxm.s f15, f18, f20
csrrs x20, fflags, x0
li x11, 2415919032
amomax.w.aq x14, x18, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x14, fflags, x0
li x10, 2415919068
sh x19, 13(x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x14, x14
feq.d x16, f14, f14
csrrs x17, fflags, x0
sraiw x18, x20, 2
froundnx.d f14, f14, rtz
csrrs x20, fflags, x0
orc.b x16, x20
fcvt.l.s x14, f18, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x19
fnmadd.d f13, f14, f13, f14, dyn
csrrs x15, fflags, x0
c.srli x14, 51
c.addiw x14, -8
c.xor x13, x15
mulw x18, x18, x17
sltu x16, x15, x13
flt.d x15, f17, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x18
c.addiw x17, -6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x15
li x9, 2415919041
amoor.w.aq x18, x20, (x9)
fsgnj.s f15, f19, f19
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x20, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x15, x16, (x9)
c.ebreak
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
c.li x13, -17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, -1705
fcvt.d.lu f16, x20, rup
csrrs x15, fflags, x0
maxu x16, x18, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6135445741321001307 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8884239927499045809 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x15, x15
fnmadd.s f13, f15, f14, f16, rdn
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
maxu x14, x20, x14
fround.d f14, f19, dyn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x16, 45
lui x16, 958464
csrrsi x20, frm, 0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x19, x13, x16
cpop x13, x20
binv x17, x18, x15
c.mv x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7929393108134609348 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 602185534133127860 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x16
li x8, 2415919045
c.lw x15, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x14, f16, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
binv x19, x16, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x16, f13, rup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x19, (x10)
li x8, 2415919042
amoor.d.aqrl x20, x18, (x8)
binvi x20, x16, 18
fmaxm.s f16, f16, f19
csrrs x20, fflags, x0
li x12, 2415919032
amoadd.d.rl x20, x19, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 40
fcvt.s.w f19, x16, rtz
csrrs x13, fflags, x0
li x2, 2415919047
c.sdsp x17, 16(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x20, -991
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x14
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x11)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
and x15, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
ori x15, x13, 206
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1659
sh2add.uw x17, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 4(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x16
fence.i
li x12, 2415919037
sh x13, 6(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
fclass.s x18, f16
csrrs x16, fflags, x0
li x12, 2415919069
fsd f19, 7(x12)
csrrs x14, fflags, x0
minu x14, x15, x17
sh1add x17, x20, x15
li x9, 2415919065
ld x13, 5(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x15, x15, x20
divw x20, x19, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x19, (x9)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 9(x11)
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