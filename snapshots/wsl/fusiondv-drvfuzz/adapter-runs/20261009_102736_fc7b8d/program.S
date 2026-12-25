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
li x13, 0xeb66e740f6374f13
li x14, 0x409aab147c94c281
li x15, 0x385396768a8c0316
li x16, 0xe5888be2fe864919
li x17, 0xb4466e9bc0b10416
li x18, 0x63817690624b57c7
li x19, 0x8ba79c3a6da976fa
li x20, 0xd4157490e4a0fa6c
li x8, 0x56dcccfdfd502c67
fmv.d.x f13, x8
li x8, 0x644a997e22bc71d1
fmv.d.x f14, x8
li x8, 0x5c925eefeb4ac6aa
fmv.d.x f15, x8
li x8, 0x5a3b2b18dede3863
fmv.d.x f16, x8
li x8, 0x1c02518aa5fb7f69
fmv.d.x f17, x8
li x8, 0xa9ee677a76043546
fmv.d.x f18, x8
li x8, 0xe6631028124c7831
fmv.d.x f19, x8
li x8, 0x754ecd7d7ada0a81
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba39e11dc089c7bd
sd x10, 0(x9)
li x10, 0xa798f590f408a407
sd x10, 8(x9)
li x10, 0xf440121c7f865a7e
sd x10, 16(x9)
li x10, 0x24e54701bc91f484
sd x10, 24(x9)
li x10, 0x59b9dedd1cceeee5
sd x10, 32(x9)
li x10, 0x8d85572ae255724b
sd x10, 40(x9)
li x10, 0x8f208e0bc288f47d
sd x10, 48(x9)
li x10, 0x1d43557b4673891
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addi x14, -19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x18
fmadd.d f17, f18, f16, f16, rup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x18, fflags, x0
mulhu x17, x20, x15
c.add x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
and x20, x19, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rdn
csrrs x15, fflags, x0
xor x14, x17, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x13
xor x20, x20, x14
divu x15, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x15, (x9)
fmv.x.d x18, f16
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 29
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 16(x10)
li x12, 2415919039
lhu x18, 12(x12)
fcvt.s.lu f13, x17, dyn
csrrs x20, fflags, x0
li x9, 2415919038
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x19, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x15, 43
li x12, 2415919053
fld f20, 3(x12)
csrrs x17, fflags, x0
fence.i
csrrwi x13, dpc, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x16, x15, x13
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6735629487000971702 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1232966039867305494 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919042
c.sd x13, 8(x11)
fence.i
c.slli x18, 63
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x19, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
maxu x16, x14, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x16, x13
feq.d x18, f16, f17
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 13(x9)
csrrs x17, fflags, x0
fcvt.s.l f20, x15, rmm
csrrs x17, fflags, x0
fcvt.s.w f14, x19, dyn
csrrs x19, fflags, x0
li x8, 2415919049
amomaxu.w.aq x17, x18, (x8)
fleq.d x18, f19, f15
csrrs x16, fflags, x0
ori x20, x16, 1164
mulh x19, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f15, f14, f15
csrrs x16, fflags, x0
li x9, 2415919044
amoadd.d.aqrl x16, x17, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 5
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 13(x10)
csrrs x15, fflags, x0
fmv.d.x f20, x17
csrrs x17, fflags, x0
sh3add.uw x17, x13, x19
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
rem x15, x16, x13
fminm.d f17, f14, f14
csrrs x19, fflags, x0
li x11, 2415919044
sw x19, 5(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
froundnx.s f13, f15, rne
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x20, (x12)
li x8, 2415919036
amomaxu.d.aqrl x15, x19, (x8)
li x9, 2415919059
lb x18, 7(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x15
min x15, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x17, dcsr, 19
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x14
fleq.d x17, f18, f16
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, -1327
li x10, 2415919040
c.ld x14, 16(x10)
li x11, 2415919069
amoand.d x20, x14, (x11)
divw x19, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f13, f17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919048
fld f17, 2(x8)
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x11, 2415919053
sb x18, 3(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x20, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x14, -476
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x17, x18
sext.b x16, x20
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
bclr x15, x19, x20
li x10, 2415919045
c.sw x15, 8(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x19, (x9)
mulw x13, x16, x19
fence orw, or
fsub.s f15, f13, f13, rne
csrrs x20, fflags, x0
c.addw x13, x14
zext.h x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -16
xor x14, x19, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x13
srliw x18, x15, 25
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x18, (x12)
fadd.s f15, f13, f15, rmm
csrrs x20, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x16, 3
fmsub.d f14, f14, f14, f16, rup
csrrs x19, fflags, x0
sh1add.uw x20, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x16, f15, f13
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 22
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x12, 2415919072
lw x20, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x18, f13, rdn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x16, 533
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0xffffe
fsgnjn.d f15, f15, f15
csrrs x19, fflags, x0
binvi x14, x15, 6
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x10)
csrrs x17, fflags, x0
li x12, 2415919046
sb x20, 3(x12)
min x16, x18, x13
li x9, 2415919066
amominu.w x18, x17, (x9)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 11(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x13, f18, f14
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x15, x16, x16
fcvt.s.wu f19, x14, rne
csrrs x14, fflags, x0
c.li x16, -28
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x19, x18
li x8, 2415919057
lwu x17, 7(x8)
fltq.d x18, f15, f16
csrrs x15, fflags, x0
mulh x19, x20, x20
c.sub x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli.uw x16, x18, 35
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x13, x13, 26
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 11
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 7(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
feq.d x15, f17, f17
csrrs x13, fflags, x0
fcvt.lu.d x17, f14, rup
csrrs x14, fflags, x0
li x8, 2415919062
amoadd.w.rl x17, x20, (x8)
fcvt.l.d x17, f18, rdn
csrrs x15, fflags, x0
fcvt.d.lu f20, x17, dyn
csrrs x15, fflags, x0
fsgnjx.s f20, f17, f15
csrrs x14, fflags, x0
feq.d x13, f20, f14
csrrs x15, fflags, x0
li x10, 2415919049
ld x20, 3(x10)
bext x20, x16, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x18
li x9, 2415919072
flw f19, 16(x9)
csrrs x17, fflags, x0
clz x20, x16
slliw x17, x18, 16
fnmadd.s f13, f20, f19, f18, dyn
csrrs x19, fflags, x0
li x12, 2415919053
sw x19, 2(x12)
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x14
sh3add.uw x18, x20, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x18
fence.i
fleq.d x17, f19, f14
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x15, x16, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x18, x18, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 0(x10)
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -19
csrrsi x17, mcause, 17
clz x20, x19
fcvt.s.lu f20, x15, dyn
csrrs x18, fflags, x0
li x12, 2415919037
lb x19, 15(x12)
li x8, 2415919043
amoswap.w.rl x18, x15, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x15, x17
li x12, 2415919065
amoswap.w.aq x18, x18, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x16, 525
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x14
fsqrt.s f20, f15, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x15
and x13, x17, x19
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x15, x19
fmaxm.d f13, f19, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.h x20, x14
slti x15, x13, -606
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 29
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remuw x20, x13, x19
srliw x16, x13, 31
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x16, 52
li x9, 2415919048
amoadd.d.rl x15, x20, (x9)
li x11, 2415919071
lb x18, 15(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x14, fflags, x0
remuw x14, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x18
c.add x18, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 0(x9)
csrrs x16, fflags, x0
subw x20, x13, x19
addi x17, x20, 1031
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x12)
csrrs x20, fflags, x0
li x11, 2415919053
fld f15, 3(x11)
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 5(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srli x17, x16, 38
c.ebreak
c.mv x15, x16
ori x19, x19, -1108
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1855
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 3(x11)
csrrs x15, fflags, x0
ctz x16, x20
fsub.s f18, f16, f14, rmm
csrrs x15, fflags, x0
remu x14, x18, x20
sllw x16, x15, x15
sh1add x19, x17, x16
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 2(x10)
feq.d x15, f18, f19
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x15, -3402095957763783812
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, dpc, x15
fcvt.l.s x14, f19, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
sh3add x13, x13, x20
fsqrt.s f15, f16, rne
csrrs x16, fflags, x0
orc.b x15, x18
li x12, 2415919059
sh x18, 11(x12)
fmul.s f20, f15, f20, rtz
csrrs x14, fflags, x0
fclass.s x14, f19
csrrs x19, fflags, x0
fmsub.d f17, f16, f17, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919052
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x14, (x12)
fsqrt.d f18, f16, dyn
csrrs x17, fflags, x0
binv x13, x18, x15
bclri x18, x17, 58
fsgnjx.d f15, f19, f15
csrrs x18, fflags, x0
fadd.s f13, f19, f15, rtz
csrrs x16, fflags, x0
li x11, 2415919033
sd x19, 10(x11)
fcvt.w.d x15, f19, rup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f17, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
srl x17, x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
ctzw x14, x13
fli.s f19, min
csrrs x16, fflags, x0
li x9, 2415919032
amomax.d x18, x19, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x16, 43
c.sub x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
max x17, x17, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x16
li x2, 2415919066
c.swsp x16, 4(sp)
xor x16, x16, x20
li x12, 2415919061
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x18, (x12)
zext.h x18, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f13, f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x15, 11
fround.s f20, f15, rne
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 39
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 56
fle.s x13, f14, f13
csrrs x20, fflags, x0
orc.b x17, x16
li x9, 2415919054
ld x17, 3(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rtz
csrrs x19, fflags, x0
fcvt.s.w f20, x19, rup
csrrs x19, fflags, x0
li x12, 2415919052
amomin.d.rl x16, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x19, x17
li x12, 2415919039
amoxor.w.rl x18, x14, (x12)
li x12, 2415919035
amominu.w x17, x17, (x12)
fence.i
ctz x20, x14
li x12, 2415919048
amomax.w.aq x13, x19, (x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x13
fcvt.s.w f19, x19, rmm
csrrs x20, fflags, x0
slti x19, x14, -1022
li x11, 2415919049
lhu x15, 11(x11)
c.slli x13, 52
c.andi x13, -23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919056
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x19, (x11)
fleq.s x20, f19, f14
csrrs x15, fflags, x0
li x10, 2415919042
amominu.d.aq x13, x16, (x10)
c.srai x13, 63
li x8, 2415919049
amoadd.w.rl x18, x14, (x8)
bclr x17, x14, x17
froundnx.s f18, f15, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x19, (x11)
srli x13, x13, 41
sub x20, x18, x13
fmaxm.s f19, f14, f16
csrrs x14, fflags, x0
li x9, 2415919072
fsd f18, 16(x9)
csrrs x19, fflags, x0
fltq.d x18, f13, f19
csrrs x13, fflags, x0
li x10, 2415919070
flw f16, 14(x10)
csrrs x16, fflags, x0
fence.i
fminm.d f18, f20, f17
csrrs x20, fflags, x0
fsgnjn.d f17, f20, f17
csrrs x18, fflags, x0
sh2add.uw x17, x14, x16
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slt x15, x17, x14
c.or x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 14(x12)
li x8, 2415919063
c.lw x13, 4(x8)
or x20, x15, x17
li x12, 2415919050
amoor.d.rl x13, x14, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 46
froundnx.d f16, f17, rtz
csrrs x19, fflags, x0
divuw x18, x20, x14
fdiv.s f17, f13, f16, rdn
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x19, (x8)
li x8, 2415919032
c.sd x14, 8(x8)
sh2add.uw x13, x15, x15
fminm.s f20, f17, f18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919044
amoswap.w.aq x19, x14, (x8)
fcvt.d.l f13, x19, dyn
csrrs x14, fflags, x0
minu x17, x16, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x16, (x12)
bclr x16, x16, x14
fcvtmod.w.d x18, f19, rtz
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
sh2add x16, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x15, 619
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fcvt.s.w f17, x14, rup
csrrs x18, fflags, x0
fcvt.wu.d x15, f14, rdn
csrrs x19, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x19, (x9)
c.or x13, x15
minu x16, x18, x14
or x16, x18, x13
li x10, 2415919054
flw f14, 8(x10)
csrrs x19, fflags, x0
fltq.d x17, f17, f13
csrrs x16, fflags, x0
li x16, 24
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f13, f13, f14, rmm
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x20, x20
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 3(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x16, 17
fleq.s x18, f20, f19
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x20, (x10)
c.slli x19, 3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x20, x19, -1010
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x16
flt.d x19, f20, f20
csrrs x19, fflags, x0
li x10, 2415919051
amoor.w.aqrl x17, x17, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 2(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f14, x13
csrrs x20, fflags, x0
divuw x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f18, x17, rmm
csrrs x19, fflags, x0
c.ebreak
bext x19, x20, x13
fli.d f19, inf
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x15, x20, 1865
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
fcvt.s.lu f17, x15, rne
csrrs x15, fflags, x0
remw x17, x18, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x16, x13, -1863
max x13, x13, x16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 7(x12)
fence rw, iow
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x8)
fcvt.d.wu f15, x16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
max x13, x17, x17
subw x13, x17, x17
fence ior, or
fdiv.d f15, f17, f17, dyn
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 16(x9)
c.addi16sp sp, 16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, -22
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 7(x8)
fmaxm.s f18, f15, f14
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2605852224 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 360512962 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x15, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4668107050209969200 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x15, x18
li x8, 2415919056
amoand.d.aqrl x19, x17, (x8)
fsqrt.s f19, f15, rup
csrrs x19, fflags, x0
andi x18, x20, -1293
fminm.s f19, f14, f14
csrrs x19, fflags, x0
li x10, 2415919034
lb x13, 15(x10)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 12(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x17, x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f14, x18
csrrs x17, fflags, x0
li x10, 2415919054
lh x20, 8(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x14, (x9)
fminm.d f15, f13, f18
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
cpop x15, x18
li x12, 2415919063
sw x13, 12(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x14, x18, 5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x15, x19, 1221
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 60
li x9, 2415919039
amoswap.w x16, x14, (x9)
feq.s x13, f14, f14
csrrs x15, fflags, x0
slliw x16, x17, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rtz
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x15, fflags, x0
mulh x16, x14, x18
sraw x18, x16, x13
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x12)
srlw x16, x14, x20
li x10, 2415919053
amominu.d.aqrl x16, x17, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x18
subw x15, x20, x17
c.addi16sp sp, 16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 26
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x16
cpop x13, x16
fence.i
srli x16, x15, 53
srli x15, x19, 18
fmv.w.x f13, x15
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f14, x16
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919071
fsw f18, 11(x10)
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x16, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x20
c.addi16sp sp, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
addi x20, x18, -204
fence.i
c.mv x19, x13
fltq.s x15, f19, f17
csrrs x18, fflags, x0
binvi x19, x16, 11
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fcvt.l.s x20, f18, rne
csrrs x15, fflags, x0
sh3add.uw x14, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 522859525 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1548943970 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x16
fsgnj.s f20, f14, f19
csrrs x14, fflags, x0
li x12, 2415919033
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x14, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x20, (x12)
fmin.s f15, f20, f15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919067
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x15, (x9)
froundnx.s f14, f13, rne
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 7
fsub.d f16, f18, f20, rup
csrrs x18, fflags, x0
c.ebreak
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
clz x18, x15
mulhu x16, x14, x20
li x2, 2415919057
c.sdsp x20, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x19, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fle.s x16, f15, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x20, x14
fcvt.s.wu f20, x16, rup
csrrs x18, fflags, x0
fcvt.l.d x19, f13, rne
csrrs x18, fflags, x0
fcvt.d.l f14, x17, rtz
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x15, x18
orc.b x14, x20
divw x15, x20, x20
li x11, 2415919040
amomaxu.w.rl x20, x18, (x11)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x19, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x14, 25
fmsub.d f14, f19, f15, f15, rdn
csrrs x17, fflags, x0
fle.d x14, f17, f17
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x13, 10
li x10, 2415919054
lw x16, 16(x10)
li x2, 2415919068
c.sdsp x20, 0(sp)
fsgnjx.s f15, f18, f13
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 7(x8)
csrrs x17, fflags, x0
subw x19, x19, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x17
add.uw x19, x13, x13
fleq.d x17, f17, f18
csrrs x18, fflags, x0
fcvt.w.d x19, f20, rmm
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 4
addw x19, x14, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x17, (x9)
sraiw x16, x20, 3
sh1add.uw x15, x19, x14
c.mv x16, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x15
ori x14, x13, -1977
fence.i
mul x15, x15, x17
li x8, 2415919061
fsd f15, 12(x8)
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x15, -326
li x19, -1 # SDModel boundary_value: integer boundary operand
min x15, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x19, f14, f16
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x16, x18
li x12, 2415919063
amomin.w.aqrl x17, x17, (x12)
fence.i
fmaxm.s f13, f19, f14
csrrs x15, fflags, x0
c.addiw x15, 8
clz x16, x18
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -31
li x8, 2415919041
amomax.w x18, x19, (x8)
srliw x13, x16, 20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
li x8, 2415919032
lb x15, 8(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f15, x14
csrrs x13, fflags, x0
fmul.s f19, f16, f16, dyn
csrrs x17, fflags, x0
fcvt.wu.s x13, f18, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x19, x17
fsgnjn.d f17, f15, f17
csrrs x20, fflags, x0
cpopw x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919057
amomaxu.d.rl x17, x17, (x11)
bset x16, x16, x16
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x8)
csrrs x15, fflags, x0
c.li x16, -32
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f16, x17, rne
csrrs x13, fflags, x0
fmul.d f15, f20, f20, rtz
csrrs x18, fflags, x0
flt.s x16, f13, f17
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rtz
csrrs x13, fflags, x0
li x20, -8337766818288026552
csrrc x20, mtval, x20
binv x20, x19, x20
c.ebreak
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 28
mulw x13, x17, x18
li x12, 2415919068
amoor.w.aqrl x13, x17, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x16, (x8)
li x15, -9223372036854775794
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x16, f16, f20
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x17, fflags, x0
slli x13, x18, 45
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
bclr x20, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rup
csrrs x17, fflags, x0
csrrwi x14, frm, 0
fence.tso
li x9, 2415919034
c.lw x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f20, f19, dyn
csrrs x20, fflags, x0
feq.s x13, f13, f20
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x19, x20
or x13, x15, x20
li x9, 2415919068
amoand.w x16, x20, (x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x14
c.li x15, 7
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x11)
csrrs x17, fflags, x0
fli.d f15, 0.4375
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x13, x17
li x10, 2415919048
fld f13, 13(x10)
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x13, x16, (x9)
andi x19, x13, -1472
fsgnjn.s f14, f15, f15
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x19
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x14, -390
fdiv.s f15, f20, f19, dyn
csrrs x15, fflags, x0
fcvt.lu.d x17, f15, dyn
csrrs x20, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x20, (x8)
fminm.d f15, f13, f14
csrrs x17, fflags, x0
li x18, 1074366672
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x18
li x9, 2415919037
amoadd.d x14, x15, (x9)
c.ebreak
and x14, x19, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x15
addw x16, x16, x20
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 6(x10)
csrrs x18, fflags, x0
sltu x13, x19, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x17
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 3(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f14, f13, f19, f17, rup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x17
fmax.s f16, f14, f15
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 954377987154094272 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5894948579894577003 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x16, f20, f15
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 11(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 56
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 15(x9)
fle.s x20, f17, f18
csrrs x14, fflags, x0
fmax.s f13, f14, f14
csrrs x17, fflags, x0
fcvt.l.s x13, f20, dyn
csrrs x15, fflags, x0
bexti x18, x13, 21
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
fmul.s f15, f18, f16, rdn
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