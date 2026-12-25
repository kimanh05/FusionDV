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
li x13, 0x2ff3a7636cf9cfb4
li x14, 0xbba9ae2f76a44750
li x15, 0x782e83593e9a3aa8
li x16, 0xed49c78108625605
li x17, 0x5d292d7baa3cc65f
li x18, 0x928b8e60a5370502
li x19, 0x25feb178ae41ecaa
li x20, 0x2bcdb518703236b3
li x8, 0xe0c29c4e3975cc17
fmv.d.x f13, x8
li x8, 0xebf9364229833908
fmv.d.x f14, x8
li x8, 0x5cecc7df0f99f4e5
fmv.d.x f15, x8
li x8, 0xf48440219ac39345
fmv.d.x f16, x8
li x8, 0xbc0460892868a11b
fmv.d.x f17, x8
li x8, 0x6e7790dace87623a
fmv.d.x f18, x8
li x8, 0x4be369ff8b6c6930
fmv.d.x f19, x8
li x8, 0x511915ae9f450cad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3dee1863cc67d9da
sd x10, 0(x9)
li x10, 0x982602213de3887c
sd x10, 8(x9)
li x10, 0x8af4aae3cf146316
sd x10, 16(x9)
li x10, 0x112c9a133c884fd9
sd x10, 24(x9)
li x10, 0xec8b3332404faace
sd x10, 32(x9)
li x10, 0x3af6c9aec4725631
sd x10, 40(x9)
li x10, 0x2973d39fe648f900
sd x10, 48(x9)
li x10, 0x92b08530554c2423
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x17, x18
fcvt.d.wu f15, x17
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x15, (x10)
li x11, 2415919063
amoand.w.aq x19, x19, (x11)
fadd.d f13, f19, f17, rne
csrrs x17, fflags, x0
c.xor x14, x15
li x10, 2415919045
amomin.w.aqrl x13, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x13, x19
fmaxm.s f15, f16, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x20
or x13, x19, x15
mulhsu x17, x14, x18
fsqrt.d f13, f18, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x20, x14
fmaxm.s f16, f13, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x17, f18, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f14, f18, f14
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x15, x19, x14
fli.s f20, 1.25
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
fsgnjx.d f16, f18, f17
csrrs x15, fflags, x0
sext.h x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
slliw x19, x15, 12
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x14, x14, 1184
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x17, 530
li x12, 2415919034
fld f18, 10(x12)
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x15, x15
flt.d x17, f13, f13
csrrs x14, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.wu.s x20, f13, rne
csrrs x16, fflags, x0
c.lui x15, 0x19
li x17, 0 # SDModel boundary_value: integer boundary operand
min x16, x17, x19
c.lui x19, 0x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x17, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x16, x17
bclr x14, x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x19, x15
li x11, 2415919057
amoadd.d.aqrl x15, x14, (x11)
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x14
fcvt.s.wu f14, x17, rup
csrrs x16, fflags, x0
add.uw x15, x13, x16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x15
fnmadd.s f14, f18, f18, f18, rtz
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x15, 1589
fence.i
sra x16, x17, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 30
fmaxm.d f15, f16, f20
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x14, fflags, x0
fsgnjn.d f13, f15, f16
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x16, (x8)
add.uw x18, x14, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x16, (x11)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 13(x9)
clzw x14, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x14
fcvt.d.l f18, x20, rtz
csrrs x13, fflags, x0
c.andi x15, 28
sext.h x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x16, x13
fence.i
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 25
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x20, x15, 1304
binvi x16, x19, 61
fcvt.l.d x16, f20, rdn
csrrs x17, fflags, x0
mulhu x19, x17, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1457
li x12, 2415919057
sw x18, 8(x12)
fnmsub.s f13, f14, f14, f13, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x18, x14
divu x14, x15, x16
li x8, 2415919057
amoor.w.rl x14, x20, (x8)
fence.i
froundnx.s f19, f18, rne
csrrs x13, fflags, x0
fmadd.s f16, f19, f18, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919071
lwu x18, 15(x12)
li x11, 2415919066
amoxor.d.aq x16, x13, (x11)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 9(x9)
csrrs x18, fflags, x0
fsub.s f17, f17, f13, rup
csrrs x19, fflags, x0
fltq.d x14, f20, f16
csrrs x15, fflags, x0
fleq.s x15, f20, f18
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x16, x18, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x18, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x20, (x8)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x14
csrrci x17, cycle, 13
li x11, 2415919070
lwu x19, 13(x11)
sltiu x20, x15, -1089
srliw x14, x18, 8
divw x15, x18, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x17
fli.d f15, 0x1.0p-7
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
sh1add x14, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.lui x18, 0xfffe2
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
sh3add.uw x19, x13, x20
c.or x15, x13
sraw x18, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 26
fmv.x.w x19, f15
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x17
zext.h x13, x19
flt.d x17, f16, f13
csrrs x19, fflags, x0
sraw x18, x20, x20
cpop x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, fflags, 8
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x10)
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 13(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x16, (x12)
li x11, 2415919070
c.sw x15, 4(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x20, (x10)
fmsub.d f18, f18, f15, f14, rne
csrrs x16, fflags, x0
bclr x13, x15, x18
mulw x19, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x17, f18, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rdn
csrrs x13, fflags, x0
fleq.d x18, f16, f16
csrrs x17, fflags, x0
clz x16, x14
fcvt.s.d f18, f18, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919071
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x8)
fcvt.d.wu f18, x17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919044
sh x18, 3(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x15
c.add x16, x16
fence.tso
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
li x9, 2415919068
sb x13, 6(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f19, f16, rne
csrrs x13, fflags, x0
sltiu x17, x15, -783
froundnx.d f14, f14, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919043
amominu.w x14, x18, (x10)
li x8, 2415919042
sh x13, 3(x8)
addw x20, x16, x17
bseti x14, x14, 6
fsub.d f14, f14, f15, rdn
csrrs x13, fflags, x0
sltiu x20, x15, 1654
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x17, f16, dyn
csrrs x16, fflags, x0
mul x17, x13, x15
fmsub.d f16, f14, f15, f20, rdn
csrrs x18, fflags, x0
fdiv.d f19, f19, f18, dyn
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -3
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x20, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x19
bclr x20, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f14, f15, f17, f14, rmm
csrrs x15, fflags, x0
c.and x13, x13
sltiu x18, x19, 26
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x15, (x9)
li x11, 2415919032
lbu x17, 8(x11)
froundnx.s f15, f17, dyn
csrrs x18, fflags, x0
froundnx.s f13, f13, rtz
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
srlw x15, x17, x13
li x9, 2415919041
amoand.w.aqrl x13, x13, (x9)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 10(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x18, x18, x16
li x9, 2415919037
lh x14, 7(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
fcvt.l.d x13, f14, dyn
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x15, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsqrt.s f20, f17, rup
csrrs x13, fflags, x0
li x2, 2415919058
c.lwsp x13, 4(sp)
li x9, 2415919034
amoor.w x16, x13, (x9)
li x10, 2415919067
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x14, (x10)
sltu x15, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919039
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x15, (x10)
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x19, x15, x15
fsqrt.s f13, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919041
amomin.w.rl x18, x14, (x12)
c.slli x14, 36
fcvt.s.wu f20, x17, dyn
csrrs x19, fflags, x0
fsgnjn.d f18, f15, f14
csrrs x15, fflags, x0
mulw x20, x15, x16
bseti x19, x17, 1
li x8, 2415919045
amoswap.d x17, x15, (x8)
rem x17, x17, x17
c.and x14, x15
andi x13, x14, -95
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, -31
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fsgnjn.d f19, f15, f13
csrrs x18, fflags, x0
sh1add.uw x15, x16, x15
li x20, -3038181011255035789
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, instret, x20
fmv.x.d x19, f20
csrrs x18, fflags, x0
remw x17, x14, x15
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x19, 5885109508514975014
csrrc x18, time, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1094400858 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2974180680 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x9)
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 14
fminm.s f13, f15, f16
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x13, (x10)
li x8, 2415919060
ld x13, 15(x8)
fli.s f16, 0.4375
csrrs x13, fflags, x0
flt.d x14, f18, f20
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 2003
srl x13, x20, x18
fence rw, iorw
max x19, x13, x19
li x9, 2415919051
amominu.d.aqrl x20, x18, (x9)
fmv.x.w x18, f15
csrrs x19, fflags, x0
li x9, 2415919066
amoadd.d.aqrl x13, x17, (x9)
li x8, 2415919055
amoand.d x18, x14, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.s x17, f15
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 9
mulhu x19, x18, x16
fltq.d x16, f18, f19
csrrs x20, fflags, x0
fmaxm.s f17, f16, f20
csrrs x13, fflags, x0
minu x16, x19, x15
cpop x19, x17
minu x20, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x15, x20, 709
fcvt.wu.d x20, f16, rdn
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x15
slliw x20, x19, 23
bext x20, x18, x16
slt x19, x13, x18
fround.s f20, f18, rmm
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, 25
li x8, 2415919048
lb x17, 1(x8)
slli.uw x15, x16, 0
rem x15, x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
fsqrt.s f19, f14, rtz
csrrs x18, fflags, x0
fmax.d f19, f17, f15
csrrs x13, fflags, x0
li x11, 2415919032
fsw f13, 13(x11)
csrrs x15, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 6(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f20, x16, dyn
csrrs x13, fflags, x0
bexti x15, x20, 39
fcvt.l.d x20, f20, dyn
csrrs x15, fflags, x0
li x11, 2415919036
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x18, (x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x13
ctz x15, x20
fleq.d x17, f16, f15
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
clzw x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1648483769752392404 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6924840838437247061 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
minu x13, x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1087
li x8, 2415919037
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x18, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x20, (x8)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 16
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x13
fmsub.s f20, f15, f14, f19, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
and x14, x18, x19
addiw x17, x18, 340
lui x15, 1028096
li x11, 2415919057
sd x20, 15(x11)
li x9, 2415919046
amoand.d.aqrl x15, x15, (x9)
ctz x17, x14
c.addi16sp sp, 16
fcvt.d.lu f19, x18, rdn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -7
fcvt.w.d x14, f16, dyn
csrrs x19, fflags, x0
csrrsi x14, fcsr, 13
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x17, x18, 30
li x8, 2415919052
lbu x17, 3(x8)
flt.s x19, f19, f14
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 5(x12)
or x19, x17, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3307090975 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x18, (x11)
csrrci x15, cycle, 2
csrrci x20, instret, 15
c.add x18, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x16, x14
sra x20, x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1569
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fsgnjx.d f18, f17, f17
csrrs x17, fflags, x0
li x8, 2415919057
amomax.d x19, x17, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x20
fence or, ior
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
srlw x18, x15, x15
li x8, 2415919040
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
max x14, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x15, (x11)
fence.i
li x12, 2415919047
fsw f17, 15(x12)
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1652
slt x16, x17, x20
slt x14, x18, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
addi x15, x17, 1575
c.andi x15, 22
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 1192
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x17
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 7(x11)
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 9(x11)
csrrs x19, fflags, x0
li x9, 2415919043
c.lw x13, 0(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x15, (x12)
c.ebreak
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
xori x16, x20, -542
max x17, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x16, x14, 1330
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x20
divw x17, x15, x20
c.or x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rtz
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x19
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f13, f18
csrrs x14, fflags, x0
ctzw x19, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x19
fmin.s f20, f18, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f18, f18, f18, f15, dyn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -15
fcvt.l.d x17, f13, rmm
csrrs x19, fflags, x0
fmv.x.w x17, f15
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x20, x17
fli.s f15, 0.4375
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
binvi x17, x15, 25
li x9, 2415919033
amoswap.w x13, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x19, f13, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f19, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x16, 1 # SDModel boundary_value: integer boundary operand
xor x20, x16, x15
fcvt.s.wu f19, x20, dyn
csrrs x17, fflags, x0
sh3add x16, x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
bclri x15, x17, 4
fence.i
sltiu x16, x18, 1999
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x14
sub x14, x15, x15
bclri x19, x13, 19
rem x14, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f15, f20, rne
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x15
slt x20, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919036
c.sd x14, 8(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 0(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f13, 32768.0
csrrs x14, fflags, x0
mulhsu x18, x20, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f18, f16
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x20, x20
remuw x17, x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x19, x18
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4356961361776169563 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 607764655131657357 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x15, x14
fcvtmod.w.d x17, f15, rtz
csrrs x13, fflags, x0
li x10, 2415919048
fsd f13, 13(x10)
csrrs x20, fflags, x0
li x9, 2415919056
amomaxu.w.aq x20, x14, (x9)
li x10, 2415919042
c.sd x15, 16(x10)
mulw x20, x14, x15
fmax.s f14, f19, f13
csrrs x14, fflags, x0
c.addi x15, 16
li x9, 2415919045
amoswap.w.aq x18, x19, (x9)
sext.h x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x15, x20
fdiv.d f13, f20, f20, rmm
csrrs x16, fflags, x0
mul x15, x20, x15
c.andi x15, -22
fcvt.s.lu f18, x16, dyn
csrrs x18, fflags, x0
fnmsub.s f20, f14, f13, f17, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919041
lh x13, 12(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 50
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x12)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x14, x15
c.ebreak
li x11, 2415919036
lwu x14, 3(x11)
li x11, 2415919043
fsw f18, 8(x11)
csrrs x20, fflags, x0
fmv.x.d x14, f16
csrrs x19, fflags, x0
fcvt.d.s f14, f18
csrrs x16, fflags, x0
fmv.w.x f18, x19
csrrs x14, fflags, x0
add.uw x16, x13, x18
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x15
fence rw, orw
fmv.d.x f17, x18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f18, f13, f13, f13, rmm
csrrs x20, fflags, x0
li x8, 2415919049
amoor.w.rl x14, x16, (x8)
fltq.d x18, f16, f13
csrrs x20, fflags, x0
li x10, 2415919034
amominu.w x17, x15, (x10)
li x9, 2415919068
amoswap.w.aq x16, x14, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 13(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f16, x15
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x17, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f18, 0x1.0p-8
csrrs x17, fflags, x0
fcvt.wu.d x18, f18, dyn
csrrs x19, fflags, x0
mulh x18, x20, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x13, 42
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sll x14, x17, x19
c.sub x13, x13
c.lui x20, 0x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x19
fmax.d f20, f14, f14
csrrs x19, fflags, x0
c.mv x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x16, fflags, x0
fmaxm.d f18, f19, f20
csrrs x20, fflags, x0
c.addi16sp sp, 16
fnmsub.s f20, f19, f13, f15, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919046
amoand.d x15, x16, (x12)
sltiu x15, x13, -552
maxu x18, x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x17, x20, (x10)
and x13, x20, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x16
sh1add.uw x20, x16, x15
fmv.d.x f14, x18
csrrs x18, fflags, x0
li x10, 2415919068
c.sw x14, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x13, x19, 4
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fcvt.d.s f17, f13
csrrs x16, fflags, x0
li x11, 2415919067
lwu x16, 1(x11)
c.ebreak
feq.s x17, f17, f14
csrrs x19, fflags, x0
divw x14, x18, x14
srli x19, x14, 34
fcvt.s.w f15, x17, dyn
csrrs x17, fflags, x0
fcvt.wu.d x17, f16, rup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f17, x16, dyn
csrrs x18, fflags, x0
mul x17, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x19, x17, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x16, fflags, x0
sraw x19, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.d f17, f13, rdn
csrrs x18, fflags, x0
fnmsub.d f19, f17, f18, f14, rup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 55
max x19, x18, x14
mulw x17, x14, x17
slti x17, x18, 1093
li x11, 2415919039
amomax.d x15, x17, (x11)
srl x17, x16, x13
c.srli x14, 31
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srlw x20, x15, x16
fleq.d x17, f19, f19
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x11)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x11, 2415919067
c.ld x15, 16(x11)
fli.s f17, 0.4375
csrrs x20, fflags, x0
fcvt.w.d x17, f16, rne
csrrs x15, fflags, x0
fsgnjn.s f15, f13, f16
csrrs x15, fflags, x0
fle.d x16, f17, f15
csrrs x20, fflags, x0
fle.s x18, f17, f19
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x20, 257
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919055
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x16, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x18, x14, (x8)
fcvt.d.s f16, f13
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x18, x13, 56
li x10, 2415919039
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x20, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f16, f18, f18
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 8(x8)
fminm.d f19, f15, f19
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x14, x18, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x19, -1561
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f15, 0.75
csrrs x14, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x14, (x12)
li x16, 2505113571020696794
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x16
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x19, 682
fminm.s f20, f15, f14
csrrs x14, fflags, x0
flt.d x19, f13, f20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3168263313 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2642995138 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919050
c.ld x15, 16(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x19, (x8)
sh3add.uw x18, x13, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f16, f18, rmm
csrrs x20, fflags, x0
or x14, x16, x16
fmadd.d f14, f18, f14, f13, rdn
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x12)
csrrs x15, fflags, x0
fmul.d f15, f19, f13, rdn
csrrs x20, fflags, x0
fsgnj.d f19, f16, f17
csrrs x19, fflags, x0
li x12, 2415919053
li x19, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x13, (x12)
fli.s f15, inf
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x16, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f18, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x15, x14
fence.i
fle.d x19, f15, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x15, x16
fli.d f16, 4.0
csrrs x18, fflags, x0
fence.i
min x14, x17, x20
fcvt.l.s x19, f14, rne
csrrs x15, fflags, x0
fmv.x.d x20, f20
csrrs x16, fflags, x0
li x9, 2415919071
c.ld x14, 16(x9)
c.li x20, -22
c.srli x13, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh2add.uw x15, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x20, 59
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919044
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x14, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
c.add x18, x20
li x12, 2415919049
lh x19, 6(x12)
fsgnjx.s f13, f15, f18
csrrs x20, fflags, x0
fle.d x14, f15, f20
csrrs x17, fflags, x0
srliw x15, x16, 15
flt.d x17, f15, f13
csrrs x18, fflags, x0
fsgnj.d f19, f18, f18
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rdn
csrrs x13, fflags, x0
remu x20, x14, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
c.sub x14, x14
fclass.s x13, f17
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 60
fcvtmod.w.d x17, f17, rtz
csrrs x18, fflags, x0
bclr x18, x19, x18
c.srli x14, 6
sra x18, x19, x18
fdiv.s f15, f18, f14, rup
csrrs x14, fflags, x0
xor x13, x18, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
c.li x13, 5
sh2add.uw x20, x20, x16
sh3add x18, x13, x16
fmsub.s f13, f20, f16, f20, dyn
csrrs x19, fflags, x0
fmax.d f16, f15, f17
csrrs x19, fflags, x0
li x10, 2415919034
amoand.d.rl x19, x15, (x10)
fmaxm.d f16, f13, f19
csrrs x15, fflags, x0
li x18, 8065217890303303604
csrrw x18, time, x18
c.srai x13, 39
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
cpop x20, x20
fence.i
csrrci x20, dcsr, 18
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