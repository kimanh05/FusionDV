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
li x13, 0xb0825587173cbf71
li x14, 0x77ff7e31f0cfc465
li x15, 0x8862de0b1d3df827
li x16, 0x99f574c41075f56b
li x17, 0x79af54753237f458
li x18, 0x1ea821cac05be12a
li x19, 0x90aa135a5efa3ba4
li x20, 0x9cf94fb1be9146ab
li x8, 0x6a7947affe3e1ed0
fmv.d.x f13, x8
li x8, 0xa7f4dd142e5b626f
fmv.d.x f14, x8
li x8, 0x4b14233d2f3c5a75
fmv.d.x f15, x8
li x8, 0xb2a015b8e6eee42c
fmv.d.x f16, x8
li x8, 0xc820210cb72c85e
fmv.d.x f17, x8
li x8, 0xfcff545c1fc0764c
fmv.d.x f18, x8
li x8, 0xe60e13b169d2206
fmv.d.x f19, x8
li x8, 0xd35598d072e1a6de
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca4f51850c3864cb
sd x10, 0(x9)
li x10, 0xd29ab2520daf1983
sd x10, 8(x9)
li x10, 0xbad4a51b90fd0a39
sd x10, 16(x9)
li x10, 0x74301e95610abf39
sd x10, 24(x9)
li x10, 0xf10eb8f374ea4303
sd x10, 32(x9)
li x10, 0x440ed915104dcd9f
sd x10, 40(x9)
li x10, 0xd82fdeb16ff07e0b
sd x10, 48(x9)
li x10, 0x4c50a4e92cc4d304
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.ebreak
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x17, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x14, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f14, f20
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3586222622 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fleq.s x13, f14, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 894
li x18, 1 # SDModel boundary_value: integer boundary operand
minu x20, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rne
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x16, x19, 2023
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x15, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x13, x13
flt.s x13, f14, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x13
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x19
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -1989
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x13, -535
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x15
li x9, 2415919060
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x20, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x14, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x13, (x12)
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x14, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x17, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x14, (x12)
li x14, -6303126395972647595
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x17, 427
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x19, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2410624058162029406 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5600083409346446920 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x16, -625
fence.i
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x17, x15
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x8)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 6
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x16
flt.d x19, f14, f14
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x10)
csrrs x20, fflags, x0
fminm.d f16, f19, f16
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x14, x14, 38
fltq.d x17, f20, f14
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x19, x17, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 16(x11)
csrrs x20, fflags, x0
csrrsi x13, dpc, 23
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 272
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x17, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x19
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 2(x9)
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 0(x10)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 7(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
or x17, x20, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 0(x12)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x17
fmaxm.d f18, f19, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 15(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 22
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x14, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 18
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x14, x19, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f19, 1.5
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x16, -617
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x14, (x9)
flt.s x20, f15, f15
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919052
li x19, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x10, 2415919064
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x17, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x16, (x9)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 15(x11)
li x9, 2415919065
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x15, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x20, x17
fminm.d f20, f14, f17
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x17, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fmaxm.d f14, f17, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x14, x13, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1396
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 3(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x10)
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 8(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rdn
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x13, (x11)
fminm.s f14, f19, f17
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 10(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, 12
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x12)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 6(x10)
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x19, 49
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f14, f15, f18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, 3
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, frm, x19
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 12(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x17, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 7
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x19, x17
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x18, f15, f15
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x18, (x11)
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x8, 2415919055
li x15, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x18, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, 1531
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x12)
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 332
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x16, x20
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 8(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x13, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3876851761200179281 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4586600079624340056 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 8(x12)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x17, f17, f17
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x18
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x15, x20
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x13, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 15
li x10, 2415919063
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x10)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x17, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 44
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 0(x10)
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 54
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919061
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x20, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x9)
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 3(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x19, x15, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x19, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 0(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 5(x12)
fminm.d f17, f13, f16
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x15, -882
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 8
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x14, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x16, x16, 254
fli.d f17, 0x1.0p-4
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 48
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 9
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x15, (x9)
fminm.s f16, f13, f17
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 38
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x12)
fmadd.d f13, f16, f16, f14, rmm
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x20, x15
li x11, 2415919035
li x13, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 0(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rup
csrrs x19, fflags, x0
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f15, f15, f14
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x13, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
fltq.d x20, f16, f16
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 22
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 11
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 18
fltq.d x13, f18, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 5
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1103
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x20, x17, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
fsub.s f17, f15, f15, dyn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x20
c.li x19, 10
fleq.d x14, f14, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x13, x15, 1039
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x15
lui x18, 61440
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x17, 24
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 1(x11)
fminm.s f18, f20, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x19
fnmsub.s f15, f14, f14, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x20, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x18, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 40
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 3(x11)
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x18, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x14, x13, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x18, x17, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x19, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x20, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x19, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x17, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x15, (x10)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x19, 57
fminm.d f19, f17, f19
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x16, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 5
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x16, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fmaxm.s f13, f19, f18
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x18, x14
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 2(x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, 950
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x18
li x12, 2415919035
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x17, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
or x13, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x16, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 894
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x20, 12
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x14, (x12)
c.li x16, -6
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x15, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 21
csrrsi x19, mtval2, 23
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x17
fminm.s f19, f19, f20
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x20, x16, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -124
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fleq.s x13, f17, f20
csrrs x20, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, dyn
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x16, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x18, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x19, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f13, f15, f15
csrrs x13, fflags, x0
fli.s f17, 2.5
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x19, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x18, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x15, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x9, 2415919036
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x14, (x9)
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x20, x13
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 10(x11)
fleq.d x14, f15, f20
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x13, -489
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x16
fli.d f19, 32768.0
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, 2415919036
li x16, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x20, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
li x12, 2415919046
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x17, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, -1417
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x17
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x14, f14, f19
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 4(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rmm
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x20, fflags, x0
fminm.d f17, f16, f15
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rne
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x15
fence.tso
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x19, x17, x19
fltq.s x20, f20, f13
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x18, 0x3
fminm.s f17, f19, f14
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x17, 47
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x15, (x12)
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 549890793 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2197633735 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x19
fminm.s f13, f15, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x20
li x8, 2415919049
li x20, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -22
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x19, x20, x13
fmaxm.d f18, f20, f15
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 40
fle.s x17, f20, f20
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 15(x10)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x19, (x10)
fence.i
fence r, ior
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, dyn
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 7
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x18, x17, 17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 42
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f18, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x18, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x19, x19
fmul.s f18, f17, f17, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f18, f18, f18
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x19, 49
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x18, (x11)
li x11, 2415919042
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x18, (x11)
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x13
fleq.d x13, f15, f13
csrrs x19, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 1(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x19, x14, -1672
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x15, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 433643611 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1529843216 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 14(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 15(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x17, x19
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
csrrwi x14, fflags, 4
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -408643580556699369 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fmaxm.d f15, f13, f14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x14, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x17, fflags, x0
fltq.s x16, f15, f14
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 9(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence o, or
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x14
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 0(x9)
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 42
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f20, f13, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 44
li x8, 2415919053
li x15, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x18, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x20, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 8(x9)
fleq.s x15, f15, f20
csrrs x15, fflags, x0
flt.s x14, f20, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rmm # Post data-sensitive cleanup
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