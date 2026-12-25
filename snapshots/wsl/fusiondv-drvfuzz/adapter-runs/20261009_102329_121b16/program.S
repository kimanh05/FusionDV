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
li x13, 0xe130eb78b6bb51e2
li x14, 0x77b3752788b8ac6b
li x15, 0x412894ac543a22a7
li x16, 0x59fce9cd426540d9
li x17, 0xcfe3426125ac1fc1
li x18, 0x373cdfd99fa150e3
li x19, 0xd72a0ffd00de6277
li x20, 0x54cffd83fc28420d
li x8, 0x43c70374a517c03c
fmv.d.x f13, x8
li x8, 0x88fb107d85f6774f
fmv.d.x f14, x8
li x8, 0x6d81bf3dbbb86635
fmv.d.x f15, x8
li x8, 0xe70b798dc9c5c3ce
fmv.d.x f16, x8
li x8, 0xeef4ecf1a6bab0ae
fmv.d.x f17, x8
li x8, 0x2905edc5d15973f8
fmv.d.x f18, x8
li x8, 0x6241b26bfa832f3a
fmv.d.x f19, x8
li x8, 0x834576b542203448
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xada23a2c7482bd13
sd x10, 0(x9)
li x10, 0x84519e784b506049
sd x10, 8(x9)
li x10, 0x322816abfcd8ce8f
sd x10, 16(x9)
li x10, 0x944637c75e4338a1
sd x10, 24(x9)
li x10, 0x96d6872c2b5303a4
sd x10, 32(x9)
li x10, 0xa3b38fd742337644
sd x10, 40(x9)
li x10, 0xf78ba4edf394a839
sd x10, 48(x9)
li x10, 0x8e0c27a6de2bd318
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f16, f16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f18, f18, f19, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919059
amomax.d x16, x20, (x10)
fli.s f19, min
csrrs x15, fflags, x0
li x2, 2415919033
c.lwsp x18, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x15, 442368
fclass.d x16, f18
csrrs x20, fflags, x0
bext x17, x14, x15
li x11, 2415919057
amominu.w.rl x17, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f17, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.w f20, x18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x16, x18, x13
mulhsu x17, x14, x20
lui x17, 188416
fmv.x.w x20, f18
csrrs x13, fflags, x0
orc.b x17, x14
li x11, 2415919063
lb x18, 8(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 29
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
cpopw x14, x19
c.li x17, -30
c.lui x19, 0x13
fminm.s f14, f13, f17
csrrs x13, fflags, x0
c.mv x16, x15
li x11, 2415919066
amoand.d.rl x14, x17, (x11)
or x16, x15, x18
mulhsu x13, x14, x18
csrrsi x15, dcsr, 11
divu x13, x19, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x17, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x17, x14, x17
addw x18, x17, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
csrrci x19, dcsr, 7
fleq.d x13, f20, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x15, x17, x13
binvi x19, x16, 18
li x2, 2415919065
c.ldsp x13, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x14
sext.b x15, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x13, 62
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x18, -759
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f16, f17, f20
csrrs x20, fflags, x0
slli.uw x16, x14, 59
feq.s x14, f18, f17
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 14(x10)
binv x19, x13, x18
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
srlw x18, x17, x20
li x9, 2415919034
amoswap.w x16, x14, (x9)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 14(x10)
fcvt.l.d x15, f15, dyn
csrrs x16, fflags, x0
li x10, 2415919051
flw f19, 14(x10)
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x17
fcvt.w.s x16, f20, rtz
csrrs x19, fflags, x0
bexti x14, x15, 52
fence.tso
slliw x20, x13, 0
c.andi x13, -14
c.andi x13, -31
li x10, 2415919035
amoadd.d.aqrl x14, x15, (x10)
csrrci x18, mtval, 16
li x11, 2415919049
sw x18, 15(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fli.s f16, 128.0
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
subw x19, x15, x17
sh3add.uw x18, x18, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
sext.b x16, x20
fnmsub.d f16, f18, f17, f16, dyn
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x14, x18, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x13
c.addw x15, x14
fltq.d x20, f15, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f20, f16, f19
csrrs x17, fflags, x0
fcvt.l.s x16, f15, rtz
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
fsqrt.s f16, f17, rne
csrrs x19, fflags, x0
fcvt.d.wu f16, x19
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x14, (x10)
cpopw x20, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x13
li x8, 2415919054
amoxor.d.aqrl x13, x18, (x8)
fsub.s f17, f19, f19, rtz
csrrs x19, fflags, x0
slti x20, x14, 168
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 7(x8)
sraiw x20, x20, 29
fdiv.d f20, f14, f14, rup
csrrs x16, fflags, x0
fleq.d x15, f13, f14
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.srai x13, 8
fminm.s f18, f14, f15
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x16, (x9)
fmax.d f19, f13, f15
csrrs x16, fflags, x0
li x11, 2415919069
lh x13, 7(x11)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x10)
divu x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x15, f20, dyn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x15, fflags, x0
ori x17, x17, 868
fmaxm.s f18, f20, f13
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x18, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x20
lui x15, 577536
fmax.d f18, f16, f15
csrrs x16, fflags, x0
froundnx.s f14, f20, rtz
csrrs x18, fflags, x0
bclr x14, x15, x14
fmsub.d f16, f14, f20, f20, dyn
csrrs x17, fflags, x0
flt.d x18, f15, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919058
fld f13, 12(x8)
csrrs x18, fflags, x0
bclri x17, x13, 51
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x14
cpop x19, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x15, (x12)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
c.addi x18, -26
li x10, 2415919047
amoswap.d.aqrl x18, x19, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
c.sub x15, x13
li x2, 2415919065
c.lwsp x16, 12(sp)
remw x19, x15, x13
bclri x15, x17, 19
sh3add x17, x14, x19
li x12, 2415919058
amoxor.d x15, x16, (x12)
fli.s f19, 65536.0
csrrs x15, fflags, x0
addiw x18, x16, -1337
sh3add.uw x19, x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x13, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x19
slli.uw x17, x14, 18
li x10, 2415919038
fsd f18, 6(x10)
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x16, x20
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 12(x11)
csrrs x15, fflags, x0
bseti x14, x19, 42
c.addi x13, -21
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
fcvt.l.d x19, f17, dyn
csrrs x20, fflags, x0
fcvt.s.lu f13, x20, rtz
csrrs x16, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x15, (x10)
fround.d f14, f13, dyn
csrrs x16, fflags, x0
fmv.d.x f15, x17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x15
fsgnjx.s f16, f13, f15
csrrs x15, fflags, x0
c.and x13, x13
fmax.s f15, f19, f16
csrrs x15, fflags, x0
li x9, 2415919067
lh x17, 6(x9)
fmul.d f17, f20, f18, dyn
csrrs x17, fflags, x0
slli x17, x15, 49
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x20, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x13, (x9)
mulhu x18, x19, x18
sraiw x20, x15, 12
li x11, 2415919038
amomin.d.rl x14, x13, (x11)
c.ebreak
fcvt.d.s f15, f20
csrrs x17, fflags, x0
flt.d x20, f20, f17
csrrs x19, fflags, x0
addi x19, x16, 1119
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f13, f14, f19, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x18, (x10)
subw x13, x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 29
sext.b x15, x16
feq.d x13, f17, f17
csrrs x18, fflags, x0
feq.d x16, f18, f15
csrrs x16, fflags, x0
mulh x20, x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x17, -115
divuw x20, x13, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x18, (x12)
orc.b x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x13, x16, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fmax.s f18, f20, f14
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x14, (x10)
fmax.s f19, f13, f16
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x15
c.add x19, x14
fleq.s x14, f19, f17
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
flt.d x15, f13, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x15, x15
sh1add.uw x17, x17, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, -1105
binv x13, x13, x14
bclri x13, x14, 59
orc.b x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919042
c.ldsp x15, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x18, (x8)
binv x20, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x15, fcsr, 10
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x13
fmul.d f16, f18, f16, rmm
csrrs x18, fflags, x0
fsgnjn.s f20, f17, f20
csrrs x19, fflags, x0
froundnx.s f15, f19, dyn
csrrs x17, fflags, x0
fence.i
fsgnj.d f18, f16, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add.uw x20, x17, x13
sh1add x19, x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x14, fflags, x0
li x8, 2415919055
amomaxu.d.rl x13, x14, (x8)
c.addiw x14, 13
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x11)
fsgnj.d f17, f19, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x14, (x10)
cpopw x17, x16
feq.s x17, f18, f14
csrrs x20, fflags, x0
li x8, 2415919032
sd x17, 12(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x9, 2415919034
sh x17, 5(x9)
li x11, 2415919037
amoand.d x14, x13, (x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x17, fflags, x0
fcvt.d.w f19, x18
csrrs x19, fflags, x0
fli.s f18, 0x1.0p-3
csrrs x15, fflags, x0
divw x20, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919063
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x15, (x8)
fmul.d f16, f18, f14, rmm
csrrs x13, fflags, x0
c.srli x14, 23
fmsub.d f16, f15, f20, f17, rmm
csrrs x14, fflags, x0
remuw x18, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 962741381954694866 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2516739881252910531 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x16, 19
c.add x20, x17
sll x18, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 55
li x11, 2415919044
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x20, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x11, 2415919041
amomaxu.w.aqrl x15, x14, (x11)
slli x13, x13, 61
fli.d f19, 256.0
csrrs x20, fflags, x0
li x9, 2415919038
amoswap.w.aqrl x16, x19, (x9)
mulhu x13, x17, x20
addi x15, x15, -244
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x16, 62
fmv.w.x f13, x14
csrrs x20, fflags, x0
mul x14, x20, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x16, 495616
slliw x14, x16, 12
divw x20, x16, x16
fcvt.wu.s x20, f13, rmm
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
li x9, 2415919043
flw f17, 4(x9)
csrrs x14, fflags, x0
li x12, 2415919044
ld x20, 3(x12)
fleq.s x17, f18, f14
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x14, x18, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f20, f17, f17
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x14, (x8)
srliw x15, x13, 30
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x17, (x10)
fleq.d x17, f13, f17
csrrs x13, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f19, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f19, f16, f13
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x16, x18, x17
sext.h x14, x20
subw x16, x15, x16
froundnx.d f17, f19, rtz
csrrs x14, fflags, x0
fcvt.s.d f16, f16, rdn
csrrs x13, fflags, x0
li x8, 2415919055
amomin.w x16, x20, (x8)
li x9, 2415919036
amominu.d x16, x13, (x9)
fence ow, or
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x16
fmaxm.d f17, f13, f15
csrrs x20, fflags, x0
fmsub.d f13, f14, f14, f13, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x16, 339968
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 1
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x20, x20
fcvt.lu.s x18, f19, dyn
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 13(x9)
li x10, 2415919037
sh x15, 2(x10)
fcvtmod.w.d x15, f14, rtz
csrrs x13, fflags, x0
mulw x16, x17, x14
li x11, 2415919036
sb x16, 13(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x14, (x12)
fli.s f17, 0.875
csrrs x13, fflags, x0
c.ebreak
fcvt.d.w f13, x15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f19, min
csrrs x17, fflags, x0
fence.i
fadd.d f17, f16, f20, rdn
csrrs x19, fflags, x0
remu x20, x15, x14
fsqrt.d f18, f20, rtz
csrrs x14, fflags, x0
csrrwi x19, mtval2, 5
binvi x13, x17, 37
fli.d f15, 0.625
csrrs x14, fflags, x0
c.nop
c.add x17, x15
csrrci x20, frm, 9
fsgnjn.s f17, f16, f13
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919062
amoand.w.aq x18, x17, (x11)
fmsub.s f18, f13, f14, f17, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x19, x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x15, (x10)
fence.i
li x10, 2415919069
c.lw x13, 0(x10)
fcvt.d.w f17, x14
csrrs x19, fflags, x0
li x8, 2415919035
amoand.d.aq x14, x14, (x8)
c.addi x18, -19
li x11, 2415919038
sd x15, 14(x11)
addi x16, x17, 1090
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x18
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 11(x8)
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x17, x19
bclri x20, x15, 15
c.ebreak
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x18
and x19, x16, x16
c.srai x15, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x20, 63
li x10, 2415919055
flw f14, 9(x10)
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x19, (x12)
li x11, 2415919042
sw x14, 5(x11)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x12)
fle.d x17, f13, f20
csrrs x14, fflags, x0
fence.tso
c.srai x13, 48
fcvt.s.w f13, x18, rdn
csrrs x14, fflags, x0
c.xor x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x19, x15, 35
li x12, 2415919050
sd x19, 4(x12)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x19, f17, f17
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x19, fflags, x0
fnmsub.d f15, f17, f15, f14, rdn
csrrs x18, fflags, x0
fcvt.l.d x14, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919054
lw x20, 8(x12)
fmsub.d f17, f14, f15, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919058
amoor.w.aq x14, x15, (x10)
fence.i
sraiw x19, x17, 18
c.ebreak
fsgnj.s f18, f15, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x10)
csrrs x19, fflags, x0
fence.i
flt.d x16, f16, f16
csrrs x20, fflags, x0
fsgnjx.s f14, f19, f16
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x19, x17, 459
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
add.uw x19, x15, x18
fclass.s x13, f17
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 9(x10)
csrrs x19, fflags, x0
xor x18, x17, x19
subw x15, x19, x18
mulw x18, x18, x18
fleq.d x17, f18, f20
csrrs x16, fflags, x0
fltq.s x16, f14, f19
csrrs x16, fflags, x0
fltq.s x19, f19, f16
csrrs x20, fflags, x0
fcvt.d.s f19, f13
csrrs x14, fflags, x0
li x12, 2415919062
sd x14, 10(x12)
li x12, 2415919072
c.sw x13, 16(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
slliw x17, x20, 21
lui x15, 389120
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x14, x13, 3
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x12)
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fmul.s f18, f13, f18, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 4
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
binvi x14, x17, 11
remuw x14, x18, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x8, 2415919066
lb x19, 10(x8)
fence ior, orw
li x8, 2415919039
ld x17, 9(x8)
fmaxm.s f16, f19, f18
csrrs x16, fflags, x0
subw x18, x13, x16
ctz x16, x13
c.ebreak
sllw x18, x16, x14
fmsub.s f18, f13, f18, f13, rtz
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -401
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f17, f20, f16, rne
csrrs x13, fflags, x0
fcvt.w.s x14, f14, dyn
csrrs x19, fflags, x0
divw x13, x16, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
fence.i
fmin.d f13, f17, f13
csrrs x20, fflags, x0
c.addi x17, 30
li x8, 2415919049
c.ld x13, 0(x8)
remw x19, x13, x15
c.addi x14, -26
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x20, x13
andi x18, x17, -1272
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x20, fflags, x0
c.sub x13, x15
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x9)
bexti x17, x13, 47
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
fmaxm.s f17, f16, f17
csrrs x20, fflags, x0
fmaxm.s f16, f14, f15
csrrs x14, fflags, x0
li x12, 2415919065
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x17, (x12)
fcvt.d.wu f16, x15
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x19, 224
fcvtmod.w.d x13, f20, rtz
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -25
c.add x16, x16
sra x16, x17, x14
fli.d f13, 0.4375
csrrs x14, fflags, x0
fence.tso
fli.s f16, 1.0
csrrs x20, fflags, x0
add.uw x16, x14, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x17
ctz x14, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, dyn
csrrs x15, fflags, x0
fence.i
fcvt.w.s x16, f14, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x15, (x8)
sltiu x16, x13, 1876
bclr x19, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x17, x15, x15
add.uw x17, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x11)
xor x14, x13, x16
c.nop
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, dyn
csrrs x14, fflags, x0
li x12, 2415919033
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x15, (x12)
slliw x20, x14, 16
fnmsub.s f18, f17, f19, f19, rdn
csrrs x15, fflags, x0
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x10, 2415919046
amoxor.w.aqrl x17, x13, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x18, x14
li x10, 2415919064
amomin.w x17, x18, (x10)
li x2, 2415919054
c.ldsp x13, 16(sp)
fnmsub.d f16, f19, f20, f18, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x13
li x11, 2415919045
lb x16, 9(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x16
fminm.d f20, f19, f15
csrrs x18, fflags, x0
li x9, 2415919072
amoor.w.aq x19, x18, (x9)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x12)
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x15
c.nop
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
li x2, 2415919034
c.swsp x19, 0(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x14, x20, x15
fsgnjx.s f14, f14, f20
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x2, 2415919035
c.lwsp x13, 4(sp)
fmadd.d f15, f13, f13, f18, dyn
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x15, x19, 54
fcvt.d.s f18, f18
csrrs x13, fflags, x0
fcvt.s.lu f13, x13, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x19, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f15, f19, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
zext.h x14, x13
sext.b x19, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fsub.d f17, f17, f14, rup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 38
li x10, 2415919046
fld f16, 11(x10)
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1855
csrrsi x13, dscratch1, 28
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x18, (x10)
remu x17, x14, x14
fcvt.s.l f18, x16, rup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x14, x14, x17
li x11, 2415919041
c.sd x13, 0(x11)
zext.h x13, x16
fltq.s x17, f15, f13
csrrs x13, fflags, x0
fsgnjx.d f16, f19, f17
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f18, f15, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x14, (x8)
fltq.s x20, f18, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x14, f15, f18
csrrs x14, fflags, x0
sltiu x20, x13, -949
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 53
li x9, 2415919060
fsd f17, 13(x9)
csrrs x19, fflags, x0
li x2, 2415919053
c.swsp x20, 8(sp)
srai x17, x17, 5
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x18, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x19
fcvt.lu.d x14, f19, rtz
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x8)
csrrs x13, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 3(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srlw x14, x17, x17
c.xor x14, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x11, 2415919036
li x16, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x20, (x11)
li x14, 1124736212
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, dcsr, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 10
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
mulw x18, x19, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x20
li x11, 2415919056
lhu x13, 3(x11)
or x18, x16, x19
mulhu x16, x14, x20
sext.h x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f14, f13, rne
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 5(x10)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1559
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x16, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x15, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
ctzw x18, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x17, (x11)
li x12, 2415919039
lb x17, 9(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919051
amoxor.w.aqrl x13, x14, (x11)
li x8, 2415919033
c.sw x13, 8(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x20, (x12)
cpopw x17, x13
fdiv.s f19, f15, f20, dyn
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3127499538446897834 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
fmadd.s f14, f14, f18, f19, dyn
csrrs x14, fflags, x0
c.srli x15, 26
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x13, x14, x15
froundnx.s f19, f15, rup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
remw x17, x14, x19
li x8, 2415919050
amoand.w.aq x17, x19, (x8)
li x2, 2415919065
c.sdsp x16, 8(sp)
fsub.s f16, f16, f14, dyn
csrrs x14, fflags, x0
li x8, 2415919065
flw f13, 4(x8)
csrrs x18, fflags, x0
add.uw x20, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.h x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x20
li x9, 2415919032
amomax.w x17, x14, (x9)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
add.uw x17, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x18, -93
li x11, 2415919044
amoand.d x17, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x20, f17
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x9, 2415919064
amoswap.d.aq x14, x19, (x9)
sh1add x15, x20, x20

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