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
li x13, 0x6c0ca577cfde9b21
li x14, 0xdfaace7b91d33a13
li x15, 0x4954c1ec3b324538
li x16, 0x8de7e22baab5bb6f
li x17, 0x15f4f274b4def6c9
li x18, 0x8e7198eb3cbedb6a
li x19, 0x70bba06e7d060499
li x20, 0xb9951244fb7bdb66
li x8, 0x3f8a7423550fff9f
fmv.d.x f13, x8
li x8, 0xefac039fb03414b5
fmv.d.x f14, x8
li x8, 0xd4175a050f466fda
fmv.d.x f15, x8
li x8, 0xf56b39278237301f
fmv.d.x f16, x8
li x8, 0x1adad7d3ee2570c6
fmv.d.x f17, x8
li x8, 0x7c45484482ea4f3c
fmv.d.x f18, x8
li x8, 0x712f20100962a3a4
fmv.d.x f19, x8
li x8, 0xd228cc3b8fac759d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x10514b4f922ba18f
sd x10, 0(x9)
li x10, 0x2eb96ff0ce2b2fb8
sd x10, 8(x9)
li x10, 0x3415b97cb07eeede
sd x10, 16(x9)
li x10, 0xf1586322563462da
sd x10, 24(x9)
li x10, 0x2445fe75b4bd7316
sd x10, 32(x9)
li x10, 0x38ace16c3337628e
sd x10, 40(x9)
li x10, 0xbe7179a6d6b3d346
sd x10, 48(x9)
li x10, 0x57e27571634706df
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, 1718
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x20, x14, x19
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x18, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 3(x9)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x15, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x13, x16, 51
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x14, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 4
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x17, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x16, -1167
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
fmaxm.d f19, f15, f15
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x20
li x9, 2415919038
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x16, (x9)
fleq.d x16, f15, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 6(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x19, f16, f16
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 62
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x15, x16, (x12)
fli.s f15, 32768.0
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x20, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x14, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f20, f16, f16, f19, dyn
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x16, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rmm
csrrs x20, fflags, x0
fence.i
fmaxm.d f19, f15, f15
csrrs x13, fflags, x0
fminm.s f17, f13, f13
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x16, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x18, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x18, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 2(x8)
csrrs x19, fflags, x0
fleq.d x13, f16, f17
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x20, (x8)
csrrsi x16, dcsr, 30
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 7(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3436943551 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x20, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x15, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x19
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x20
c.ebreak
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x20, x18, -674
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 54
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x19, f16, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x18
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x17, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
and x15, x18, x17
c.li x19, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x19, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x17, x16
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x16, -887
lui x16, 348160
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x19
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rdn
csrrs x19, fflags, x0
fminm.d f17, f17, f15
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x18, (x8)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x13, x14, -1438
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
max x15, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x13, f18, f17
csrrs x20, fflags, x0
li x10, 2415919043
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x17, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x14, -4
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x18, 38
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x15, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 42
fltq.d x16, f16, f15
csrrs x17, fflags, x0
fleq.s x20, f13, f17
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f14, f19, f19, f20, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x14, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 31
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3733558462 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1040920982 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f14, f16, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f19, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f13, f13, f13, f16, rne
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 10(x10)
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x14, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x16, (x8)
c.ebreak
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence r, orw
fleq.s x18, f20, f19
csrrs x18, fflags, x0
c.lui x15, 0xfffef
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 43
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x20, x19
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rmm
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x14, x20, x20
li x8, 2415919042
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x16, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x13
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x16, (x8)
fnmsub.d f14, f18, f20, f20, dyn
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x17, 466
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 58
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, -29
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3827523336238205026 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x16, 16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 40
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x14, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 2
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x18, x15, 10
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1755
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x17, 30
li x10, 2415919037
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f18, f15, f17, f17, rne
csrrs x16, fflags, x0
fltq.s x13, f20, f16
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919062
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 26
li x14, 0 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rmm
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 3(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 11(x10)
fleq.d x13, f14, f19
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x13, 13
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x15, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
fli.d f19, 1.5
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
fadd.d f16, f15, f15, rtz
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 27
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x13
fence.tso
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 2(x12)
csrrs x18, fflags, x0
li x11, 2415919032
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 6(x10)
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x17, x16, (x10)
flt.s x13, f18, f18
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x19, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x16, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 27
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x13, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x20, x17, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x17, x19, x14
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 7(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x18, (x10)
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, 2019
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x20, 62
fnmadd.s f17, f16, f16, f16, rtz
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x17, x16, (x12)
fmadd.d f14, f13, f15, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x13, 52
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fli.s f19, 0.25
csrrs x14, fflags, x0
fmaxm.d f13, f18, f16
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, 12
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x14, x19, 434
fmadd.s f13, f17, f17, f20, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x10, 2415919060
li x17, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x14, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x20, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x16, 57
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
minu x14, x14, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x14, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x15, x13
fmaxm.s f17, f13, f19
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 0(x10)
csrrwi x16, fflags, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.tso
fli.d f18, 0x1.0p-15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x17, x15, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rdn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 5(x11)
csrrci x14, dcsr, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 22
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x18, -1403
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fleq.d x18, f20, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6346651003442405480
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, instret, x18
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x8)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 9(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x15, -1708
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 907
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x16, 45
c.ebreak
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x14, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x16, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x19, fflags, x0
fmadd.s f13, f13, f13, f14, rup
csrrs x17, fflags, x0
fminm.s f13, f17, f17
csrrs x16, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x19, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x18
fltq.d x15, f18, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
fminm.d f14, f13, f15
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x15, 46
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x15, x15
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x14, (x9)
c.li x17, -16
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 7(x9)
fminm.s f20, f13, f20
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x16, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x13, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f14, 0x1.0p-7
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
min x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 7963616236656503544
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
min x16, x20, x19
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, dyn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x13, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x16
c.lui x15, 0x10
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
min x16, x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x17, 2042
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 11(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x20, (x12)
c.lui x14, 0xfffff
li x19, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 16(x9)
csrrs x17, fflags, x0
c.lui x17, 0x1b
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
li x11, 2415919066
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x15, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
add x18, x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 59
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x13, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x16, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rne
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 6(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x17
fnmsub.s f14, f15, f15, f19, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 13
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, -8
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x15, (x11)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x14
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 3(x11)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 10(x9)
fltq.s x16, f18, f17
csrrs x20, fflags, x0
li x9, 2415919033
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x12, 2415919033
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x15, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x14, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x20, x18
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 1998
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f15, f18, f20, f20, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x14, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x17, x16
fsgnj.s f18, f20, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919067
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x18, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x18
lui x19, 712704
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x14
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 14(x9)
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x20, 101
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x19, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x13, x17
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9060282437701427461 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 478332573611086017 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x18, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x20, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x16, 2
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x14, fflags, x0
fadd.d f15, f17, f17, rtz
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 17
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 9(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x15, x13, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
c.li x17, -28
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -1145
fence.i
c.ebreak
fmaxm.s f17, f14, f15
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x13
fence.i
li x18, -1686741169632995737
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, mscratch, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x19, (x12)
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x18, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1320
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2130089804275602726 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8802549686953374931 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rtz
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 60
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x10, 2415919050
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fence o, r
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 2(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1044378974 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3862342297 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x19, fflags, x0
fmaxm.s f19, f18, f17
csrrs x17, fflags, x0
fli.d f20, 0.5
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x16, (x11)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 8(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, 26
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x15, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x13
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 6(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x19, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 52
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x17, (x12)
lui x20, 61440
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x16, x20
fminm.s f14, f14, f16
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x15, (x9)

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