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
li x13, 0x3981037a287005ee
li x14, 0xb00ab1e002d2576a
li x15, 0x4c759708cd095639
li x16, 0x5f5f61a0ec3a561
li x17, 0xd9fbd2587d663c96
li x18, 0x8878a72ef881594d
li x19, 0x644e764b22c2c9dc
li x20, 0x2995b0c7ced23e84
li x8, 0x42336c7f7c5455cb
fmv.d.x f13, x8
li x8, 0xeaf60b933412c0a5
fmv.d.x f14, x8
li x8, 0x31f2fce532656f78
fmv.d.x f15, x8
li x8, 0xd1f91a33340c170c
fmv.d.x f16, x8
li x8, 0xbc3843727b628f50
fmv.d.x f17, x8
li x8, 0x89298a654df0b7ed
fmv.d.x f18, x8
li x8, 0xb80ab76278eca0a1
fmv.d.x f19, x8
li x8, 0x8c5a620b24147dc6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82ed0bc7591530f2
sd x10, 0(x9)
li x10, 0x238d2b9cc106d14e
sd x10, 8(x9)
li x10, 0xe7be693560d9cb95
sd x10, 16(x9)
li x10, 0x8e4f55a709e6294f
sd x10, 24(x9)
li x10, 0x2b72454f9796294d
sd x10, 32(x9)
li x10, 0x98d25fa87aafcb9f
sd x10, 40(x9)
li x10, 0xb093ea9ab1953b
sd x10, 48(x9)
li x10, 0x6476d058ea651dd7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x13
lui x19, 573440
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 16(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x17
fli.s f14, 0.4375
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 26
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -30
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x20, x18
li x10, 2415919053
li x20, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x14, (x10)
c.li x18, 19
li x11, 2415919071
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x15, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x17, -13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x19, frm, x19
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 11(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 12(x8)
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x17, x13
fmaxm.d f14, f13, f19
csrrs x15, fflags, x0
li x18, -4800356053557148090
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 10
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, -7
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x16
fence.i
fleq.s x18, f15, f13
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x15, x13, 814
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
fnmsub.s f19, f15, f13, f13, rne
csrrs x13, fflags, x0
fence.i
fmaxm.s f13, f15, f13
csrrs x13, fflags, x0
fleq.d x19, f15, f18
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x10)
li x9, 2415919043
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x20, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x13, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rmm
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 0(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x13, 54
li x20, -1 # SDModel boundary_value: integer boundary operand
min x14, x20, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x18, x16, -232
fminm.d f13, f17, f20
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x18
fmaxm.d f13, f13, f16
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x19, x18, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x16
fence i, orw
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x17, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 36
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 6(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x11)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 50
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x20, x19, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x13, x18, -750
li x8, 2415919057
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f14, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 35
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 5(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x14, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x14, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x18, (x10)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x15, (x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x16, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 6
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x13, x18, x13
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x18, (x10)
fmax.s f19, f18, f18
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 9(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x17, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x19
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x13, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x11, 2415919056
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x18, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 9
fli.s f18, inf
csrrs x18, fflags, x0
li x17, 2935234465482413018
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x14, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x19, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x13, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 25
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f18, f13, f15
csrrs x17, fflags, x0
fli.s f13, 0.3125
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 46
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 8
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
lui x19, 53248
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x12, 2415919041
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x17, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x17, (x9)
fmaxm.s f20, f14, f18
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 3(x8)
fmaxm.d f20, f17, f20
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fminm.d f17, f13, f16
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rne
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 10(x11)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x19, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 5(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x14, (x8)
fmaxm.s f17, f14, f19
csrrs x16, fflags, x0
fmadd.s f14, f13, f13, f13, rup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x16, x16, x16
fmaxm.d f19, f20, f19
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
fleq.d x19, f20, f16
csrrs x13, fflags, x0
c.li x20, -10
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919061
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x16, cycle, 20
fence ow, o
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 28
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x14
fli.d f19, 0.25
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x18, x13, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 15(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x14, 46
fmul.d f18, f18, f18, rne
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x13, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, dyn
csrrs x15, fflags, x0
fmaxm.d f19, f20, f14
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x19, f13, f17
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rtz
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x20, 47
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 2(x11)
csrrci x13, cycle, 20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x17, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x19
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x16, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x19, 33
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f15, f13, f18
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 7(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x16, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x15, 57
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
fltq.d x18, f13, f18
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f19, f13, f14
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x15, x20, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x17
fmaxm.d f16, f17, f16
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rne
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 14(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x13
c.nop
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
fltq.s x19, f16, f15
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x13, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 27
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x14, -1936
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 16(x10)
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x10)
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 28
fli.d f17, 1.25
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3161014296 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3924639113 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -1656
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 49
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 2
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x20, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x16, (x11)
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x15, f13, f16
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x15
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 14(x12)
fminm.d f15, f16, f19
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x15, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
c.lui x13, 0x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x15, (x11)
lui x16, 974848
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x15
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x13, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rne
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x19, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x13, 28
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 52
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 6
fltq.s x19, f20, f14
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 14
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 60
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x14, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x16
li x12, 2415919032
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x20, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x12)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
or x19, x15, x19
fence.tso
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x17, x17
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 10(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 1(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919054
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x18, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 32
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 10
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, dyn
csrrs x20, fflags, x0
fence r, o
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x13, x15, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 14
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x15, x18, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x19, (x11)
li x19, 9164037246258636711
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x19
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 9(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x15, f20, f20
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x18, x17, 1876
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x19, (x12)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f19, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x14, (x9)
lui x18, 180224
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 15
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 18
flt.d x14, f13, f13
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x15, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x18, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x17
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 9(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f19, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f19, f19, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x18
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 15(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x13, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x20, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x17, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x15
fdiv.d f19, f16, f16, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x18, f20, f18
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
fminm.s f17, f14, f17
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
fleq.s x18, f20, f15
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -227558218848115564 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -834323203201933936 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, dyn
csrrs x15, fflags, x0
li x10, 2415919034
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 10(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x17, -1295
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 34
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 26
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 5(x8)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 13(x10)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 8(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 10(x9)
csrrs x19, fflags, x0
li x12, 2415919050
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x13, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x17, x19
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 8(x11)
csrrs x13, fflags, x0
lui x15, 479232
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 27
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 3(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x17, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, rup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
and x16, x19, x16
lui x14, 8192
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 57
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x13, x15, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 16
fence.tso
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 2
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x14
fleq.s x20, f16, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x19, x20
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x17, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x17
fmaxm.d f18, f14, f13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x17, x19
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x12)
fle.d x15, f18, f18
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 720
fli.s f14, 2.5
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
c.lui x14, 0xfffef
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x15, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x11, 2415919059
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x20, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 13(x9)
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x17, 499
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 3(x8)
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 13(x10)
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x14, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x19, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 0
fmaxm.s f13, f17, f17
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fdiv.d f20, f20, f20, rne
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
fsgnj.s f16, f17, f17
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1917
li x11, 2415919065
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x19, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x20, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x17, x20, -1103
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x20, 54
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x15, 34
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 21
fminm.s f14, f18, f17
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 41
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x20, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f18, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x13, x17, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 62
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x13, 205
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919071
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x13, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 39
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x18, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x16, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 58
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x19, 54
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x18, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x16, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x19, x13, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x13, x13, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x13, mscratch, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 8(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f17, f14, f14, f14, rup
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