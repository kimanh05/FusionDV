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
li x13, 0xb0db1cbb28b9f4af
li x14, 0x70669e646a611d09
li x15, 0xb26038f74bda48f0
li x16, 0x2d495874f6abb0c8
li x17, 0x60de33d97b6e64d0
li x18, 0xecef705753b2474
li x19, 0x6fe17d0e5017cb38
li x20, 0xfd16a99a5577f83c
li x8, 0x5e7e7ed217fc5e71
fmv.d.x f13, x8
li x8, 0x4c5f4ef4e7e52894
fmv.d.x f14, x8
li x8, 0xfb0945a471b43200
fmv.d.x f15, x8
li x8, 0xb66a2c0a401c0207
fmv.d.x f16, x8
li x8, 0xb27b85c7fa56ef12
fmv.d.x f17, x8
li x8, 0x2e882bc8fcaec84f
fmv.d.x f18, x8
li x8, 0x5ac994fceb0e6d6b
fmv.d.x f19, x8
li x8, 0xacb8c4826f068fc8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68823fa937db3f8c
sd x10, 0(x9)
li x10, 0x7a3d0c79b29b79c
sd x10, 8(x9)
li x10, 0xb018bec1e986c1fc
sd x10, 16(x9)
li x10, 0x123abb997f0dcea1
sd x10, 24(x9)
li x10, 0x74716c4e279ee85e
sd x10, 32(x9)
li x10, 0x806bb95047da4528
sd x10, 40(x9)
li x10, 0x72751115136d470e
sd x10, 48(x9)
li x10, 0x3b2b05538f5119d4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
li x2, 2415919053
c.sdsp x13, 8(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 26
fli.d f15, nan
csrrs x18, fflags, x0
fcvt.d.s f14, f19
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add x18, x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
sh2add x20, x20, x15
li x9, 2415919055
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x13, (x9)
fmax.s f17, f13, f17
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x15
slli.uw x20, x16, 50
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x13, x15
srl x15, x19, x16
sllw x13, x16, x17
minu x15, x13, x19
li x11, 2415919067
amoxor.d.rl x19, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775800
csrrs x13, mcause, x19
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulhsu x17, x20, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x15, (x10)
c.li x17, 31
fmv.w.x f19, x18
csrrs x13, fflags, x0
divw x15, x16, x20
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 12(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 28
li x8, 2415919054
amoand.d.rl x19, x20, (x8)
subw x14, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x19, f20, f15
csrrs x13, fflags, x0
fsgnjx.s f16, f19, f17
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x14, -266
li x12, 2415919038
amomin.w.aq x17, x13, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 1992
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x10)
csrrs x17, fflags, x0
c.mv x16, x19
fnmsub.d f18, f13, f16, f14, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
srliw x17, x15, 26
min x19, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x13, 62
fminm.s f14, f18, f13
csrrs x19, fflags, x0
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 0
c.ebreak
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
bclr x14, x16, x16
li x12, 2415919038
lw x19, 16(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 41
c.andi x14, 18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 10
flt.d x17, f16, f19
csrrs x16, fflags, x0
sext.b x14, x14
fsgnjn.s f15, f17, f18
csrrs x15, fflags, x0
srl x16, x16, x14
li x10, 2415919061
amoxor.d.aqrl x13, x16, (x10)
lui x15, 188416
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rdn
csrrs x19, fflags, x0
fmin.d f18, f14, f19
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x15, fflags, x0
li x11, 2415919072
amoxor.w x18, x20, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
and x15, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6843670327009364508 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919039
c.sw x15, 16(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x13, x20
fleq.d x13, f18, f13
csrrs x14, fflags, x0
fsub.s f18, f19, f18, dyn
csrrs x13, fflags, x0
c.sub x15, x14
fcvt.wu.d x13, f20, dyn
csrrs x14, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 11(x9)
fence.i
clzw x16, x13
li x8, 2415919064
flw f17, 13(x8)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
max x19, x16, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x15
fcvt.s.wu f17, x16, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x13, fflags, x0
c.and x14, x13
fmin.d f13, f19, f13
csrrs x13, fflags, x0
fleq.d x20, f18, f14
csrrs x18, fflags, x0
maxu x17, x19, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x19, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x20, x20, -160
fence.i
fmsub.d f14, f18, f15, f13, rmm
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
fltq.d x13, f17, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fcvt.l.s x17, f13, rne
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x18, x15
c.sub x15, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x16
c.ebreak
fsqrt.d f15, f20, dyn
csrrs x19, fflags, x0
andi x18, x20, -476
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x13, (x8)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 6(x8)
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x19
fmul.d f18, f20, f15, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x20, (x12)
fmin.s f20, f14, f15
csrrs x15, fflags, x0
li x9, 2415919046
sd x18, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x12, 2415919054
amoxor.w.aq x19, x17, (x12)
mulh x17, x14, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x16, x13, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1672
subw x20, x19, x13
min x15, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 12
li x8, 2415919053
c.lw x13, 0(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
min x18, x14, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
fsgnjn.d f14, f15, f13
csrrs x19, fflags, x0
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x20, (x12)
slli.uw x17, x20, 46
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x13, (x9)
fminm.s f13, f18, f20
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x15, (x12)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 14(x10)
froundnx.d f20, f16, dyn
csrrs x16, fflags, x0
fminm.s f13, f15, f19
csrrs x13, fflags, x0
c.addw x14, x13
c.li x17, 14
div x16, x20, x15
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x12)
li x9, 2415919041
amoor.w.aq x20, x20, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x14
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1380363793 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3651945109 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 14(x11)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 3(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 3
li x2, 2415919050
c.ldsp x17, 8(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x20, 1370
clzw x17, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x15, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.lu f19, x14, dyn
csrrs x18, fflags, x0
li x8, 2415919036
amoswap.w.rl x14, x18, (x8)
froundnx.d f15, f16, rdn
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x9, 2415919036
lb x20, 16(x9)
fence.tso
li x8, 2415919048
sd x19, 7(x8)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 10(x12)
fmv.w.x f13, x17
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x20, x20, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x14, x20, x13
slti x14, x20, -2000
fltq.s x17, f14, f20
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
lui x18, 880640
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 13(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f19, x13
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x14, fflags, x0
li x8, 2415919069
amomaxu.w.aq x19, x15, (x8)
sraiw x14, x13, 19
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x13, x14
li x9, 2415919046
fsd f15, 0(x9)
csrrs x16, fflags, x0
li x11, 2415919053
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x14, (x11)
fence.i
fcvt.s.d f14, f17, rup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, dyn
csrrs x14, fflags, x0
c.subw x15, x15
li x9, 2415919072
c.ld x15, 16(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x19, (x12)
zext.h x20, x19
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 12(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7906583726268793391 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4861305372287441502 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
binvi x15, x17, 58
fsub.s f13, f13, f19, rmm
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919035
amomax.w.rl x13, x20, (x9)
fcvt.lu.s x18, f18, rdn
csrrs x17, fflags, x0
minu x17, x17, x13
li x11, 2415919069
amoswap.w x20, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
li x8, 2415919039
amominu.d.rl x14, x15, (x8)
sext.h x19, x15
c.subw x15, x14
c.nop
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x9)
sh1add x13, x20, x17
li x8, 2415919057
amomin.w x20, x15, (x8)
sub x19, x18, x13
fence.i
cpopw x14, x16
bset x17, x17, x15
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x8)
fnmadd.d f13, f18, f14, f15, rtz
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x16, (x10)
c.lui x15, 0x19
fence or, o
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rtz
csrrs x20, fflags, x0
fsgnj.s f19, f20, f14
csrrs x15, fflags, x0
fnmadd.d f17, f16, f18, f13, dyn
csrrs x18, fflags, x0
addw x19, x15, x20
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 3(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sext.h x16, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 2
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x19, x16
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x14
feq.d x16, f16, f16
csrrs x20, fflags, x0
fcvt.d.w f15, x20
csrrs x13, fflags, x0
fsgnj.s f15, f15, f17
csrrs x20, fflags, x0
fence.i
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x14
fcvt.s.w f19, x14, dyn
csrrs x14, fflags, x0
c.ebreak
sraiw x13, x19, 17
fsgnjn.d f18, f15, f16
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, 765
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x16
fadd.d f20, f13, f14, rmm
csrrs x20, fflags, x0
fround.d f16, f20, dyn
csrrs x14, fflags, x0
addiw x17, x16, -69
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x14, f19, f19
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 14(x12)
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x19
fcvt.wu.s x14, f19, dyn
csrrs x16, fflags, x0
fcvt.d.w f13, x13
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x13
fadd.s f14, f15, f20, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x18, -6
ctzw x17, x20
sltu x19, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2837665020300572070 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1890898895659128566 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f18, f15, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
ctzw x15, x15
li x10, 2415919034
amomax.w.rl x18, x13, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
divuw x15, x20, x15
srliw x15, x16, 30
li x2, 2415919044
c.swsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x16, x20, x18
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x18
c.addiw x15, -32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x13, 12
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 5(x9)
li x9, 2415919071
amoadd.d.rl x15, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 18
li x9, 2415919036
amominu.w.aqrl x14, x16, (x9)
fmin.s f18, f19, f19
csrrs x15, fflags, x0
li x10, 2415919039
amoand.w.aq x15, x14, (x10)
li x8, 2415919046
li x16, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x8)
andi x20, x17, -2037
srlw x16, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x14, 44
fsgnj.d f19, f13, f15
csrrs x15, fflags, x0
fcvt.w.s x16, f17, rtz
csrrs x20, fflags, x0
fcvt.l.s x14, f19, dyn
csrrs x17, fflags, x0
li x9, 2415919058
lw x13, 8(x9)
div x19, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x15
li x8, 2415919066
amoor.w.aq x13, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x17, f19, f18
csrrs x20, fflags, x0
clzw x13, x18
li x8, 2415919041
sd x17, 15(x8)
c.or x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x18, x19, x17
li x10, 2415919070
lb x17, 3(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 13(x10)
addiw x16, x14, -634
froundnx.d f15, f14, rmm
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.lui x17, 0x3
fround.s f17, f20, rmm
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x9)
csrrs x14, fflags, x0
fminm.s f13, f20, f19
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x16
slt x16, x20, x13
li x8, 2415919063
lw x17, 10(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x16, f17, f20
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
li x11, 2415919053
li x17, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x11)
fclass.d x13, f14
csrrs x14, fflags, x0
mulw x20, x16, x15
fnmadd.s f14, f14, f14, f20, rdn
csrrs x20, fflags, x0
li x12, 2415919050
amoswap.d.aqrl x19, x16, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x19, x14
fmadd.d f20, f20, f13, f13, rtz
csrrs x16, fflags, x0
fmsub.d f17, f15, f18, f18, dyn
csrrs x20, fflags, x0
li x9, 2415919046
amomax.w.rl x13, x18, (x9)
fmadd.s f13, f13, f16, f16, rtz
csrrs x17, fflags, x0
li x9, 2415919035
lh x18, 0(x9)
lui x20, 352256
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x16, x16
bclr x16, x20, x19
addiw x20, x14, 327
csrrsi x17, mtval, 28
li x11, 2415919047
sd x14, 11(x11)
srl x15, x16, x15
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 6(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x19, fflags, x0
fence iw, irw
addiw x14, x18, 1175
sh3add.uw x16, x14, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
fcvt.w.s x13, f14, rmm
csrrs x18, fflags, x0
sh1add x16, x15, x14
li x2, 2415919056
c.sdsp x14, 16(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x19
fmv.d.x f15, x13
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x16, x15
fence.i
fsgnjn.s f14, f17, f18
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x17, 921
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
maxu x13, x17, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x14
c.or x13, x14
fcvt.d.w f18, x13
csrrs x20, fflags, x0
mul x17, x13, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x16, -208
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x16, x18
fltq.s x17, f19, f20
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x19
sext.h x13, x15
fltq.d x19, f17, f16
csrrs x13, fflags, x0
fmax.d f15, f19, f14
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, dyn
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x18, x19, 95
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x18, x19
fence irw, o
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x18, f20, dyn
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x16, x14, x15
fmax.d f18, f13, f18
csrrs x20, fflags, x0
li x9, 2415919033
amominu.d.aq x13, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x18
li x10, 2415919056
amoand.w x18, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f17, f14, f19
csrrs x19, fflags, x0
slli.uw x13, x18, 10
li x2, 2415919043
c.swsp x19, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 59
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x11)
fle.s x16, f15, f15
csrrs x19, fflags, x0
fnmadd.d f15, f16, f16, f17, rne
csrrs x13, fflags, x0
c.li x16, -5
mulhu x13, x15, x17
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x16, fflags, x0
c.lui x14, 0xfffe8
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fmin.s f17, f16, f14
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x20, (x10)
li x2, 2415919051
c.ldsp x18, 0(sp)
li x9, 2415919037
lw x13, 5(x9)
fclass.d x16, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
slti x18, x13, -580
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
slliw x14, x15, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x8, 2415919035
amoswap.d.aqrl x15, x15, (x8)
li x11, 2415919062
c.sd x14, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f16, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919059
amominu.w x19, x19, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 15(x8)
li x11, 2415919035
amomaxu.d.aq x15, x16, (x11)
srliw x17, x15, 8
fence.i
c.ebreak
fmaxm.s f17, f13, f20
csrrs x18, fflags, x0
and x18, x15, x14
fence.tso
fmadd.s f14, f13, f14, f19, rtz
csrrs x20, fflags, x0
mulhsu x16, x17, x19
fdiv.s f15, f15, f15, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f19, f18, rne
csrrs x17, fflags, x0
li x12, 2415919034
c.sw x13, 16(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x13, fflags, x0
li x11, 2415919069
sh x14, 4(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x13, (x11)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 5(x10)
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x14, x16, x14
mul x14, x16, x13
bseti x16, x19, 37
fnmadd.d f19, f17, f13, f19, dyn
csrrs x14, fflags, x0
li x13, 1141094980
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x13
sext.b x20, x16
bclri x17, x16, 17
li x9, 2415919065
amoand.w.aqrl x18, x18, (x9)
c.slli x14, 30
c.lui x17, 0xffff7
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
lui x19, 1011712
li x8, 2415919049
amoor.w.aq x18, x19, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
fcvt.l.d x19, f14, dyn
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x11)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x20, (x10)
li x9, 2415919047
fsd f16, 7(x9)
csrrs x19, fflags, x0
andi x14, x13, 2039
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x18, (x10)
li x8, 2415919065
lb x15, 11(x8)
fmax.d f20, f20, f20
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x14, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x15, -1492
csrrwi x16, dcsr, 21
fcvt.d.lu f15, x19, dyn
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x18, x20, -139
fcvt.w.d x16, f19, rne
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
minu x14, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x14, f16, f15
csrrs x14, fflags, x0
fltq.s x15, f14, f16
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, dyn
csrrs x14, fflags, x0
fminm.d f15, f19, f13
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
fmaxm.s f16, f16, f13
csrrs x20, fflags, x0
mulhsu x20, x16, x20
fcvt.lu.d x17, f16, rne
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x17
li x9, 2415919033
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x14, (x9)
xor x13, x17, x16
mulh x13, x20, x16
fleq.s x14, f18, f17
csrrs x17, fflags, x0
add.uw x19, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x18, f14, f15
csrrs x19, fflags, x0
slli.uw x13, x20, 10
fmax.s f16, f15, f15
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x13, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x15, x15
li x18, 1141473736
csrrc x13, dcsr, x18
fcvt.wu.d x18, f13, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x14, x20
c.nop
fmsub.d f16, f19, f20, f15, rtz
csrrs x19, fflags, x0
sra x18, x16, x18
fsqrt.s f20, f14, rdn
csrrs x20, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x17, x15, x17
divuw x16, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f15, f17, f18, rtz
csrrs x13, fflags, x0
c.li x20, -27
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x20, x18
cpopw x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -228
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rdn
csrrs x19, fflags, x0
mulhu x17, x15, x19
fminm.d f16, f19, f16
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f17, f17, f17, rdn
csrrs x15, fflags, x0
fence.i
ori x18, x18, -318
sllw x13, x13, x16
li x8, 2415919056
sb x18, 5(x8)
fsub.d f20, f18, f17, dyn
csrrs x20, fflags, x0
srli x16, x19, 36
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x13, 51
fsgnjn.d f16, f18, f14
csrrs x19, fflags, x0
fmul.d f15, f15, f20, rmm
csrrs x17, fflags, x0
li x10, 2415919032
amoswap.d.rl x15, x13, (x10)
fleq.s x15, f13, f15
csrrs x14, fflags, x0
li x17, 2809216910137960590
csrrc x20, mtval, x17
c.mv x15, x20
c.xor x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f19, f19, f19
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x16, x19, 0
li x2, 2415919035
c.ldsp x13, 8(sp)
fsub.d f17, f15, f16, rmm
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 45
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rmm
csrrs x20, fflags, x0
rem x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x16
fltq.s x16, f19, f14
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x18
srlw x20, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x14, x13, x15
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x16
fmax.s f18, f17, f13
csrrs x16, fflags, x0
li x12, 2415919039
sd x17, 14(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x13
li x10, 2415919056
c.sw x15, 12(x10)
li x8, 2415919063
amomin.d.rl x14, x15, (x8)
bset x18, x13, x16
srai x17, x18, 57
fminm.s f17, f17, f13
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x15, f16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919052
c.swsp x17, 8(sp)
li x15, -969919964147363292
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch1, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x20
fcvt.d.s f16, f18
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 9
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f18, f15, f19, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f15, f19, f17
csrrs x16, fflags, x0
fence.i
fmsub.s f17, f18, f20, f14, rtz
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x16, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
bclri x19, x13, 11
fli.d f19, 65536.0
csrrs x15, fflags, x0
addiw x19, x19, -1638
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x20, (x11)
clz x14, x14
bext x18, x19, x16
slti x17, x17, -588
mul x15, x17, x19
fmv.x.w x19, f17
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x15, (x12)
li x17, 1124803140
csrrw x14, dcsr, x17
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x19
fcvt.d.w f16, x14
csrrs x19, fflags, x0
fmaxm.d f13, f15, f18
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 275
fleq.s x13, f17, f19
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x16, x16
fmsub.s f14, f15, f15, f14, rne
csrrs x16, fflags, x0
fminm.d f19, f16, f13
csrrs x20, fflags, x0
sll x14, x18, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x19, 1673
c.srli x13, 34
li x11, 2415919039
amoor.w.aq x13, x19, (x11)
addi x16, x13, 493
fcvt.w.s x15, f14, dyn
csrrs x20, fflags, x0
fmin.s f17, f19, f20
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 1
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x14, (x9)
fleq.s x13, f16, f20
csrrs x20, fflags, x0
fsub.s f16, f19, f15, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x14
div x20, x18, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x20, x17, 1647
mulw x16, x15, x14
c.and x14, x13
fdiv.d f13, f18, f20, dyn
csrrs x19, fflags, x0
feq.d x20, f18, f18
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 16(x10)
fcvt.l.d x18, f16, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.d f15, 0.875
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f14, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x15, f20, rne
csrrs x17, fflags, x0
maxu x13, x19, x20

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