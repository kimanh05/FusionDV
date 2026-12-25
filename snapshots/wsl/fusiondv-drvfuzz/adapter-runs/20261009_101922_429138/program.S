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
li x13, 0x2a4ba7faca888899
li x14, 0x4c49a79b229b2fe7
li x15, 0x42810594620ef926
li x16, 0x3bc96a5b4b354e82
li x17, 0xf3e1aee74d2c96ed
li x18, 0xd00636540e65eaab
li x19, 0xfefdc1a9ff16df4b
li x20, 0x1f76ba41a033f544
li x8, 0x121d96c255c3e60f
fmv.d.x f13, x8
li x8, 0xfd46b2517560c5f6
fmv.d.x f14, x8
li x8, 0xe4af95e81ea8200a
fmv.d.x f15, x8
li x8, 0x9c15c401bc35893e
fmv.d.x f16, x8
li x8, 0xfaa582649dcfe018
fmv.d.x f17, x8
li x8, 0xb1f50786de1811c6
fmv.d.x f18, x8
li x8, 0xb79ed46ea16f4bfc
fmv.d.x f19, x8
li x8, 0xe5dd4f14ed38f4a5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5805fc06b5301e58
sd x10, 0(x9)
li x10, 0x12b31cb435740c7
sd x10, 8(x9)
li x10, 0x15a728feba203fda
sd x10, 16(x9)
li x10, 0xcbb7ea99e0352d87
sd x10, 24(x9)
li x10, 0xbea4e15f65f9a042
sd x10, 32(x9)
li x10, 0x7ac1e943d0da6982
sd x10, 40(x9)
li x10, 0xa90dc612a6684af4
sd x10, 48(x9)
li x10, 0x1ca3c38a64c3804f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
ctzw x15, x13
fnmadd.s f14, f17, f19, f19, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x13, x14
xori x19, x18, -336
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli x19, x13, 40
fmv.d.x f14, x20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919035
amoand.d x13, x15, (x12)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6799432015707861325 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2174763804520642920 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x19, f17, f14
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x18, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x20, -17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 31
div x14, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919059
amomaxu.d.aq x19, x20, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x13, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fmin.d f13, f18, f17
csrrs x15, fflags, x0
c.slli x13, 44
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x19
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 7(x11)
li x8, 2415919040
ld x20, 4(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
cpop x15, x16
li x11, 2415919050
c.lw x14, 0(x11)
fsgnjx.d f13, f14, f15
csrrs x18, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 13(x12)
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f17, f16, f17, f13, dyn
csrrs x19, fflags, x0
slli.uw x19, x16, 4
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x20, fflags, x0
fli.d f17, 8.0
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 38
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
srliw x13, x14, 13
li x10, 2415919039
li x20, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x20, (x10)
binv x18, x17, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
fmin.s f13, f14, f15
csrrs x15, fflags, x0
fence ow, iow
xori x15, x13, 1774
fmax.s f20, f14, f17
csrrs x19, fflags, x0
feq.s x20, f19, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sllw x14, x18, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x13, x19, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x16, (x12)
fnmsub.d f20, f15, f13, f17, dyn
csrrs x18, fflags, x0
fsgnjx.s f13, f17, f15
csrrs x13, fflags, x0
slt x17, x14, x15
fminm.d f13, f20, f14
csrrs x19, fflags, x0
c.subw x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x16, x17
li x12, 2415919071
c.sd x15, 0(x12)
sext.h x20, x19
ctz x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fminm.s f13, f17, f16
csrrs x20, fflags, x0
fmax.d f14, f13, f17
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x19, x14
srliw x13, x13, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f19, f15, dyn
csrrs x20, fflags, x0
fsgnjx.s f16, f15, f14
csrrs x17, fflags, x0
fsub.s f13, f15, f17, rup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rmm
csrrs x16, fflags, x0
fli.s f19, 128.0
csrrs x14, fflags, x0
slli x13, x16, 15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x19, x16, 23
fround.d f13, f17, rne
csrrs x15, fflags, x0
fli.s f13, 2.5
csrrs x15, fflags, x0
c.addw x15, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x17, x19, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add.uw x17, x16, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x18
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x10, 2415919063
ld x15, 9(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 40
feq.d x19, f19, f18
csrrs x17, fflags, x0
fcvt.lu.d x13, f15, dyn
csrrs x14, fflags, x0
li x9, 2415919063
amoxor.d x15, x19, (x9)
fsgnj.d f20, f17, f16
csrrs x15, fflags, x0
fence ir, orw
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f20, -1.0
csrrs x16, fflags, x0
feq.s x16, f18, f20
csrrs x20, fflags, x0
fsgnj.s f14, f17, f18
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x16, x16
li x12, 2415919063
ld x13, 1(x12)
fmin.d f14, f19, f14
csrrs x19, fflags, x0
fclass.s x20, f14
csrrs x20, fflags, x0
slliw x20, x16, 22
fleq.s x19, f20, f16
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 1(x9)
li x12, 2415919049
amoadd.w.aq x19, x16, (x12)
li x2, 2415919068
c.ldsp x20, 0(sp)
bclri x14, x15, 52
fmaxm.s f14, f20, f14
csrrs x14, fflags, x0
fmaxm.s f15, f17, f20
csrrs x14, fflags, x0
addi x14, x20, 1729
slt x14, x15, x19
divu x16, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x18, 5
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x17
li x9, 2415919064
amominu.w.rl x14, x13, (x9)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -11
li x11, 2415919057
sw x17, 10(x11)
c.srli x15, 43
li x10, 2415919043
lw x15, 8(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
fsgnj.d f19, f18, f20
csrrs x18, fflags, x0
fsub.d f20, f14, f18, rne
csrrs x15, fflags, x0
bext x18, x16, x14
li x11, 2415919046
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x13, dscratch0, 28
c.and x13, x14
fleq.s x18, f19, f19
csrrs x15, fflags, x0
li x12, 2415919042
c.sd x14, 16(x12)
sll x20, x16, x15
mulw x20, x19, x16
fence.i
bseti x14, x14, 10
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x13, x14, x13
fmsub.s f17, f15, f14, f13, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x17, x18, x15
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x15
fli.d f19, 8.0
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5736213389736193945 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6426438329183031765 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fcvt.d.l f18, x18, rdn
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x14, x14, (x12)
li x10, 2415919044
amomin.d.aqrl x16, x13, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 7
slli.uw x20, x14, 8
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rdn
csrrs x16, fflags, x0
ctzw x13, x17
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x20, x19
c.srai x13, 25
max x15, x19, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x19, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f17, f13, rne
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x19, (x9)
fcvt.d.wu f16, x18
csrrs x15, fflags, x0
sll x15, x19, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x14
max x13, x14, x19
li x11, 2415919041
amominu.w.rl x13, x19, (x11)
c.srai x15, 35
fcvt.l.s x19, f17, rup
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 1(x11)
fmv.d.x f19, x16
csrrs x13, fflags, x0
fcvt.lu.s x20, f16, dyn
csrrs x18, fflags, x0
clzw x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x16
bext x14, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f15, f14, f15
csrrs x16, fflags, x0
sh3add.uw x13, x19, x16
fmaxm.d f17, f16, f16
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x20, x15
li x12, 2415919064
amoswap.d.aqrl x15, x15, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
sh1add.uw x19, x16, x16
divuw x20, x14, x16
li x11, 2415919066
c.sd x14, 8(x11)
srl x18, x14, x14
csrrwi x15, frm, 10
fcvt.wu.d x16, f16, rne
csrrs x15, fflags, x0
fcvt.d.s f17, f18
csrrs x17, fflags, x0
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x12, 2415919072
flw f16, 4(x12)
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x19, x14
li x16, -2705297115147561860
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch0, x16
li x14, 1
csrrs x15, frm, x14
c.and x15, x15
sub x20, x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x13, x13, x20
remuw x16, x13, x20
li x2, 2415919069
c.lwsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f13, f20, f18
csrrs x18, fflags, x0
c.lui x20, 0x13
fdiv.d f16, f17, f13, rmm
csrrs x15, fflags, x0
srl x13, x17, x17
c.and x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x20, -1442
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x13, x13
fsgnjx.d f20, f18, f18
csrrs x17, fflags, x0
remw x16, x19, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x16, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x14, x14
fmv.x.w x13, f16
csrrs x17, fflags, x0
binvi x14, x15, 54
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f15, f20, f18
csrrs x15, fflags, x0
fence.tso
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x15, (x11)
fltq.s x17, f14, f13
csrrs x16, fflags, x0
mulh x17, x13, x17
fence.i
bclri x14, x17, 33
fnmadd.s f15, f14, f13, f13, rup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 13(x11)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x14
min x13, x20, x20
fli.s f16, 0.3125
csrrs x15, fflags, x0
fmadd.d f17, f16, f13, f13, dyn
csrrs x20, fflags, x0
sh2add x15, x15, x17
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x11)
slti x15, x18, -1774
mulhu x15, x13, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x19, 22
sra x16, x20, x19
fmsub.d f14, f20, f13, f20, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919041
flw f17, 8(x9)
csrrs x16, fflags, x0
li x11, 2415919063
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x14, (x11)
xori x14, x18, -1365
fcvt.d.wu f18, x19
csrrs x14, fflags, x0
fcvt.d.s f16, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
bext x18, x15, x17
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x10)
ctzw x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
li x10, 2415919045
fld f13, 4(x10)
csrrs x15, fflags, x0
fnmadd.s f13, f16, f17, f16, dyn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 14(x9)
csrrs x14, fflags, x0
remu x18, x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x13, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x13, (x9)
fmin.d f15, f13, f17
csrrs x16, fflags, x0
c.addw x14, x14
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x10)
fcvt.w.d x20, f14, rup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add.uw x14, x18, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x15, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x17, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x17
fmadd.s f20, f17, f14, f16, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919072
amoadd.w.aqrl x15, x14, (x8)
sra x16, x15, x15
fadd.s f14, f15, f17, rdn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 6
slti x19, x20, 1277
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 3(x12)
fmaxm.s f15, f13, f20
csrrs x19, fflags, x0
c.li x15, 9
fcvt.d.w f20, x14
csrrs x18, fflags, x0
li x9, 2415919067
amominu.d.aqrl x13, x14, (x9)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 8(x12)
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x19, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fcvt.s.lu f17, x14, rmm
csrrs x17, fflags, x0
li x2, 2415919039
c.sdsp x15, 8(sp)
add.uw x14, x20, x13
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 6(x9)
remw x18, x14, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fadd.s f18, f16, f16, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 51807992 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3079901345 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f19, f16, f16, rne
csrrs x18, fflags, x0
fsub.d f20, f17, f20, dyn
csrrs x19, fflags, x0
fmaxm.s f16, f16, f15
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
max x20, x16, x20
fdiv.s f14, f14, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919056
amoswap.w.rl x16, x14, (x8)
froundnx.s f17, f14, rne
csrrs x17, fflags, x0
sraw x14, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919040
amomin.w.aqrl x20, x14, (x8)
mulhsu x15, x14, x19
sh1add.uw x18, x15, x13
li x11, 2415919064
amoswap.d.aqrl x14, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f18, x19, dyn
csrrs x18, fflags, x0
fmin.s f13, f13, f13
csrrs x17, fflags, x0
fence.i
li x8, 2415919061
lw x17, 6(x8)
addw x17, x14, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x15, 13
fsgnjx.d f17, f19, f13
csrrs x14, fflags, x0
fminm.s f15, f20, f14
csrrs x14, fflags, x0
csrrwi x15, mscratch, 23
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x18, x14
li x11, 2415919042
c.sw x14, 12(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x17, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fence.i
maxu x14, x19, x17
fmsub.s f18, f13, f18, f20, dyn
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x15
fsgnj.d f14, f20, f19
csrrs x15, fflags, x0
li x11, 2415919042
amoxor.d.rl x16, x19, (x11)
c.nop
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x14, 14
fround.d f14, f15, dyn
csrrs x15, fflags, x0
li x12, 2415919047
lwu x20, 13(x12)
fence.i
fnmadd.s f14, f14, f20, f13, rdn
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rne
csrrs x17, fflags, x0
cpopw x17, x18
binvi x18, x13, 15
sra x20, x14, x18
c.subw x14, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x18, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x18, 0xfffea
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 4
rem x14, x13, x15
binvi x20, x16, 57
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 21
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 1458
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
fltq.d x19, f13, f20
csrrs x16, fflags, x0
li x8, 2415919072
sw x14, 12(x8)
fround.d f15, f13, rtz
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x19, (x9)
slli x20, x19, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919067
c.sdsp x19, 8(sp)
binv x13, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919043
amominu.w x20, x13, (x9)
cpopw x16, x18
fdiv.s f16, f17, f13, rne
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x14, (x9)
fleq.s x13, f19, f14
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
li x12, 2415919068
amoor.w.aqrl x17, x20, (x12)
fmaxm.d f14, f18, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 3680768032762784299
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x16
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x17, x14
mulh x14, x14, x18
srliw x18, x20, 6
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x19, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x14, x13
sh1add.uw x13, x15, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x18, 1482
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 7
c.ebreak
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 12(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919051
amoand.w.rl x15, x13, (x10)
div x13, x14, x18
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x20, x18, (x8)
fminm.d f18, f15, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x20, fflags, x0
li x12, 2415919064
c.ld x13, 16(x12)
slti x19, x18, 766
add x14, x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x18, x17, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x14
mulh x15, x13, x14
fcvt.d.w f19, x20
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
and x19, x17, x19
fmin.d f14, f18, f14
csrrs x18, fflags, x0
sext.h x19, x17
fsgnjn.d f16, f14, f20
csrrs x18, fflags, x0
fmv.x.d x14, f19
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpopw x16, x14
divuw x19, x13, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x15
li x12, 2415919049
fsd f13, 0(x12)
csrrs x20, fflags, x0
csrrwi x13, dpc, 13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x15, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x20
feq.s x20, f19, f19
csrrs x16, fflags, x0
li x12, 2415919036
lbu x20, 7(x12)
c.ebreak
srl x16, x16, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
subw x20, x16, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919062
sw x13, 15(x12)
lui x19, 987136
c.li x14, 30
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1977596233 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919042
lw x16, 16(x10)
li x8, 2415919047
lwu x14, 15(x8)
zext.h x14, x15
fsub.s f15, f20, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 6(x9)
c.or x13, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f15, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x19
mulh x20, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919047
sh x13, 3(x8)
lui x16, 884736
cpopw x20, x13
lui x20, 860160
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x19, x19
li x8, 2415919071
amomax.d.rl x17, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919064
c.ldsp x16, 0(sp)
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 21
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 11
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x17, (x11)
li x11, 2415919068
c.lw x13, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
fnmsub.s f16, f15, f15, f16, rne
csrrs x16, fflags, x0
sra x16, x15, x19
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 13(x9)
csrrs x16, fflags, x0
rem x18, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x18, x18, x16
fmax.d f19, f14, f20
csrrs x14, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 11
fcvt.wu.d x17, f14, rmm
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 11(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x20
fence ir, w
li x20, 1 # SDModel boundary_value: integer boundary operand
max x18, x20, x14
c.addiw x18, -7
li x19, -1 # SDModel boundary_value: integer boundary operand
bext x15, x19, x15
li x11, 2415919038
li x19, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x11)
add.uw x14, x13, x13
fsgnjx.s f16, f14, f20
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x14, x17, x17
fle.d x16, f16, f18
csrrs x15, fflags, x0
fsgnjx.s f16, f16, f18
csrrs x16, fflags, x0
li x11, 2415919061
li x17, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x16, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x16
max x14, x20, x16
fcvt.lu.s x13, f17, dyn
csrrs x20, fflags, x0
li x12, 2415919037
lw x17, 0(x12)
fltq.s x19, f15, f18
csrrs x20, fflags, x0
csrrwi x19, mcause, 21
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rne
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x17, fflags, x0
feq.d x13, f18, f15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x17, f14, rmm
csrrs x15, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x16
li x11, 2415919046
amoswap.w x17, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x13, x13, x17
c.and x14, x14
fadd.d f19, f16, f16, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
zext.h x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x16
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 6(x10)
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x11, 2415919036
amoxor.d.rl x17, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 22
li x12, 2415919051
amoand.d.rl x16, x13, (x12)
li x8, 2415919057
amomaxu.d.aq x17, x17, (x8)
li x11, 2415919066
amoadd.w.rl x19, x18, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x19, 10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 9(x9)
li x11, 2415919038
amomaxu.w.rl x13, x18, (x11)
fleq.d x18, f16, f18
csrrs x13, fflags, x0
fsqrt.d f19, f13, rne
csrrs x17, fflags, x0
fcvt.w.s x16, f18, rup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x16, (x9)
li x9, 2415919044
fsw f15, 4(x9)
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x20, x16, -768
or x15, x18, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x20, f16, f19
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 1
fcvt.d.wu f19, x18
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919068
fld f20, 9(x11)
csrrs x20, fflags, x0
ctz x17, x18
div x17, x19, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x18
li x11, 2415919058
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x13, x13
li x11, 2415919051
amomin.d.aq x14, x15, (x11)
c.slli x17, 32
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x13, x13
addiw x13, x13, 329
fadd.d f19, f13, f20, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2415919072
amoswap.d.aqrl x14, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f14, f19, f18, f13, rmm
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x17, x20
flt.s x19, f16, f17
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x13, x13
fcvt.s.d f15, f13, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f14, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919036
amoswap.w.rl x18, x19, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x14, (x9)
fcvt.s.w f17, x15, dyn
csrrs x20, fflags, x0
remu x17, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rdn
csrrs x18, fflags, x0
fence io, r
fnmadd.d f14, f14, f14, f19, rmm
csrrs x16, fflags, x0
fcvt.d.s f17, f16
csrrs x17, fflags, x0
mulh x20, x17, x15
li x8, 2415919071
sd x19, 12(x8)
li x11, 2415919041
lw x16, 9(x11)
fence.i
li x2, 2415919032
c.lwsp x16, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x13
fround.d f15, f19, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f20, f18, f14
csrrs x20, fflags, x0
sllw x18, x14, x16
fltq.d x17, f19, f14
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x14, (x9)
maxu x16, x20, x15
bseti x15, x18, 56
slt x17, x20, x14
li x10, 2415919033
amoor.d.aqrl x13, x19, (x10)
sll x14, x16, x16
sh1add x19, x17, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x15
fltq.s x20, f14, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x18, (x8)
fence.i
slliw x14, x19, 2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 0(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, -46
fsqrt.d f14, f19, rdn
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 8(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x2, 2415919038
c.lwsp x20, 4(sp)
li x9, 2415919058
amomaxu.d.aq x19, x19, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x19, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f20, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919040
lh x18, 13(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x15, 31
li x12, 2415919043
c.lw x13, 16(x12)
froundnx.s f16, f14, dyn
csrrs x14, fflags, x0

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