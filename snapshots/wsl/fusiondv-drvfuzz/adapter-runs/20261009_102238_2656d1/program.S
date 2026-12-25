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
li x13, 0x84817a3cd1eed5b5
li x14, 0xaf3ebe8e1040d95a
li x15, 0x5c4d4dcba0fc5afb
li x16, 0x5be793135e83bc94
li x17, 0xc8ae4c1021200a0d
li x18, 0xbe2379e0dd91fb17
li x19, 0x4a5cdf70a513708c
li x20, 0x2e710c017b2e47d5
li x8, 0x48b0960feb021fcc
fmv.d.x f13, x8
li x8, 0x776b5517bfe65175
fmv.d.x f14, x8
li x8, 0x35c0125ddf6789a9
fmv.d.x f15, x8
li x8, 0xbf449beaf5caf308
fmv.d.x f16, x8
li x8, 0x5b28d45e1c311ed4
fmv.d.x f17, x8
li x8, 0x7a4a559538363ea2
fmv.d.x f18, x8
li x8, 0x457764c632681732
fmv.d.x f19, x8
li x8, 0x21c3c1436b906109
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x157cf2e625e9d800
sd x10, 0(x9)
li x10, 0x93c0867ecbbf8d3b
sd x10, 8(x9)
li x10, 0xfdcbde927711c6be
sd x10, 16(x9)
li x10, 0xdc639f907515ad24
sd x10, 24(x9)
li x10, 0x8711ac7648562565
sd x10, 32(x9)
li x10, 0x438b3d35cbdb36a4
sd x10, 40(x9)
li x10, 0xc15073a5788ebfaa
sd x10, 48(x9)
li x10, 0x47471494b42a9946
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.5
csrrs x18, fflags, x0
fmv.w.x f13, x16
csrrs x18, fflags, x0
c.li x16, 8
or x18, x13, x17
fmul.d f18, f16, f14, rmm
csrrs x20, fflags, x0
feq.s x17, f20, f18
csrrs x18, fflags, x0
binvi x16, x13, 38
andi x16, x13, -1688
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add.uw x17, x19, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rmm
csrrs x20, fflags, x0
slt x18, x17, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x15, x15, x16
fnmadd.s f19, f20, f18, f20, rmm
csrrs x17, fflags, x0
fminm.d f16, f20, f15
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x16
fmaxm.d f18, f19, f13
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
maxu x17, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x20, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1438867361981238518 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8415315811292724383 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x18, x20
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 5(x8)
csrrs x16, fflags, x0
fminm.s f15, f14, f18
csrrs x18, fflags, x0
fminm.s f18, f14, f15
csrrs x16, fflags, x0
li x9, 2415919068
c.ld x13, 16(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 0(x10)
c.or x13, x15
c.nop
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1656
li x8, 2415919055
amomin.d.aq x14, x17, (x8)
fsgnjx.s f19, f18, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
flt.d x20, f16, f16
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x15
fcvt.l.d x15, f13, dyn
csrrs x20, fflags, x0
li x9, 2415919057
amominu.d.rl x16, x19, (x9)
li x12, 2415919040
amomaxu.w.rl x16, x17, (x12)
bclri x17, x19, 22
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -19
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919041
amomaxu.d.rl x19, x15, (x12)
li x8, 2415919067
sd x17, 9(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x13, -1277
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
divuw x15, x19, x18
fsub.s f18, f17, f16, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x16, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x16, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x13
lui x17, 577536
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 0(x11)
csrrs x16, fflags, x0
fadd.d f14, f19, f19, rmm
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x14, x19, -1500
c.and x14, x15
fsqrt.d f19, f18, rdn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x18, x14, x18
fsgnjx.d f13, f19, f16
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x14, x17, x19
fleq.d x14, f18, f18
csrrs x20, fflags, x0
fdiv.d f19, f19, f18, rup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x18, 58
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x17, x20, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.s x15, f16
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x14, x16, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x14, (x11)
li x10, 2415919069
lbu x16, 6(x10)
li x10, 2415919064
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x15, (x10)
slli x19, x18, 40
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x18
lui x20, 913408
rem x14, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919037
ld x16, 3(x11)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 6(x9)
fsgnjx.d f14, f19, f16
csrrs x20, fflags, x0
fcvt.d.s f20, f20
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x14
fence.i
cpop x17, x19
fcvt.s.d f14, f20, rne
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -8436003359331778006
csrrs x14, time, x18
srai x17, x16, 33
fclass.s x20, f15
csrrs x15, fflags, x0
fcvt.d.l f17, x15, rtz
csrrs x14, fflags, x0
lui x14, 643072
clz x14, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x16, (x9)
froundnx.s f16, f19, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 4
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x16, x19
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 727187669 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3109057697 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence orw, orw
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x16, (x8)
fence.i
fmax.s f16, f18, f18
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x15, x14
fcvt.l.d x16, f15, dyn
csrrs x20, fflags, x0
fsgnjn.d f19, f13, f14
csrrs x20, fflags, x0
fdiv.s f19, f15, f19, rtz
csrrs x17, fflags, x0
c.srli x15, 11
max x16, x19, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
max x16, x14, x15
fminm.s f20, f19, f14
csrrs x19, fflags, x0
sext.b x17, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x16, 311
fence.tso
c.mv x15, x18
add x19, x16, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 57
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -20
li x10, 2415919037
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x18
fleq.d x18, f15, f20
csrrs x14, fflags, x0
fround.d f14, f18, rmm
csrrs x20, fflags, x0
fltq.s x15, f19, f13
csrrs x19, fflags, x0
fence.i
fcvt.wu.s x17, f14, rne
csrrs x16, fflags, x0
fmin.s f19, f14, f17
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 4
c.andi x14, -12
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x14
clzw x14, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x20, (x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
ctz x13, x16
fminm.d f16, f15, f15
csrrs x15, fflags, x0
rem x16, x19, x14
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 13(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f15, f14, f17
csrrs x13, fflags, x0
bset x15, x13, x20
li x11, 2415919055
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x13, (x11)
addiw x14, x15, -1936
xori x15, x18, 1224
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 6(x12)
slti x16, x16, -739
li x11, 2415919059
c.sd x15, 16(x11)
fence.i
mulhu x15, x15, x15
flt.s x13, f17, f14
csrrs x18, fflags, x0
c.nop
fclass.s x13, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x20, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f15, f19, f18
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x15
li x8, 2415919072
lwu x19, 16(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x13, 856
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x13
ctzw x14, x14
bclri x15, x14, 42
fcvt.wu.s x14, f17, rup
csrrs x17, fflags, x0
c.and x14, x13
csrrwi x16, mtval2, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919039
sb x16, 1(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x17, x19, 44
add.uw x14, x20, x13
bclri x20, x14, 17
li x9, 2415919047
amoxor.d.rl x16, x17, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f15, f15, f15, rdn
csrrs x16, fflags, x0
fminm.s f17, f20, f15
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f16, f19, dyn
csrrs x14, fflags, x0
srl x19, x18, x14
fence.i
li x10, 2415919043
lb x16, 12(x10)
fmax.d f17, f16, f14
csrrs x13, fflags, x0
fmaxm.s f14, f17, f17
csrrs x18, fflags, x0
srliw x13, x13, 8
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x18, x20, (x8)
li x10, 2415919048
amoswap.w.rl x16, x17, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x13, (x9)
fmadd.d f16, f20, f14, f18, dyn
csrrs x14, fflags, x0
srliw x19, x19, 0
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x16, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x11, 2415919050
lw x13, 14(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x13, 22
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f15, 1.75
csrrs x17, fflags, x0
fadd.s f17, f19, f16, rdn
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x14, -1985
fcvt.w.d x19, f19, rmm
csrrs x19, fflags, x0
fence.i
xor x17, x13, x14
fli.s f19, 8.0
csrrs x18, fflags, x0
c.addiw x16, -6
fence.tso
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 10(x12)
fsub.s f13, f19, f18, rdn
csrrs x13, fflags, x0
csrrci x14, dcsr, 2
fcvt.s.l f13, x16, rmm
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x15, fflags, x0
feq.d x15, f14, f19
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, 20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x10, 2415919051
c.ld x14, 16(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rne
csrrs x19, fflags, x0
srlw x19, x13, x18
c.li x17, -20
li x11, 2415919037
fsw f17, 3(x11)
csrrs x15, fflags, x0
sra x20, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919070
lbu x17, 16(x10)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
c.add x14, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
bseti x18, x14, 46
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x14, x20, x15
fleq.d x16, f14, f13
csrrs x18, fflags, x0
bset x13, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
slti x17, x13, -751
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x13, x15
fli.d f19, 32768.0
csrrs x13, fflags, x0
clz x17, x14
c.addw x15, x15
or x15, x14, x20
lui x16, 151552
fleq.s x18, f13, f14
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x20, (x11)
sh3add.uw x20, x17, x14
fmv.x.d x14, f14
csrrs x20, fflags, x0
li x10, 2415919054
amominu.w.aq x19, x14, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x13, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
fltq.s x15, f20, f15
csrrs x13, fflags, x0
li x19, 1
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, frm, x19
sll x16, x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5437132442260407253 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8605906226589207597 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x15, x17, 1107
c.sub x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.tso
li x8, 2415919033
amoand.d.aq x19, x18, (x8)
li x9, 2415919042
amoadd.d.aqrl x17, x18, (x9)
fence.i
fli.s f14, 0x1.0p-4
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 25
sh1add x17, x18, x15
fmaxm.s f17, f18, f13
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x17, x20
fmax.d f19, f17, f20
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 13(x9)
fcvt.s.d f17, f15, rmm
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x15
flt.d x17, f14, f16
csrrs x19, fflags, x0
fence w, ir
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x15, x17, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x16, (x9)
fcvt.wu.d x18, f19, rdn
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x16
bclr x18, x17, x19
divuw x13, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x17, x14, -267
add x20, x14, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x16, (x10)
fcvt.s.w f19, x15, rne
csrrs x14, fflags, x0
xor x18, x20, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rdn
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919047
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x18, (x12)
fleq.d x13, f17, f17
csrrs x13, fflags, x0
fltq.d x20, f16, f14
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x13, fflags, x0
fnmadd.s f14, f14, f14, f17, rne
csrrs x13, fflags, x0
li x8, 2415919048
amoxor.d.aqrl x13, x20, (x8)
fsgnjn.s f19, f19, f17
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x8, 2415919044
amomax.d.aqrl x20, x13, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x14, 20
li x8, 2415919041
ld x20, 1(x8)
fround.d f13, f13, dyn
csrrs x13, fflags, x0
add.uw x15, x13, x20
fence iow, iow
li x12, 2415919049
amoswap.w x19, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 55
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919035
amoor.w x16, x16, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 22
orc.b x15, x20
rem x14, x16, x16
or x18, x16, x16
li x2, 2415919064
c.lwsp x16, 8(sp)
froundnx.s f16, f17, rmm
csrrs x13, fflags, x0
fltq.d x14, f19, f17
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x17, -949
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x19, x17, 1235
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 49
add.uw x15, x17, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x15
li x20, 3675162954997149258
csrrs x20, time, x20
fsgnj.d f15, f17, f16
csrrs x13, fflags, x0
fcvt.s.wu f19, x13, dyn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add.uw x20, x19, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x19, f16, dyn
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
bset x14, x19, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
fadd.s f20, f15, f13, rmm
csrrs x14, fflags, x0
li x12, 2415919047
fld f20, 13(x12)
csrrs x19, fflags, x0
andi x15, x20, -1924
li x10, 2415919061
ld x20, 15(x10)
lui x18, 20480
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x18, x14, -294
fmaxm.s f20, f13, f20
csrrs x18, fflags, x0
li x10, 2415919064
amoxor.d x14, x17, (x10)
div x15, x18, x13
li x8, 2415919044
amominu.w.aqrl x14, x19, (x8)
fsgnjx.s f13, f19, f14
csrrs x13, fflags, x0
fsgnj.s f18, f17, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919055
amoswap.d.aqrl x13, x17, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f15, f14, f20, dyn
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x10, 2415919044
lh x20, 15(x10)
fsqrt.d f20, f13, rtz
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x14, (x11)
li x9, 2415919071
amoxor.w.aqrl x20, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x13, x18, x17
fence.i
mulhsu x13, x19, x19
remuw x17, x14, x16
clzw x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f15, f16, f16, f20, rmm
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x20, x17, (x9)
xor x14, x16, x13
li x11, 2415919047
sh x19, 8(x11)
fnmadd.d f20, f13, f18, f16, rup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x17, (x11)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 10(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x19, x16
fcvt.l.d x15, f14, rne
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919042
amoor.w.aqrl x15, x14, (x12)
sh3add x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
clz x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919066
c.ldsp x14, 8(sp)
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 16(x10)
csrrs x16, fflags, x0
li x12, 2415919071
fsw f18, 13(x12)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x14, fflags, x0
li x2, 2415919071
c.sdsp x20, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f13, f17, f18, f18, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 0(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x8)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x10)
fltq.s x16, f15, f13
csrrs x16, fflags, x0
sh3add.uw x13, x18, x17
sh1add.uw x16, x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sll x13, x13, x16
mulw x19, x20, x17
mul x13, x13, x17
li x2, 2415919043
c.lwsp x14, 4(sp)
sext.h x20, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x20, (x9)
mulh x19, x19, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x14, (x12)
fleq.s x16, f17, f18
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 4(x8)
mulw x17, x16, x20
bseti x14, x17, 37
c.nop
fcvt.d.l f13, x15, rup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
mulhu x16, x16, x15
fli.d f14, 128.0
csrrs x17, fflags, x0
div x18, x19, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x19, -829
fcvt.lu.d x15, f16, rdn
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -27
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 9(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 23
fcvt.d.w f14, x19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919037
sd x14, 15(x12)
c.addi x16, 2
fence.tso
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
fsgnjn.d f15, f18, f15
csrrs x14, fflags, x0
remu x18, x18, x13
fltq.d x19, f14, f18
csrrs x14, fflags, x0
li x18, 2
csrrc x13, frm, x18
srl x18, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f15, f16, f13, rtz
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x17
fcvt.wu.s x20, f13, dyn
csrrs x17, fflags, x0
clzw x18, x20
minu x18, x17, x19
fence.i
fsgnjx.d f17, f15, f16
csrrs x18, fflags, x0
srliw x15, x15, 5
c.lui x20, 0x1a
fence.i
slli.uw x13, x20, 12
fdiv.d f14, f17, f17, dyn
csrrs x17, fflags, x0
c.slli x17, 24
slt x15, x19, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x15, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x13
fminm.d f14, f17, f14
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 50
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -12
mulh x13, x18, x15
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 9(x10)
mul x14, x17, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x15
li x9, 2415919041
fld f14, 15(x9)
csrrs x19, fflags, x0
sraw x13, x16, x16
fsqrt.d f16, f20, rup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x19, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 5(x9)
csrrs x13, fflags, x0
c.srli x13, 49
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x16, 16
addw x19, x17, x17
li x10, 2415919045
amoor.d.rl x16, x20, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x2, 2415919040
c.ldsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 16(x8)
li x10, 2415919062
amoand.d.aqrl x18, x18, (x10)
remu x19, x13, x13
fcvt.d.w f19, x19
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x16, f14, f13
csrrs x18, fflags, x0
sraw x16, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919042
amominu.d.aqrl x17, x20, (x8)
fmaxm.d f15, f14, f20
csrrs x19, fflags, x0
fmv.w.x f16, x13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x19, x15, (x9)
li x10, 2415919034
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x16, (x10)
fcvt.lu.d x17, f14, rtz
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x20
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x9, 2415919058
amomax.d.aq x20, x20, (x9)
ctzw x19, x19
c.lui x18, 0x1b
fmsub.d f18, f14, f13, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919058
c.ld x14, 16(x10)
li x11, 2415919033
fld f19, 6(x11)
csrrs x13, fflags, x0
fence.i
min x18, x20, x18
li x12, 2415919062
fsd f19, 0(x12)
csrrs x18, fflags, x0
fmv.x.d x18, f19
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x17
minu x16, x14, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, rmm
csrrs x13, fflags, x0
minu x20, x16, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
fdiv.s f18, f16, f14, rtz
csrrs x16, fflags, x0
andi x16, x19, 1883
fence.i
li x9, 2415919034
c.ld x14, 16(x9)
fltq.d x16, f20, f19
csrrs x20, fflags, x0
fcvt.d.s f13, f20
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 5(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x19
srlw x14, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 10(x12)
csrrs x18, fflags, x0
fleq.s x20, f14, f17
csrrs x18, fflags, x0
li x8, 2415919036
fld f14, 13(x8)
csrrs x15, fflags, x0
fcvt.d.w f17, x16
csrrs x19, fflags, x0
slliw x17, x15, 4
mulhu x19, x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x17, 45
fsub.s f20, f16, f19, rup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 182
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x16, 56
li x11, 2415919045
c.ld x14, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
fmsub.d f15, f18, f13, f20, dyn
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
fround.d f13, f16, dyn
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 31
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x19, fflags, x0
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 39
csrrsi x14, instret, 8
subw x13, x19, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 13(x9)
zext.h x19, x16
sllw x16, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 12(x11)
remuw x18, x20, x15
mul x20, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 38
fminm.s f19, f20, f17
csrrs x20, fflags, x0
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x19, f18, f17
csrrs x20, fflags, x0
sll x16, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x18, x16, 957
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x20
li x9, 2415919068
c.sd x13, 8(x9)
divw x16, x16, x18
li x8, 2415919072
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sll x14, x18, x16
fmadd.d f19, f16, f15, f16, dyn
csrrs x16, fflags, x0
c.lui x17, 0xffff5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x20, (x11)
remuw x16, x15, x19
fli.s f20, 65536.0
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x17, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x17, x16, x15
fli.s f20, 0.5
csrrs x19, fflags, x0
li x9, 2415919036
amoadd.d.aqrl x17, x18, (x9)
srlw x20, x17, x19
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x18
mulh x18, x18, x19
li x10, 2415919045
amoand.w x19, x15, (x10)
c.li x14, -29
fsqrt.s f15, f19, rne
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x18, -1662
li x8, 2415919047
amoor.w.aq x17, x18, (x8)
sh3add.uw x15, x20, x16
srai x15, x15, 37
li x12, 2415919055
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x16, (x12)
li x8, 2415919068
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x18, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 32
fmax.d f15, f16, f16
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x13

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