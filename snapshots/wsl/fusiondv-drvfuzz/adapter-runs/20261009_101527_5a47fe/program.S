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
li x13, 0xf558b4bb8ab6f34c
li x14, 0x152a7865c6194fd
li x15, 0x7417fe03d854e8be
li x16, 0xe7db204857090178
li x17, 0x1c6e7347b903951f
li x18, 0x90402ca07a893a94
li x19, 0xcc3613967cfaa910
li x20, 0xed2b262223ff3cbf
li x8, 0x67b820f0a1325b9c
fmv.d.x f13, x8
li x8, 0x685d0feda0ed24d8
fmv.d.x f14, x8
li x8, 0xa8ba03fb358bde23
fmv.d.x f15, x8
li x8, 0x13d58a64286b8686
fmv.d.x f16, x8
li x8, 0xd192da242757966e
fmv.d.x f17, x8
li x8, 0xdf92beb386957efa
fmv.d.x f18, x8
li x8, 0x2c28dbfc2cf35ec
fmv.d.x f19, x8
li x8, 0x7258b541826958af
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3363a1e2120142fe
sd x10, 0(x9)
li x10, 0xf08d8788094816c5
sd x10, 8(x9)
li x10, 0xe8b8c6b34c58d10c
sd x10, 16(x9)
li x10, 0xd36e00c68e936607
sd x10, 24(x9)
li x10, 0xaa9b98723695f89
sd x10, 32(x9)
li x10, 0x82588ef5599640e7
sd x10, 40(x9)
li x10, 0xe6f5fb07cf2d99d5
sd x10, 48(x9)
li x10, 0x2736e79dcfaf7316
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x18
fence.tso
andi x14, x16, 1668
addi x13, x17, -147
li x11, 2415919059
sb x18, 10(x11)
csrrci x13, mtval2, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f20, f19, f13
csrrs x13, fflags, x0
li x10, 2415919032
amoxor.d.aq x18, x15, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
max x17, x15, x13
fleq.s x17, f14, f20
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
or x13, x16, x15
fmv.x.d x14, f17
csrrs x19, fflags, x0
fli.s f18, 0x1.0p-7
csrrs x14, fflags, x0
li x9, 2415919046
amoor.w.rl x20, x16, (x9)
li x11, 2415919051
amomaxu.d.aqrl x20, x15, (x11)
srliw x19, x16, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f13, x15
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
fence.i
mulw x15, x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x13, -117
sh1add.uw x18, x18, x20
fsub.d f19, f20, f17, rdn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x15
fleq.s x13, f16, f20
csrrs x15, fflags, x0
li x9, 2415919055
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x19, (x9)
fence.i
fltq.d x15, f17, f20
csrrs x15, fflags, x0
fdiv.d f14, f16, f16, rup
csrrs x18, fflags, x0
binvi x18, x19, 2
fmax.d f13, f14, f15
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f14, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1167731592988443717
csrrc x16, instret, x18
li x9, 2415919056
lw x15, 5(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fmul.s f18, f20, f16, rmm
csrrs x18, fflags, x0
fli.d f18, 0.75
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
c.addi x15, -19
li x11, 2415919063
amoswap.d x16, x20, (x11)
fence.i
li x8, 2415919062
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x15, (x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x17
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3520517740961539811 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4456656423640963776 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x15, f16, f19
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x15
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 5(x10)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 7(x9)
csrrs x20, fflags, x0
fcvt.wu.d x18, f19, dyn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x19, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 4(x8)
bext x17, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1988300958 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x18, dscratch0, 28
fcvt.w.s x16, f20, rne
csrrs x20, fflags, x0
sh2add.uw x18, x19, x15
srai x17, x16, 7
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x2, 2415919033
c.swsp x17, 8(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
max x16, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x13, x16
li x9, 2415919063
amominu.d.aq x16, x15, (x9)
fcvt.w.s x16, f19, rup
csrrs x13, fflags, x0
fltq.s x15, f20, f14
csrrs x18, fflags, x0
xor x17, x15, x13
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x19
fsub.d f14, f16, f17, rtz
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x18, x18, 478
fsub.s f15, f18, f14, rne
csrrs x19, fflags, x0
c.li x15, -31
fcvt.d.w f17, x13
csrrs x18, fflags, x0
fcvt.l.s x14, f16, dyn
csrrs x17, fflags, x0
sh3add x20, x18, x15
li x11, 2415919032
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x13, (x11)
li x2, 2415919044
c.swsp x13, 4(sp)
sra x17, x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, dyn
csrrs x17, fflags, x0
remw x15, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919072
amomax.w.aq x20, x13, (x10)
sltu x17, x16, x18
flt.d x13, f19, f17
csrrs x20, fflags, x0
fcvt.s.d f16, f15, rtz
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 2(x11)
fsgnjn.s f15, f18, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
fence.i
fcvt.lu.d x16, f13, rtz
csrrs x19, fflags, x0
slli x14, x16, 6
li x8, 2415919061
amoxor.d.rl x13, x13, (x8)
c.nop
or x13, x13, x17
binv x16, x19, x18
li x11, 2415919036
amoswap.w.rl x19, x17, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rmm
csrrs x17, fflags, x0
feq.s x20, f15, f15
csrrs x17, fflags, x0
li x9, 2415919039
amomin.d.aq x14, x13, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 13(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fround.d f19, f16, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919051
fld f20, 7(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x20, x14, x16
fcvt.s.lu f14, x19, rdn
csrrs x15, fflags, x0
li x9, 2415919045
lbu x18, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
li x2, 2415919072
c.lwsp x17, 16(sp)
li x10, 2415919064
amomin.d.rl x13, x19, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x15
or x20, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 55
csrrw x19, fcsr, x18
min x19, x18, x20
subw x20, x16, x20
sub x20, x20, x20
c.sub x13, x13
fsub.d f19, f18, f19, rup
csrrs x18, fflags, x0
srli x16, x19, 36
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x19, x17
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 14(x12)
fsgnjx.d f19, f19, f17
csrrs x14, fflags, x0
c.addi x17, -5
li x16, 8688652860215475460
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x16
fcvt.lu.s x18, f20, rdn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rne
csrrs x19, fflags, x0
bexti x14, x20, 60
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x16, x18
li x10, 2415919061
sw x20, 10(x10)
li x11, 2415919070
c.lw x15, 0(x11)
fli.d f17, 0.25
csrrs x17, fflags, x0
c.srli x13, 19
slli x14, x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraw x20, x15, x18
li x11, 2415919047
lbu x14, 16(x11)
div x19, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x20
mulhu x19, x20, x16
fli.d f14, 4.0
csrrs x13, fflags, x0
c.nop
fsub.s f18, f15, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 5(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 31
fminm.s f19, f13, f13
csrrs x17, fflags, x0
zext.h x13, x16
li x12, 2415919044
amomax.w.aq x19, x13, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x17
li x10, 2415919041
amoswap.w.aq x13, x20, (x10)
li x12, 2415919053
sb x16, 15(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f17, f13, f17
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x16, x19
fcvt.w.d x20, f14, rtz
csrrs x17, fflags, x0
li x11, 2415919057
flw f20, 12(x11)
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1932
c.addiw x17, 20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 24
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 13(x8)
csrrs x19, fflags, x0
sllw x18, x13, x13
mulhsu x17, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x15, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f13, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x16, x13, x14
li x11, 2415919061
lb x20, 4(x11)
fminm.s f15, f18, f18
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 12(x11)
c.slli x14, 16
fsub.d f14, f20, f15, rup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f14, f13, f14, f17, rmm
csrrs x18, fflags, x0
maxu x18, x16, x14
fltq.s x17, f15, f15
csrrs x13, fflags, x0
mulh x19, x15, x13
minu x18, x19, x20
fleq.d x20, f16, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x15, x20, 59
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x18
li x9, 2415919032
c.ld x14, 0(x9)
xori x15, x13, 1965
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 1095
li x16, -1 # SDModel boundary_value: integer boundary operand
ori x16, x16, -1660
fleq.d x15, f16, f19
csrrs x20, fflags, x0
minu x16, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rne
csrrs x20, fflags, x0
fence.i
lui x18, 118784
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x14, 21
li x12, 2415919054
lbu x14, 7(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
c.subw x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x19
li x8, 2415919047
lbu x17, 14(x8)
fnmadd.d f17, f13, f17, f17, rne
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x17, 27
li x9, 2415919068
amomin.w.aq x14, x18, (x9)
fmadd.s f15, f16, f18, f14, dyn
csrrs x17, fflags, x0
divu x18, x14, x19
bset x19, x20, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
min x17, x13, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919070
c.sw x15, 16(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x20, fflags, x0
bclr x13, x14, x15
li x11, 2415919070
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x15, x14
fmaxm.d f18, f17, f17
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x18, 51
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x16, -1095
li x8, 2415919057
lhu x20, 8(x8)
sh3add.uw x13, x14, x17
li x9, 2415919071
amoswap.d.aqrl x14, x20, (x9)
li x9, 2415919066
amominu.w x14, x18, (x9)
li x12, 2415919050
flw f17, 16(x12)
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -19
li x10, 2415919041
amomin.d.rl x17, x16, (x10)
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmsub.s f20, f14, f15, f17, dyn
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x19, x17, x20
fminm.s f16, f19, f16
csrrs x17, fflags, x0
fsgnjx.d f17, f13, f13
csrrs x18, fflags, x0
c.addiw x19, 27
feq.d x18, f14, f18
csrrs x14, fflags, x0
clzw x20, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 18
fcvt.lu.s x16, f19, dyn
csrrs x19, fflags, x0
li x11, 2415919051
lh x14, 13(x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
bclri x13, x20, 29
maxu x16, x19, x14
li x10, 2415919056
c.ld x14, 16(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x19, x15
max x16, x13, x15
fence.i
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 15(x10)
fltq.s x15, f13, f19
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x15, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x18, x20, x13
fmv.w.x f14, x19
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x17
fcvt.lu.d x17, f19, dyn
csrrs x18, fflags, x0
slliw x13, x14, 24
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x12)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x18, (x10)
ori x16, x13, 30
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 5(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x17, x18, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 21
minu x18, x16, x15
li x11, 2415919069
amoswap.w.aqrl x19, x14, (x11)
cpopw x13, x13
fleq.s x16, f17, f19
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x12)
fcvt.d.wu f15, x20
csrrs x20, fflags, x0
fltq.d x17, f20, f14
csrrs x18, fflags, x0
fdiv.d f13, f16, f13, rup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmadd.s f18, f20, f20, f16, rup
csrrs x16, fflags, x0
c.addiw x13, 22
fcvt.s.lu f19, x16, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x18, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x13, fflags, x0
fmv.d.x f17, x19
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x16
c.ebreak
fmin.s f19, f17, f13
csrrs x17, fflags, x0
fle.d x17, f16, f15
csrrs x14, fflags, x0
sh3add x18, x20, x19
fmv.x.w x19, f16
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x20, x13, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 54
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 1(x8)
divuw x17, x13, x17
fmv.x.d x17, f14
csrrs x15, fflags, x0
fli.d f19, 128.0
csrrs x16, fflags, x0
fcvt.wu.d x15, f19, dyn
csrrs x15, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x16, 1551
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x17, x16, x20
li x2, 2415919038
c.sdsp x19, 0(sp)
li x12, 2415919039
amoxor.d.aq x13, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x15
li x11, 2415919060
c.ld x15, 16(x11)
li x12, 2415919037
lbu x20, 14(x12)
fsgnjx.s f20, f15, f19
csrrs x18, fflags, x0
fsgnjx.s f15, f17, f16
csrrs x18, fflags, x0
fmin.s f16, f14, f14
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x13
bclr x13, x20, x18
li x11, 2415919055
amoor.w x19, x18, (x11)
li x10, 2415919045
sw x14, 5(x10)
fmv.d.x f15, x13
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 3(x9)
csrrs x14, fflags, x0
li x12, 2415919057
lh x19, 6(x12)
li x8, 2415919050
sh x15, 11(x8)
fmin.s f15, f15, f19
csrrs x13, fflags, x0
sltu x14, x15, x14
li x8, 2415919043
sb x19, 5(x8)
fdiv.d f20, f20, f15, rup
csrrs x16, fflags, x0
li x11, 2415919043
amoor.w x17, x19, (x11)
li x12, 2415919060
amoxor.d.aqrl x15, x13, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x18, x15, -451
li x9, 2415919034
amoxor.w.rl x13, x18, (x9)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 8(x9)
ctzw x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919050
amoadd.w x19, x17, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x18
fence o, ow
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x14, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rne
csrrs x16, fflags, x0
fmadd.d f17, f19, f17, f15, dyn
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x17, x13
li x8, 2415919036
fsw f20, 16(x8)
csrrs x13, fflags, x0
li x8, 2415919072
amoor.d.rl x13, x17, (x8)
li x10, 2415919051
fld f19, 6(x10)
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x20, x20, x14
fcvt.s.d f14, f14, rtz
csrrs x13, fflags, x0
fmax.d f17, f16, f18
csrrs x15, fflags, x0
fmax.d f13, f13, f17
csrrs x18, fflags, x0
fmadd.d f13, f19, f17, f17, rdn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x19, f17, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x15, 28
fence.i
li x2, 2415919043
c.sdsp x13, 8(sp)
fcvt.lu.s x14, f13, rdn
csrrs x13, fflags, x0
addiw x13, x13, 1993
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x20, x18, x17
li x13, 2946152140031937203
csrrw x16, mscratch, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x13, (x12)
slli x14, x14, 57
bset x13, x19, x18
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 5(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
and x17, x13, x17
sext.h x14, x15
li x11, 2415919063
amominu.d.aqrl x16, x13, (x11)
li x8, 2415919052
li x14, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x16, (x8)
fmsub.d f16, f19, f15, f14, rtz
csrrs x13, fflags, x0
fmv.w.x f19, x18
csrrs x16, fflags, x0
fmv.x.d x16, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 19
li x10, 2415919044
c.ld x14, 8(x10)
fcvt.l.d x13, f20, rtz
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x19
fence.i
fcvt.d.s f15, f20
csrrs x16, fflags, x0
li x12, 2415919072
lbu x14, 13(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
binv x16, x20, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x18, x14
sra x13, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x13, fflags, x0
fcvt.s.wu f13, x13, rup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
froundnx.s f16, f18, rne
csrrs x20, fflags, x0
c.mv x20, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x17, (x11)
fnmadd.s f15, f13, f19, f17, rne
csrrs x16, fflags, x0
fmadd.d f18, f15, f15, f16, rdn
csrrs x16, fflags, x0
fli.s f14, 0.75
csrrs x18, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
remuw x13, x13, x19
fadd.s f16, f19, f20, rup
csrrs x18, fflags, x0
c.srli x15, 8
froundnx.d f16, f14, rdn
csrrs x15, fflags, x0
max x15, x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
c.li x13, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x15
subw x18, x13, x15
fmaxm.s f14, f18, f19
csrrs x18, fflags, x0
c.subw x13, x14
sraiw x14, x20, 24
fmv.x.d x17, f18
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x17
fence.i
srlw x16, x13, x13
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x19
fdiv.d f16, f13, f17, rup
csrrs x19, fflags, x0
srli x20, x19, 3
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x8, 2415919050
amomin.d.rl x13, x13, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x18, f17, f15
csrrs x15, fflags, x0
c.ebreak
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f19, f16, f18
csrrs x13, fflags, x0
fnmsub.d f15, f18, f15, f16, dyn
csrrs x16, fflags, x0
fsgnjn.d f16, f18, f19
csrrs x18, fflags, x0
fdiv.d f17, f14, f14, rne
csrrs x18, fflags, x0
fclass.s x20, f19
csrrs x16, fflags, x0
sltu x16, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x13
sh1add.uw x15, x14, x13
mulh x17, x18, x13
fnmsub.s f14, f14, f18, f15, rtz
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1872
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x19
div x19, x15, x16
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x16, x14
fmul.d f13, f19, f17, rtz
csrrs x15, fflags, x0
fmul.s f19, f17, f19, rmm
csrrs x19, fflags, x0
csrrsi x16, cycle, 15
fminm.s f16, f14, f19
csrrs x14, fflags, x0
fcvt.d.s f20, f18
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 88
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
c.sub x13, x13
sraw x16, x13, x19
li x8, 2415919058
amomax.w.aqrl x15, x19, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919063
fsd f14, 11(x12)
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x14, x13
srlw x16, x16, x14
slli.uw x17, x18, 60
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x16, (x12)
div x16, x13, x15
rem x13, x17, x18
clz x19, x20
sh2add.uw x15, x14, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 8(x11)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919040
c.ldsp x14, 0(sp)
fence.i
sraw x16, x17, x14
li x11, 2415919057
lw x17, 2(x11)
sra x15, x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x18, x13, 806
remu x19, x18, x15
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 15(x12)
fence.i
li x11, 2415919048
amomax.d.rl x15, x17, (x11)
fcvt.lu.s x14, f13, rup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x13, -2040
clz x13, x19
c.nop
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x16, x19, x14
srli x18, x14, 62
fmaxm.s f19, f13, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x15, x17, 41
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x19
fleq.d x14, f17, f16
csrrs x17, fflags, x0
addw x13, x13, x13
li x2, 2415919048
c.sdsp x18, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fdiv.d f13, f20, f17, rmm
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 1(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x16, x13, x13
flt.s x16, f19, f20
csrrs x20, fflags, x0
li x9, 2415919069
sd x20, 7(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 29
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x20, x16, x16
li x11, 2415919052
sb x13, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x19, fflags, x0
fclass.d x18, f20
csrrs x20, fflags, x0
li x11, 2415919044
c.sd x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919051
amominu.w.aq x20, x16, (x10)
li x12, 2415919054
amoswap.w.rl x13, x20, (x12)
flt.s x13, f16, f18
csrrs x14, fflags, x0
flt.s x16, f20, f14
csrrs x17, fflags, x0
fclass.s x16, f15
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
c.mv x16, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x14, x17
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 7(x11)
sh1add.uw x20, x17, x19
fsgnjx.s f20, f20, f17
csrrs x19, fflags, x0
fadd.d f19, f18, f18, rne
csrrs x17, fflags, x0
fli.s f15, 16.0
csrrs x20, fflags, x0
fmaxm.s f13, f14, f20
csrrs x14, fflags, x0
fsgnjn.s f18, f17, f17
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x13, x16, -753
fclass.s x13, f18
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x20, (x10)
fence.i
li x10, 2415919057
fsw f19, 7(x10)
csrrs x14, fflags, x0
fsgnjx.d f14, f18, f18
csrrs x18, fflags, x0
feq.d x16, f19, f15
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x12)
li x10, 2415919052
lh x15, 14(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x15, fflags, x0
fcvt.lu.d x17, f18, dyn
csrrs x13, fflags, x0
fmaxm.s f20, f20, f17
csrrs x14, fflags, x0
fsqrt.s f19, f18, rne
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, dyn
csrrs x19, fflags, x0
lui x19, 155648
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f18, x16, dyn
csrrs x19, fflags, x0
li x8, 2415919052
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x17, (x8)
sra x13, x13, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 8(x12)
ctz x19, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x9)
csrrs x16, fflags, x0
li x8, 2415919066
amoor.w.rl x20, x19, (x8)
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
mulw x19, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x18, (x12)
li x9, 2415919052
amomax.d.rl x14, x14, (x9)
c.addiw x20, -1
bexti x16, x15, 15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x20, x20, (x8)
fli.d f15, nan
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x15, f13, rtz
csrrs x15, fflags, x0
fmv.x.w x18, f13
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
froundnx.s f18, f17, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f16, f19, dyn
csrrs x19, fflags, x0
bclr x20, x19, x13
fsgnj.s f15, f16, f14
csrrs x19, fflags, x0
fcvt.s.d f19, f18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 853049478318798713 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8338870599676530027 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x19, (x10)
remu x18, x14, x17
sraw x16, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 5
sub x20, x13, x13
sh3add x13, x20, x18
fleq.s x13, f17, f17
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
fcvt.lu.d x19, f14, rdn
csrrs x19, fflags, x0
feq.s x19, f17, f17
csrrs x18, fflags, x0
c.or x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
mulhu x14, x15, x15
mulh x13, x18, x16
sraiw x20, x13, 13
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rdn
csrrs x16, fflags, x0
li x11, 2415919039
amoadd.d.aqrl x19, x18, (x11)
fdiv.s f17, f18, f15, dyn
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x20, x13
ctz x16, x17
c.lui x17, 0xc
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.and x14, x13
fence r, o
add x13, x18, x14
feq.s x19, f17, f15
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x13, -167
fli.s f18, 0.75
csrrs x17, fflags, x0
c.or x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 0(x10)
fmaxm.d f20, f14, f13
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x13, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x13, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x18
fleq.s x15, f16, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x19, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x19, 23
fence.i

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