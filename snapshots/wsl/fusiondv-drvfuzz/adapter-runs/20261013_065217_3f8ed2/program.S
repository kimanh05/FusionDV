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
li x13, 0x11eb5d9d52a614e5
li x14, 0x412f7d996a8cbc25
li x15, 0xfee9a35885e32a9a
li x16, 0xe797cbdb02bf4187
li x17, 0x8b5cfddedabe255
li x18, 0xf92c0ec277b8af40
li x19, 0xcdabd3ab995f2391
li x20, 0x6c50b3d506039ac5
li x8, 0xc33cf4866ab2c847
fmv.d.x f13, x8
li x8, 0x9e5a07bd0a31f729
fmv.d.x f14, x8
li x8, 0x1dba8fcd8acc4ebb
fmv.d.x f15, x8
li x8, 0xe0accf90c7a7f342
fmv.d.x f16, x8
li x8, 0x8c47317c52dc1741
fmv.d.x f17, x8
li x8, 0x21a65ce9aeb81c83
fmv.d.x f18, x8
li x8, 0xdbd26873caca7375
fmv.d.x f19, x8
li x8, 0x6eeac76e2846a9bd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9ed7a3cbe20f667
sd x10, 0(x9)
li x10, 0xa710c055e647c69b
sd x10, 8(x9)
li x10, 0x8b4dc28bd0b6421d
sd x10, 16(x9)
li x10, 0x8aacc27f6197680c
sd x10, 24(x9)
li x10, 0x2a257ac3941cab5b
sd x10, 32(x9)
li x10, 0xe135000c3db3e311
sd x10, 40(x9)
li x10, 0x7c04c2463ce6e022
sd x10, 48(x9)
li x10, 0x4139ec9f359b7d32
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x18, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x16, fflags, x0
sraw x15, x16, x20
ctzw x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x20, x13
fleq.s x20, f17, f14
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x15, (x11)
xori x13, x19, 1156
li x10, 2415919043
lhu x16, 6(x10)
sh1add.uw x13, x15, x17
fle.s x17, f16, f19
csrrs x18, fflags, x0
fcvt.wu.s x16, f20, rmm
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x18
sub x14, x13, x18
fclass.s x15, f15
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x19
c.sub x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919057
amomax.d.rl x14, x13, (x11)
fcvt.s.d f16, f13, dyn
csrrs x15, fflags, x0
fclass.s x15, f14
csrrs x13, fflags, x0
fsgnjx.s f18, f17, f14
csrrs x19, fflags, x0
sraiw x13, x18, 8
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f15, f16, f20
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.l f18, x13, rdn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x16, (x9)
sh1add x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x15, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x16, x16, x20
clz x16, x20
fsgnjn.d f17, f13, f18
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x17, x19
li x12, 2415919037
sh x13, 4(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x15
fround.d f13, f19, rmm
csrrs x13, fflags, x0
sub x17, x16, x19
rem x13, x20, x13
or x18, x14, x13
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 10(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x14, x17
c.and x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 47
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 8
ori x17, x17, 1104
fnmadd.s f15, f18, f14, f16, rtz
csrrs x19, fflags, x0
fcvt.wu.s x17, f15, dyn
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sllw x13, x13, x19
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x17
c.srai x15, 36
li x10, 2415919065
amoadd.d.rl x14, x14, (x10)
csrrsi x14, frm, 18
li x9, 2415919051
sw x16, 10(x9)
sraw x15, x15, x15
c.add x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 38
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x13
fdiv.s f19, f18, f15, rup
csrrs x14, fflags, x0
fcvt.d.wu f14, x14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpopw x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rmm
csrrs x18, fflags, x0
mulhsu x14, x14, x17
fmv.w.x f17, x13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f18, f19, f14
csrrs x19, fflags, x0
fltq.d x16, f20, f18
csrrs x15, fflags, x0
fmax.d f20, f13, f14
csrrs x16, fflags, x0
fli.s f18, 0x1.0p-8
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
fmaxm.d f17, f18, f20
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 3
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x14
bclri x17, x16, 23
li x10, 2415919032
li x17, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x10)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 15(x9)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
fmax.d f18, f15, f18
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh2add x13, x17, x19
li x11, 2415919046
fld f13, 2(x11)
csrrs x16, fflags, x0
fminm.d f20, f13, f17
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
sub x19, x20, x16
add x14, x17, x15
c.sub x15, x13
fle.d x14, f13, f18
csrrs x14, fflags, x0
fli.s f18, 0.875
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
froundnx.s f13, f13, rup
csrrs x16, fflags, x0
c.srli x15, 18
fcvt.l.d x16, f13, rtz
csrrs x19, fflags, x0
fcvt.s.wu f17, x13, rup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x20, x15, (x8)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x9)
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919052
c.ldsp x16, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
binv x15, x17, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
max x13, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x19, f13, rne
csrrs x15, fflags, x0
andi x13, x17, 292
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x20, 34
srlw x15, x19, x20
c.sub x15, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x16, x20, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
fadd.s f18, f16, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x16, (x8)
fmin.s f20, f18, f19
csrrs x19, fflags, x0
binvi x15, x16, 0
lui x20, 262144
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x18, x17, 1495
fence o, o
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
mul x19, x15, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
min x19, x17, x16
li x12, 2415919062
lw x15, 4(x12)
li x10, 2415919067
amomin.d.aq x13, x14, (x10)
min x15, x19, x18
li x9, 2415919047
amoswap.d x13, x13, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x14, -2009
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x20
li x12, 2415919052
lh x13, 2(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fmv.d.x f15, x15
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rup
csrrs x14, fflags, x0
fleq.s x20, f20, f13
csrrs x13, fflags, x0
fmv.x.w x19, f13
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -1260
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x8, 2415919062
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x16, (x8)
andi x16, x16, 169
sh2add x16, x16, x17
c.nop
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 0
li x11, 2415919044
c.sw x15, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x15, (x9)
flt.s x20, f14, f20
csrrs x14, fflags, x0
slli.uw x19, x19, 52
li x8, 2415919037
lwu x19, 14(x8)
min x14, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f15, f19, f17
csrrs x16, fflags, x0
mulhsu x17, x20, x14
divu x20, x13, x20
fsgnjx.d f19, f17, f13
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x17
fcvt.wu.s x20, f13, rup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x17, x13
li x11, 2415919060
fld f13, 14(x11)
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1218443995 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4243552701 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x14, x14
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 5(x8)
slli.uw x13, x19, 9
fence.i
remu x14, x16, x17
li x8, 2415919062
c.sd x14, 16(x8)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x12)
max x19, x13, x13
li x11, 2415919041
amoadd.w.rl x14, x20, (x11)
fmadd.d f15, f14, f19, f14, dyn
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x13, x18, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x19, x19
fltq.d x17, f15, f19
csrrs x19, fflags, x0
maxu x15, x14, x13
c.subw x15, x13
fcvt.w.d x19, f13, rup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 609845486896441794 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 7401094993772364025 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.and x15, x13
fcvt.w.d x16, f13, rdn
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x10)
fcvt.w.d x19, f20, rmm
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
fsgnj.d f17, f15, f13
csrrs x15, fflags, x0
li x13, 1
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x13
bset x20, x14, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
li x11, 2415919072
amoadd.d.aq x17, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rtz
csrrs x17, fflags, x0
li x8, 2415919050
amoand.d.aq x18, x16, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x17, (x11)
fmv.x.w x14, f18
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1057809409 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1025063860 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x16, x14, x19
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x12)
c.sub x15, x14
fence.i
remw x13, x18, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
sext.h x18, x16
li x11, 2415919050
sd x14, 14(x11)
li x9, 2415919052
lwu x15, 8(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 7
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x18, x18
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x9)
fcvt.wu.s x15, f20, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x17, x13
ctzw x18, x13
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 14(x9)
csrrs x13, fflags, x0
c.or x14, x13
li x10, 2415919053
flw f18, 3(x10)
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x19
fmadd.d f16, f16, f13, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x13, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
divuw x13, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x13, f13, f20
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 31
li x2, 2415919043
c.swsp x15, 8(sp)
fence.i
orc.b x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919045
amoswap.d x14, x19, (x11)
sub x20, x20, x19
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x11)
sll x13, x20, x16
fence.i
li x9, 2415919039
fsd f18, 12(x9)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 11(x9)
fcvt.w.d x20, f15, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x17, x19
slli.uw x18, x19, 32
bexti x20, x15, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x13, x14, -749
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x14, 26
fsgnjn.d f20, f14, f20
csrrs x20, fflags, x0
feq.s x14, f17, f15
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x14, 58
fround.d f19, f17, dyn
csrrs x16, fflags, x0
fence.i
feq.s x16, f17, f18
csrrs x15, fflags, x0
fsub.d f20, f15, f13, rmm
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x18, x13
slli.uw x19, x13, 2
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 10(x8)
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x15
srai x15, x18, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x15, x20, x18
li x8, 2415919038
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x14, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x16
li x8, 2415919057
amoswap.d.aq x14, x18, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x17, (x10)
sra x15, x13, x16
mulw x19, x14, x17
flt.s x19, f16, f20
csrrs x16, fflags, x0
fsgnjn.d f15, f20, f13
csrrs x15, fflags, x0
sllw x18, x15, x13
fcvt.wu.s x17, f16, rdn
csrrs x15, fflags, x0
feq.d x16, f19, f14
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 6
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x17
fltq.d x19, f14, f17
csrrs x20, fflags, x0
mulh x14, x16, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x15, x17
fcvt.d.l f13, x13, rne
csrrs x13, fflags, x0
li x12, 2415919070
c.ld x14, 16(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x15, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x14, x16
ctz x19, x19
li x12, 2415919072
amomaxu.w.aqrl x13, x19, (x12)
slli x14, x20, 51
flt.s x16, f20, f14
csrrs x19, fflags, x0
fminm.d f19, f14, f20
csrrs x19, fflags, x0
bclri x14, x20, 23
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
fsqrt.d f20, f15, rne
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 15(x9)
c.addw x14, x14
binv x18, x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x16, (x10)
li x9, 2415919037
fld f14, 1(x9)
csrrs x15, fflags, x0
froundnx.s f17, f17, dyn
csrrs x15, fflags, x0
c.li x20, -10
li x10, 2415919047
c.lw x14, 4(x10)
binvi x16, x19, 59
fnmsub.d f17, f13, f13, f20, rtz
csrrs x18, fflags, x0
fcvt.s.wu f14, x18, rdn
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x13, x16, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 41
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x17
fmsub.d f16, f15, f16, f16, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f17, f17, f16, rup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x17
fclass.s x17, f20
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x17
remuw x15, x14, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1471
srliw x16, x13, 15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x15, (x8)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 11(x8)
mulhu x17, x17, x17
c.li x18, -25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033
amoor.d.rl x14, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f14, f19, f14, dyn
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
sext.h x19, x16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 9(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x18, 8
li x11, 2415919067
amoand.d.rl x19, x18, (x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
c.srli x15, 46
froundnx.d f17, f17, dyn
csrrs x16, fflags, x0
remw x15, x14, x16
li x2, 2415919045
c.sdsp x13, 0(sp)
clz x13, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x13, (x9)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 16(x11)
fcvt.s.l f19, x14, dyn
csrrs x16, fflags, x0
fence.tso
srli x17, x18, 19
srlw x17, x18, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x9)
bext x16, x20, x14
fmax.s f14, f18, f16
csrrs x18, fflags, x0
li x12, 2415919066
lw x15, 13(x12)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 13(x11)
csrrs x19, fflags, x0
fmv.w.x f18, x16
csrrs x20, fflags, x0
remw x14, x14, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
and x18, x18, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x18, (x10)
li x11, 2415919063
c.sd x15, 0(x11)
add x13, x17, x19
li x9, 2415919038
amoor.w.rl x19, x17, (x9)
c.li x15, -17
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 32
sltu x17, x19, x15
slli x14, x14, 48
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x11)
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
binv x20, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f20, f19, f19
csrrs x14, fflags, x0
c.srli x14, 29
fcvt.d.lu f18, x20, rmm
csrrs x13, fflags, x0
remw x15, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x20, x17, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f13, f20, rup
csrrs x18, fflags, x0
li x9, 2415919051
amoadd.w.aqrl x15, x19, (x9)
ctz x15, x15
fence.i
fltq.d x20, f13, f19
csrrs x17, fflags, x0
mul x13, x14, x13
li x9, 2415919051
amoor.d.aq x15, x13, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x16, fflags, x0
li x11, 2415919040
lb x17, 13(x11)
fmadd.s f14, f16, f14, f14, dyn
csrrs x19, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 2(x8)
li x10, 2415919046
c.sd x15, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.s x13, f16, rtz
csrrs x13, fflags, x0
fnmadd.d f17, f14, f14, f16, rtz
csrrs x17, fflags, x0
fli.d f14, -1.0
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f14, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
maxu x16, x13, x14
sh2add.uw x19, x19, x20
ctzw x14, x18
fnmsub.d f18, f19, f13, f13, rmm
csrrs x13, fflags, x0
fadd.d f15, f13, f19, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x13
fcvt.lu.s x16, f13, rdn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x20, x16
c.ebreak
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 13(x9)
csrrs x17, fflags, x0
fcvt.d.wu f19, x20
csrrs x19, fflags, x0
c.subw x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2299837472 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 8
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x18
li x2, 2415919046
c.ldsp x18, 16(sp)
sra x19, x16, x19
fminm.s f15, f18, f15
csrrs x15, fflags, x0
c.addi x17, -12
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f18, f15, f19
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x16, -1636
fnmsub.d f16, f16, f13, f17, rmm
csrrs x18, fflags, x0
c.srli x13, 21
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x13, x14, (x11)
li x12, 2415919052
c.lw x15, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919071
amoswap.d.aqrl x16, x20, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x16, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
sh1add x16, x13, x19
li x18, 25
csrrs x13, fflags, x18
bclri x20, x19, 40
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
addw x19, x18, x19
fleq.s x20, f19, f16
csrrs x17, fflags, x0
cpopw x20, x19
slli.uw x16, x18, 47
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x14, (x9)
li x12, 2415919033
amoswap.w.rl x17, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x20
fcvt.l.d x13, f14, rdn
csrrs x19, fflags, x0
c.xor x14, x15
fence.i
fsqrt.s f17, f14, rup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
slti x13, x17, -1556
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
fltq.d x13, f16, f18
csrrs x18, fflags, x0
fcvt.l.s x19, f18, dyn
csrrs x16, fflags, x0
c.or x14, x14
li x12, 2415919070
ld x13, 15(x12)
fnmsub.d f17, f14, f17, f15, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x11)
fminm.s f15, f19, f14
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x15, (x9)
fclass.s x14, f14
csrrs x13, fflags, x0
c.addiw x15, -10
fmul.s f14, f15, f19, rtz
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
li x12, 2415919070
ld x19, 6(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x18, f14, f15
csrrs x14, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x14
li x9, 2415919046
amomaxu.d.aq x17, x15, (x9)
fli.s f16, 16.0
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x20, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 3
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fsqrt.d f20, f19, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x16, 19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x15, (x8)
remuw x19, x17, x19
fround.d f18, f16, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x9, 2415919048
lw x19, 1(x9)
li x2, 2415919069
c.swsp x18, 0(sp)
li x8, 2415919047
sd x14, 9(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
li x11, 2415919071
fld f17, 16(x11)
csrrs x19, fflags, x0
sraiw x16, x14, 8
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x20, x15
c.or x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919058
lw x16, 1(x10)
ctz x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x14, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x18, 1903
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x19, 40
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6721713084130276436 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4954584826926621165 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x16, 256
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x18, x14, x16
li x10, 2415919072
amoor.d.rl x17, x15, (x10)
c.lui x14, 0xfffe0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x15, x15
fence.i
divw x15, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x15, f16, f16
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 4
c.xor x14, x13
fence.i
li x12, 2415919044
amominu.w.aq x13, x16, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x13, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 54
sll x15, x13, x18
fli.s f17, 16.0
csrrs x13, fflags, x0
fltq.d x17, f18, f15
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f17, f16, f15
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence iow, or
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 58
li x12, 2415919042
lb x19, 3(x12)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f18, x18, dyn
csrrs x13, fflags, x0
li x12, 2415919063
c.sw x13, 12(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x20
fli.s f15, 0.3125
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
min x14, x14, x14
fcvtmod.w.d x13, f18, rtz
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -1545
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f14, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f17, f17, f20
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x9)
addw x19, x14, x13
fsgnj.d f19, f16, f18
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
add.uw x14, x20, x16
maxu x18, x17, x19
fmv.x.d x17, f19
csrrs x16, fflags, x0
fleq.s x18, f18, f14
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x17, x13
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x20
fcvt.d.lu f18, x14, rdn
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x16, fflags, x0
li x11, 2415919057
amoor.w x13, x20, (x11)
xor x16, x13, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x18, (x12)
li x10, 2415919067
sd x20, 10(x10)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 30
c.addw x13, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.nop
li x11, 2415919071
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x14, (x11)
slli x16, x15, 45
fmadd.s f13, f15, f18, f14, rup
csrrs x16, fflags, x0
binvi x18, x18, 46
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x13, (x11)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 11(x12)
subw x14, x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x13, (x10)
fcvt.d.w f14, x13
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x20
fsgnjx.d f16, f18, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add x13, x15, x19
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x13, (x8)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x13, 1050
li x12, 2415919058
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x13, (x12)
sext.b x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x15, (x12)
fcvtmod.w.d x14, f18, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x14, f19
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x18, (x9)
addw x17, x18, x16
fltq.s x14, f19, f14
csrrs x16, fflags, x0
fmin.d f16, f15, f20
csrrs x20, fflags, x0
li x12, 2415919038
sb x13, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x17, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x20, f17, f13
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x16
li x10, 2415919037
amomin.d.rl x14, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 0(x11)
csrrs x13, fflags, x0
minu x19, x19, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 2
fcvt.s.d f13, f15, rmm
csrrs x16, fflags, x0
remw x19, x19, x15
fmaxm.d f16, f18, f17
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x16
li x8, 2415919070
amomaxu.d x18, x13, (x8)
li x9, 2415919034
lw x16, 14(x9)
sltiu x18, x16, 1107
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x17, x14
clz x14, x17
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 2(x10)
slliw x14, x17, 9
fmaxm.d f20, f13, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.d x20, f18, dyn
csrrs x18, fflags, x0
fcvt.d.lu f19, x19, rup
csrrs x17, fflags, x0
fltq.d x17, f18, f18
csrrs x15, fflags, x0
fence.i
subw x13, x13, x18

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