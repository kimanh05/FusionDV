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
li x13, 0x56776d195831e2d7
li x14, 0x2123fdeb24da248c
li x15, 0xa965d2178c87105f
li x16, 0xfc2db0f96ce2303d
li x17, 0xd4330183e3a30e5b
li x18, 0xcc4c117bad73f940
li x19, 0x918fc7983b5d5d89
li x20, 0x1a4a9c4b6ec00864
li x8, 0xda3a33303a67311
fmv.d.x f13, x8
li x8, 0xb468b95e37e823e8
fmv.d.x f14, x8
li x8, 0xb8cdb3d02a0b9319
fmv.d.x f15, x8
li x8, 0x733270b96678afc5
fmv.d.x f16, x8
li x8, 0x5e47d9d9baf5e9dc
fmv.d.x f17, x8
li x8, 0x896388954477b126
fmv.d.x f18, x8
li x8, 0x8ff1146a650eb2e3
fmv.d.x f19, x8
li x8, 0x39642979698a49cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a7e17d9bb0367de
sd x10, 0(x9)
li x10, 0x82923bd88fbe8b41
sd x10, 8(x9)
li x10, 0xdfb7b27c485657b0
sd x10, 16(x9)
li x10, 0x171a7c66d60c1f92
sd x10, 24(x9)
li x10, 0x69d8067cebfe22ae
sd x10, 32(x9)
li x10, 0xaa6ac2b1c7bbb0fe
sd x10, 40(x9)
li x10, 0x891e5d9679eed579
sd x10, 48(x9)
li x10, 0x64e3f3d3b52a2991
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fminm.d f13, f20, f19
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 28
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 15(x10)
fround.s f19, f19, rne
csrrs x16, fflags, x0
fadd.d f15, f14, f14, rtz
csrrs x18, fflags, x0
ctzw x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 24
li x17, -7383369825146617496
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f16, f18, f19, f13, dyn
csrrs x13, fflags, x0
fnmadd.d f16, f13, f14, f20, rup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 476
c.sub x14, x15
mulhsu x14, x15, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x15
li x8, 2415919044
fsd f13, 13(x8)
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
mulhu x19, x13, x20
li x9, 2415919040
amomin.w.aq x19, x16, (x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srai x13, 56
c.mv x17, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x19, f19, rne
csrrs x13, fflags, x0
sh1add x18, x15, x18
clz x19, x15
slliw x17, x20, 0
li x10, 2415919037
c.sd x15, 16(x10)
sh2add x17, x15, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x13, f17, f14
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x20, (x8)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 61
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919063
amoadd.w.aq x16, x19, (x10)
fmadd.s f15, f13, f14, f16, dyn
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 3(x8)
lui x13, 348160
sext.b x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x18
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x9)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x20, -61
li x10, 2415919048
flw f14, 15(x10)
csrrs x19, fflags, x0
fleq.s x17, f15, f15
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f17, 0.3125
csrrs x20, fflags, x0
srai x17, x17, 33
li x8, 2415919068
c.ld x14, 8(x8)
fmul.s f13, f14, f20, rtz
csrrs x13, fflags, x0
fleq.s x19, f17, f17
csrrs x16, fflags, x0
fli.d f15, 0x1.0p-8
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919060
amoswap.d.rl x13, x18, (x12)
bexti x15, x14, 47
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x16, x15, 1790
srlw x20, x19, x18
fltq.d x20, f15, f15
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x11)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x13
fsgnjn.d f18, f18, f18
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x19
fence.i
froundnx.s f20, f20, rtz
csrrs x18, fflags, x0
li x12, 2415919067
amomaxu.w.aqrl x19, x13, (x12)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x12)
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
min x16, x17, x14
sh2add x20, x19, x18
sext.h x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
li x10, 2415919046
lw x17, 3(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x19, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f20, f19, f20
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x13, (x9)
sra x15, x20, x16
fmaxm.d f15, f14, f16
csrrs x16, fflags, x0
c.ebreak
li x12, 2415919046
amomaxu.w.aqrl x17, x16, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x13, x17
li x11, 2415919072
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x18, (x11)
fmsub.d f18, f17, f17, f17, rne
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x13
fcvt.l.d x20, f15, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x13
li x9, 2415919051
lbu x17, 15(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f17, f16, f17, f13, rtz
csrrs x17, fflags, x0
fadd.d f14, f15, f15, rdn
csrrs x13, fflags, x0
li x10, 2415919045
amominu.d.aqrl x18, x13, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 11
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 15(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
sllw x13, x15, x19
li x10, 2415919057
amominu.w x15, x19, (x10)
li x8, 2415919057
sw x15, 0(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 25
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x14
fli.d f14, 0.375
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x13
li x9, 2415919048
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x14, (x9)
li x11, 2415919066
amominu.d.aq x13, x17, (x11)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x19
c.add x20, x20
li x10, 2415919044
amoor.d.aqrl x18, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x10)
fsgnj.s f14, f20, f20
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x14, x18, x14
c.slli x19, 29
addiw x18, x16, -258
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6141934945084002868 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3215090161065582297 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add x13, x19, x18
li x12, 2415919036
amoor.w x20, x14, (x12)
li x8, 2415919033
fsw f20, 5(x8)
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x18, fflags, x0
fltq.d x16, f20, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmv.x.d x15, f16
csrrs x19, fflags, x0
fmaxm.s f14, f18, f18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x14, (x8)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x13, (x12)
fmadd.s f13, f14, f19, f20, rtz
csrrs x15, fflags, x0
srliw x16, x19, 18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x13
fcvt.s.wu f15, x15, dyn
csrrs x16, fflags, x0
fminm.d f19, f16, f16
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 7(x9)
csrrs x14, fflags, x0
c.srli x15, 35
addi x13, x15, 1007
li x9, 2415919072
amoand.w.aqrl x18, x19, (x9)
li x8, 2415919039
amoadd.w.rl x19, x14, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x19
fcvt.d.lu f17, x17, dyn
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x18, (x10)
slli x13, x16, 18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 23
fmsub.d f13, f13, f17, f20, dyn
csrrs x14, fflags, x0
fdiv.s f13, f19, f16, rne
csrrs x16, fflags, x0
fleq.d x17, f18, f19
csrrs x13, fflags, x0
sraiw x20, x15, 24
sraiw x14, x15, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
divuw x19, x16, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x16, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x16, x14
remw x19, x18, x14
max x15, x15, x19
fle.d x20, f17, f13
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x17
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 17
fle.s x18, f13, f13
csrrs x13, fflags, x0
fdiv.d f13, f18, f18, rmm
csrrs x15, fflags, x0
li x8, 2415919070
lhu x14, 4(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x9, 2415919040
c.sw x13, 12(x9)
fltq.s x19, f17, f20
csrrs x14, fflags, x0
c.slli x14, 44
feq.s x14, f15, f15
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x20, x19, x17
fcvt.l.d x20, f15, rup
csrrs x14, fflags, x0
c.addw x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919071
c.ldsp x16, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x17
fround.d f20, f16, rne
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f14, f15, rtz
csrrs x14, fflags, x0
li x11, 2415919058
sb x16, 16(x11)
c.nop
li x12, 2415919061
sb x17, 3(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fcvtmod.w.d x19, f17, rtz
csrrs x14, fflags, x0
li x11, 2415919072
amoand.w.rl x13, x15, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 25
addw x16, x13, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f17, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
minu x19, x16, x15
fsgnjx.s f20, f18, f20
csrrs x20, fflags, x0
mulh x14, x16, x16
li x12, 2415919043
amomax.d.aq x15, x20, (x12)
fsgnjn.d f18, f14, f17
csrrs x20, fflags, x0
fence irw, i
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x18, x17, 520
fleq.d x19, f14, f18
csrrs x18, fflags, x0
li x11, 2415919042
ld x17, 6(x11)
fcvt.wu.d x15, f19, dyn
csrrs x19, fflags, x0
clzw x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x14
lui x14, 995328
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919055
amominu.d x13, x14, (x9)
li x2, 2415919059
c.ldsp x17, 8(sp)
li x9, 2415919056
fsw f20, 0(x9)
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x20, (x11)
li x10, 2415919045
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x14, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
c.addw x15, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
bext x19, x16, x19
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x12)
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x17
fmul.d f13, f14, f20, rne
csrrs x16, fflags, x0
addw x15, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x18, f17, f16
csrrs x17, fflags, x0
sllw x16, x19, x16
fnmsub.s f19, f15, f16, f14, rne
csrrs x15, fflags, x0
fcvt.s.wu f14, x16, dyn
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
xori x13, x17, 491
li x8, 2415919072
amomin.d.rl x15, x13, (x8)
feq.d x19, f19, f19
csrrs x18, fflags, x0
sext.h x18, x16
li x10, 2415919053
c.sw x14, 0(x10)
srlw x15, x20, x16
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 1(x11)
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x15, x14, x13
li x17, -6782871514637006161
csrrc x15, mscratch, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x18
c.mv x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x15, x14, 11
li x9, 2415919040
amominu.w.aqrl x13, x14, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
sh1add x19, x15, x20
li x9, 2415919060
c.lw x13, 12(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x18, 6
cpop x18, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 12
addiw x17, x20, 1561
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5129981315246279925 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 9(x11)
slliw x18, x14, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x19, 1030
c.nop
li x8, 2415919065
amominu.d.rl x15, x13, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rtz
csrrs x19, fflags, x0
c.mv x17, x14
mulhsu x20, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x20, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rmm
csrrs x19, fflags, x0
divw x17, x14, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
divw x17, x18, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
max x15, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x15, x15, 48
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 56
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x15, (x9)
c.addiw x17, -30
max x19, x19, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x20
and x18, x18, x14
li x2, 2415919051
c.ldsp x15, 16(sp)
li x10, 2415919037
amomaxu.w.aqrl x17, x19, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x17, x14, -608
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f17, f13, f18, f18, rne
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x16, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x17, x19, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x17, fflags, x0
c.addw x14, x14
c.srli x15, 1
fclass.s x18, f18
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 2(x8)
fmul.s f20, f13, f17, rdn
csrrs x18, fflags, x0
slt x17, x13, x17
sraiw x15, x18, 14
li x10, 2415919065
fld f16, 12(x10)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x19, -1969
li x8, 2415919057
sh x13, 0(x8)
fcvt.s.lu f15, x20, rmm
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
fcvt.d.w f14, x15
csrrs x19, fflags, x0
fleq.s x13, f16, f15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x16, x17, x20
c.nop
fsqrt.s f17, f20, rtz
csrrs x17, fflags, x0
c.li x19, -5
slli x16, x18, 31
and x17, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, dyn
csrrs x19, fflags, x0
sraiw x15, x15, 25
ori x17, x14, 561
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rmm
csrrs x16, fflags, x0
ctz x20, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
min x13, x20, x18
sllw x17, x16, x17
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x19
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x17, x16
fence.i
fmsub.s f13, f16, f20, f14, dyn
csrrs x19, fflags, x0
fnmsub.d f18, f15, f19, f15, rne
csrrs x13, fflags, x0
li x12, 2415919035
lwu x17, 14(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
mulhsu x15, x16, x13
li x10, 2415919037
lh x14, 14(x10)
csrrwi x16, dscratch1, 12
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -31
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x20, fflags, x0
li x9, 2415919038
c.sw x13, 12(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x14, x20
sext.h x13, x20
or x14, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f18, x18
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x17, fflags, x0
fmaxm.d f16, f18, f14
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x20
add.uw x19, x18, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -27
fcvt.d.w f15, x13
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x20, (x9)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 11(x8)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 41
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x13, 533
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 15
li x9, 2415919045
amoswap.w.rl x16, x14, (x9)
fcvt.l.s x16, f19, dyn
csrrs x19, fflags, x0
fminm.d f13, f15, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 1(x8)
csrrs x19, fflags, x0
fcvt.wu.d x15, f17, rmm
csrrs x16, fflags, x0
froundnx.s f20, f15, rdn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x20
li x2, 2415919054
c.sdsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f19, f13, f16
csrrs x20, fflags, x0
bset x13, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1474864067 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1345364019 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x20, x13
fround.d f16, f18, rtz
csrrs x17, fflags, x0
c.ebreak
slt x13, x16, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
sh2add.uw x14, x16, x18
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x20
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 7(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x17
fmin.s f17, f13, f19
csrrs x19, fflags, x0
li x11, 2415919057
c.sw x15, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sllw x19, x16, x18
fmaxm.d f18, f14, f15
csrrs x16, fflags, x0
c.mv x15, x14
li x9, 2415919036
amomin.d.aqrl x20, x17, (x9)
li x12, 2415919051
amoswap.d.rl x19, x17, (x12)
sext.h x18, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
min x17, x13, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ctzw x13, x14
fle.s x15, f18, f18
csrrs x16, fflags, x0
fmadd.s f19, f18, f15, f19, rup
csrrs x20, fflags, x0
fcvt.s.wu f18, x18, rmm
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x16
sh1add.uw x19, x14, x13
fli.s f13, 0.25
csrrs x14, fflags, x0
li x2, 2415919046
c.swsp x17, 12(sp)
fltq.d x13, f13, f19
csrrs x16, fflags, x0
fcvt.l.d x19, f15, dyn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x15, fflags, x0
srli x16, x19, 57
fmv.x.d x17, f18
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 55
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x14, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
c.or x13, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x18
sltiu x17, x20, 1024
xor x16, x18, x17
fclass.s x15, f20
csrrs x14, fflags, x0
fmaxm.s f16, f16, f17
csrrs x15, fflags, x0
fcvt.d.w f17, x18
csrrs x15, fflags, x0
c.nop
csrrwi x18, mtval, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f14, x18, dyn
csrrs x16, fflags, x0
fmul.d f13, f18, f18, rtz
csrrs x16, fflags, x0
li x11, 2415919049
amomaxu.w.aq x16, x18, (x11)
li x8, 2415919060
lw x20, 16(x8)
c.and x13, x15
fsgnj.s f14, f15, f20
csrrs x15, fflags, x0
ctzw x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x19, (x9)
fsqrt.s f18, f19, rdn
csrrs x13, fflags, x0
binvi x14, x14, 22
fsgnjn.s f20, f15, f20
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x15, f20, f14
csrrs x19, fflags, x0
sh3add x19, x13, x19
srlw x19, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f20, f19, rne
csrrs x14, fflags, x0
sraw x14, x15, x16
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 3(x9)
csrrs x15, fflags, x0
minu x16, x18, x14
ori x13, x14, -1709
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x20, (x8)
div x18, x18, x13
fclass.d x16, f17
csrrs x19, fflags, x0
li x10, 2415919036
c.ld x13, 0(x10)
sub x20, x20, x13
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 22
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 5(x8)
li x9, 2415919043
lw x17, 14(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x18, f19, f20
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x18, x17, x18
fence.i
li x8, 2415919060
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x15, (x8)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 9
li x12, 2415919042
c.ld x14, 16(x12)
fcvt.wu.d x19, f20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x14, x14
li x8, 2415919055
flw f20, 3(x8)
csrrs x16, fflags, x0
orc.b x16, x20
li x2, 2415919068
c.ldsp x15, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add.uw x15, x16, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 59
slt x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x15, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x14, x19
fsub.s f14, f18, f20, dyn
csrrs x15, fflags, x0
and x13, x18, x19
fli.d f17, 1.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x18
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f18, f18, f16
csrrs x19, fflags, x0
sh2add x17, x13, x18
max x19, x15, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x8, 2415919039
amoswap.d.rl x15, x19, (x8)
fsgnj.s f13, f13, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
bset x18, x20, x15
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x17
bseti x13, x20, 14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, rne
csrrs x13, fflags, x0
li x8, 2415919062
amomaxu.d.aq x19, x13, (x8)
xori x13, x13, -1382
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x14, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x13, -849
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x17, fflags, x0
min x17, x20, x14
slt x14, x17, x13
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x20, x14
sub x15, x13, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 9(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 30
slli x19, x16, 61
zext.h x19, x16
li x10, 2415919060
fsd f17, 16(x10)
csrrs x15, fflags, x0
fcvt.l.d x13, f16, rdn
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rdn
csrrs x13, fflags, x0
bclri x14, x20, 31
li x10, 2415919052
amoadd.w.aqrl x16, x18, (x10)
fcvt.s.d f13, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 10(x8)
xori x16, x17, 6
fence.i
c.subw x13, x14
fround.s f20, f19, dyn
csrrs x20, fflags, x0
fsgnj.s f18, f16, f20
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 11
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x15, x13, 1009
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x18, (x9)
mulw x19, x19, x14
sraw x14, x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x14, x14, 754
li x9, 2415919068
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x14, (x9)
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, -642
li x8, 2415919055
c.sw x13, 0(x8)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x9)
csrrs x20, fflags, x0
li x12, 2415919052
lw x18, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x15, x20, -584
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x18, (x10)
flt.s x17, f18, f13
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x15
li x11, 2415919038
c.lw x15, 0(x11)
c.sub x15, x14
fcvt.wu.s x18, f15, rne
csrrs x19, fflags, x0
li x11, 2415919053
amomin.d x18, x17, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
bset x13, x16, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x14, (x8)
li x12, 2415919035
lh x19, 6(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
sext.b x16, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x15, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 16(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
c.slli x17, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x15, 2
li x12, 2415919041
ld x17, 1(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 35
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x14, (x9)
li x11, 2415919062
lh x18, 9(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
clz x18, x19
li x12, 2415919062
fsd f17, 2(x12)
csrrs x18, fflags, x0
fclass.s x18, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x14, x18, x19
c.srli x14, 59
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 58
c.add x13, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 16(x10)
bext x14, x18, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rne
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x18, (x12)
fsgnjn.d f17, f15, f15
csrrs x14, fflags, x0
fcvt.d.w f15, x20
csrrs x14, fflags, x0
fsub.d f20, f16, f19, rdn
csrrs x20, fflags, x0
li x9, 2415919042
lbu x13, 0(x9)
c.li x17, -9
fsgnj.s f13, f14, f16
csrrs x14, fflags, x0
binv x20, x16, x14
li x9, 2415919058
lwu x18, 11(x9)
mul x14, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x17, f18, f18
csrrs x20, fflags, x0
li x8, 2415919046
lhu x19, 14(x8)
sh3add.uw x14, x17, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x18, (x10)
fcvt.w.s x13, f15, rtz
csrrs x17, fflags, x0
li x10, 2415919043
flw f16, 8(x10)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3863675211 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
and x19, x19, x13
fltq.d x17, f20, f20
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, 11
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 14(x11)
divu x13, x17, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x20, fflags, x0
li x10, 2415919054
lh x16, 0(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 642853084 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 716772789 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f16, f15, f14
csrrs x20, fflags, x0
li x8, 2415919044
sb x14, 15(x8)
fmul.s f13, f14, f14, dyn
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 2(x8)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x12)
slt x19, x16, x14
subw x17, x14, x13
c.andi x13, 22
fminm.d f15, f20, f13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.d f19, f20, rmm
csrrs x17, fflags, x0
fmaxm.s f13, f16, f15
csrrs x16, fflags, x0
li x2, 2415919056
c.swsp x18, 0(sp)
srl x13, x15, x14
divu x15, x13, x19
bext x19, x20, x15
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 12(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x14, x14, -1685
add.uw x18, x20, x17
fcvt.d.lu f14, x18, rne
csrrs x19, fflags, x0
li x11, 2415919069
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x18, (x11)
binv x19, x18, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x14, (x9)
fmax.d f17, f15, f19
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 43
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
fleq.d x15, f15, f20
csrrs x19, fflags, x0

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