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
li x13, 0xb90bc4d99a889ad8
li x14, 0x2fdfda5ba01f8561
li x15, 0x326579e0a702f73c
li x16, 0x62a5b8e1032a6070
li x17, 0xcd671181a160f2a9
li x18, 0x74cd7134e4a87bf1
li x19, 0x95f1f36949f61f2b
li x20, 0xb4ad137be9294d24
li x8, 0x6d1290c7d129ec66
fmv.d.x f13, x8
li x8, 0xc7bf2b798c95e5f2
fmv.d.x f14, x8
li x8, 0xb4c72aba75df40eb
fmv.d.x f15, x8
li x8, 0xcf988da24e5a0fa2
fmv.d.x f16, x8
li x8, 0x8c8be66508446825
fmv.d.x f17, x8
li x8, 0xc7669091661db480
fmv.d.x f18, x8
li x8, 0x2ae1e55f7e72a58c
fmv.d.x f19, x8
li x8, 0xf0f44aafe6e88a92
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc385f1788c4c2b83
sd x10, 0(x9)
li x10, 0xe27b62bf96f8ae12
sd x10, 8(x9)
li x10, 0xb3d55cc79fe4e7e0
sd x10, 16(x9)
li x10, 0x2c2a195a1736a3ba
sd x10, 24(x9)
li x10, 0xd6c5e75a5302fab4
sd x10, 32(x9)
li x10, 0xc51935d81ed01af8
sd x10, 40(x9)
li x10, 0x3d3c57b83f3ee972
sd x10, 48(x9)
li x10, 0x3048ce51ac467150
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
min x15, x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
or x20, x17, x17
li x11, 2415919058
amoand.w.aqrl x19, x15, (x11)
fcvtmod.w.d x17, f20, rtz
csrrs x19, fflags, x0
fcvt.lu.s x15, f19, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
fsgnj.s f14, f20, f15
csrrs x18, fflags, x0
fmaxm.d f19, f18, f19
csrrs x19, fflags, x0
mulhu x19, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f17, 1.25
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919043
amomax.d x17, x17, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, -1955
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x20
fmadd.s f20, f19, f14, f20, rup
csrrs x14, fflags, x0
mul x14, x13, x20
divuw x20, x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 48
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x19, (x10)
fmv.w.x f16, x14
csrrs x14, fflags, x0
c.lui x18, 0x3
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x15, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x15, x17
c.slli x20, 55
sltiu x15, x16, 422
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f20, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f16, f14, f15, f14, rdn
csrrs x18, fflags, x0
sh2add.uw x17, x14, x13
fcvt.s.d f15, f13, rtz
csrrs x20, fflags, x0
li x12, 2415919036
amomin.d.aqrl x16, x14, (x12)
li x8, 2415919055
sw x13, 11(x8)
fnmsub.d f15, f18, f18, f14, dyn
csrrs x16, fflags, x0
c.nop
orc.b x14, x16
binvi x14, x20, 59
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
bclri x15, x15, 21
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x15, (x10)
remuw x16, x17, x14
sh2add x19, x17, x19
c.addi x16, -18
fmaxm.s f17, f15, f17
csrrs x13, fflags, x0
flt.d x13, f18, f18
csrrs x17, fflags, x0
fsgnjn.d f19, f16, f15
csrrs x15, fflags, x0
li x11, 2415919057
amoor.w x17, x18, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
c.addi16sp sp, 16
sltiu x15, x17, 664
mulh x15, x19, x13
orc.b x14, x20
fmin.d f17, f17, f19
csrrs x18, fflags, x0
li x11, 2415919068
lw x19, 2(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x13, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919045
amoswap.d.aqrl x19, x15, (x10)
fnmadd.d f16, f18, f18, f20, rne
csrrs x19, fflags, x0
zext.h x13, x17
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 5(x11)
csrrs x20, fflags, x0
fcvt.s.d f13, f13, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 24
li x16, -1 # SDModel boundary_value: integer boundary operand
and x16, x16, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x16, x20, (x10)
c.lui x14, 0xd
sh1add.uw x15, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x19, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x16, mtval2, 19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x20, x13
slli x17, x18, 53
c.lui x18, 0xfffe5
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence irw, w
sllw x20, x14, x17
li x12, 2415919040
amoadd.d.rl x15, x16, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x17, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rmm
csrrs x19, fflags, x0
li x9, 2415919038
fld f20, 9(x9)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x14, dpc, 18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
add x20, x17, x15
li x10, 2415919066
amomaxu.w.rl x17, x17, (x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x17
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x17
fcvt.wu.d x18, f13, rdn
csrrs x19, fflags, x0
fmul.s f13, f19, f13, dyn
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x19, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f19, f18
csrrs x17, fflags, x0
fminm.d f16, f16, f19
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x20
c.lui x14, 0xfffe3
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x18
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x13, x14
fltq.s x13, f13, f18
csrrs x13, fflags, x0
li x10, 2415919045
li x13, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x19, (x10)
li x2, 2415919058
c.ldsp x18, 0(sp)
fltq.d x18, f20, f14
csrrs x17, fflags, x0
fmax.d f13, f13, f18
csrrs x16, fflags, x0
li x8, 2415919070
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x13, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 5(x9)
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 8(x11)
c.li x19, -29
slt x19, x16, x18
sh1add x15, x17, x13
fcvt.s.d f19, f20, rtz
csrrs x13, fflags, x0
bclri x13, x16, 8
fence iow, r
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919067
amoswap.w.rl x19, x14, (x12)
li x11, 2415919036
amoxor.w.rl x14, x16, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
fence.i
bclri x14, x15, 4
bclr x18, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
bset x16, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x16
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
ori x17, x19, -350
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x12)
c.srai x15, 55
fmaxm.s f16, f15, f16
csrrs x19, fflags, x0
fence.tso
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x16
li x2, 2415919051
c.swsp x15, 4(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
li x12, 2415919053
amomin.w.aq x16, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.w.d x18, f20, rup
csrrs x18, fflags, x0
fadd.s f14, f14, f18, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x20, x20, 113
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f15, f17, f15
csrrs x14, fflags, x0
c.addi x13, -8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x16, f15, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x14, x20
li x11, 2415919041
lw x13, 0(x11)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x16, 61
c.addi x13, 23
li x11, 2415919058
lb x18, 15(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmv.x.w x13, f18
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fsgnjn.s f19, f14, f15
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x16
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
fminm.s f20, f19, f15
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 10
li x11, 2415919064
flw f14, 13(x11)
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x15, 32
fsgnj.d f14, f19, f13
csrrs x18, fflags, x0
fcvt.s.l f19, x16, rdn
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 2
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 12
li x10, 2415919067
ld x20, 10(x10)
c.lui x20, 0xfffe9
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x16, (x9)
csrrsi x16, fcsr, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x20, x20, 46
c.slli x17, 44
min x16, x19, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x20, 5
fcvt.d.w f15, x13
csrrs x17, fflags, x0
li x11, 2415919060
fsw f16, 14(x11)
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x12)
srlw x16, x20, x15
sltiu x17, x14, -1168
fsgnjn.s f13, f20, f20
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x17, (x8)
slt x14, x19, x14
sh3add x18, x19, x20
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 1(x11)
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 59
li x8, 2415919045
c.sw x15, 0(x8)
li x11, 2415919051
amoadd.d.aq x17, x14, (x11)
fcvt.s.l f15, x20, dyn
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x17, 580
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x19, x13
fmv.w.x f18, x19
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x14
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x8)
li x2, 2415919050
c.swsp x19, 0(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 783769656 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x18, x19, x18
fence.i
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x8)
li x11, 2415919069
lwu x14, 0(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x17
li x9, 2415919048
fld f20, 11(x9)
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x20, x20, x18
froundnx.s f13, f18, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x18, fflags, x0
divuw x14, x16, x18
fleq.d x17, f13, f13
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919039
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x19, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
remuw x17, x14, x14
xori x15, x20, -1785
li x11, 2415919042
amominu.d.rl x19, x15, (x11)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x8, 2415919051
flw f17, 15(x8)
csrrs x19, fflags, x0
fleq.s x13, f18, f20
csrrs x20, fflags, x0
srl x18, x16, x13
li x10, 2415919065
sw x15, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f16, f19, f16
csrrs x13, fflags, x0
fcvt.d.w f16, x17
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x9, 2415919050
flw f20, 7(x9)
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x17, (x11)
fmaxm.s f17, f15, f14
csrrs x13, fflags, x0
ctz x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7998039613441027548 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7016019794056396373 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x20, (x9)
div x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x16
bexti x16, x18, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x18, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x16, x16, (x11)
fsub.d f20, f20, f17, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 4(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fminm.d f14, f19, f13
csrrs x19, fflags, x0
c.nop
c.or x14, x15
froundnx.d f13, f19, dyn
csrrs x13, fflags, x0
c.li x17, 19
divu x16, x19, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919049
amoswap.d.aqrl x17, x17, (x9)
fround.s f20, f18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f14, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 52
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x17, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6976842150338698556
csrrc x20, mtval2, x14
fcvt.s.l f20, x19, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rup
csrrs x15, fflags, x0
fdiv.s f18, f19, f16, rdn
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
bexti x16, x17, 43
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x11, 2415919033
c.ld x15, 0(x11)
li x8, 2415919067
c.sw x13, 16(x8)
csrrsi x13, mcause, 30
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x18
fmadd.s f19, f13, f14, f17, rne
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addw x15, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
bset x16, x20, x13
feq.s x18, f15, f20
csrrs x13, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x20, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rdn
csrrs x15, fflags, x0
li x10, 2415919051
lwu x18, 12(x10)
bexti x14, x14, 27
fltq.d x15, f16, f15
csrrs x14, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x16, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x15, (x9)
fmin.s f17, f17, f16
csrrs x20, fflags, x0
fcvt.lu.d x15, f17, rdn
csrrs x14, fflags, x0
maxu x16, x16, x18
ori x17, x14, -975
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3553542243222143633 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x18, x19
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 7(x9)
li x10, 2415919062
lhu x18, 5(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x16, x19
sext.h x20, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x17, x18, 1327
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f19, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x18, x17, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x20, -692
li x8, 2415919068
c.ld x13, 16(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x19, (x11)
fcvt.s.d f17, f16, rmm
csrrs x19, fflags, x0
bclr x15, x16, x15
fclass.s x13, f18
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 23
srli x14, x16, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x18, 508
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x15, fflags, x0
divw x17, x15, x20
fdiv.d f16, f15, f15, rne
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x15
fclass.d x19, f16
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x13, 469
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x15, x20
sltiu x13, x18, -445
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 38
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
c.addi x18, -14
xor x16, x16, x17
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
li x20, 7716309587423693173
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x14
flt.d x13, f17, f17
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x20, x20
fdiv.d f18, f18, f14, rmm
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x20, 888
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f20, f16
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x20, x16
fmul.s f16, f19, f13, rdn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x9)
csrrs x18, fflags, x0
clz x20, x18
fadd.d f19, f17, f17, rtz
csrrs x19, fflags, x0
li x11, 2415919043
lw x14, 4(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919038
ld x15, 5(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f14, f15, f15, f20, dyn
csrrs x13, fflags, x0
c.sub x15, x13
fcvt.d.w f15, x16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f17, 0x1.0p-7
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x20, f15, f20
csrrs x20, fflags, x0
fnmsub.d f14, f20, f17, f16, rtz
csrrs x18, fflags, x0
sub x19, x14, x18
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x13
fnmadd.d f16, f15, f18, f18, dyn
csrrs x13, fflags, x0
xori x15, x20, -1296
binv x18, x16, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x15, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1141572236
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x17
fleq.s x18, f15, f13
csrrs x19, fflags, x0
fltq.d x20, f18, f13
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x9)
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x15
froundnx.s f19, f20, rne
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x19, 537
fleq.d x18, f17, f13
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x14, 41
fminm.s f20, f17, f19
csrrs x19, fflags, x0
fmaxm.s f19, f19, f15
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 4(x8)
fence.i
fminm.d f15, f19, f19
csrrs x16, fflags, x0
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x14, x13
c.addw x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 519136870 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1631748302 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x16
c.add x19, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x13, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 11
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -12
c.srai x15, 63
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x13, fflags, x0
fmsub.s f16, f19, f19, f14, rdn
csrrs x20, fflags, x0
li x9, 2415919045
sh x20, 4(x9)
li x2, 2415919064
c.sdsp x20, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fltq.d x13, f20, f17
csrrs x20, fflags, x0
cpop x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, dyn
csrrs x18, fflags, x0
fsgnjn.s f14, f18, f13
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x15, x16, x14
c.andi x14, 19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
and x19, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
sh3add x19, x17, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fmaxm.s f19, f17, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -32
bclr x15, x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -26
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x18, x13, x14
fcvt.s.wu f16, x18, rmm
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 2(x9)
max x14, x14, x18
fmaxm.s f14, f20, f16
csrrs x16, fflags, x0
sh1add x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x19, x15, x15
li x10, 2415919065
amoxor.d.aqrl x14, x15, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x10)
srlw x14, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
add x14, x17, x20
li x8, 2415919036
li x20, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x20, (x8)
zext.h x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x19, -2019
fltq.s x17, f18, f18
csrrs x20, fflags, x0
fcvt.w.d x16, f13, rup
csrrs x14, fflags, x0
sub x17, x19, x20
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 2(x9)
fmaxm.d f17, f17, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x16, x14, x18
divw x19, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
c.subw x13, x15
fclass.s x19, f13
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
sll x19, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x13
fli.s f16, 0.75
csrrs x17, fflags, x0
fleq.s x13, f16, f16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919034
lwu x16, 4(x11)
li x9, 2415919044
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x13, (x9)
flt.d x17, f20, f17
csrrs x13, fflags, x0
li x10, 2415919063
amomin.w x20, x16, (x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x18
flt.d x17, f19, f17
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x20, (x12)
froundnx.d f17, f15, rtz
csrrs x18, fflags, x0
fmv.x.d x19, f17
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 5
flt.s x13, f15, f14
csrrs x17, fflags, x0
li x2, 2415919040
c.ldsp x15, 16(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x13
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
addi x14, x20, 107
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x19, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
clz x14, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 16(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
froundnx.s f15, f18, rup
csrrs x18, fflags, x0
fcvt.s.d f18, f19, rne
csrrs x18, fflags, x0
fence.i
lui x14, 905216
fsgnjx.s f16, f17, f16
csrrs x17, fflags, x0
fclass.d x15, f16
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x14
fmadd.s f18, f17, f19, f13, rtz
csrrs x17, fflags, x0
li x8, 2415919044
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x20, (x8)
sh2add.uw x14, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x15, -1933
remuw x19, x18, x15
remu x15, x19, x19
sltiu x20, x20, 1196
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919063
fsd f13, 12(x12)
csrrs x20, fflags, x0
fcvt.d.l f13, x14, rup
csrrs x14, fflags, x0
fcvt.lu.s x17, f18, rne
csrrs x16, fflags, x0
fle.s x15, f18, f16
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x13, (x9)
c.andi x13, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x13
fdiv.s f16, f13, f13, rmm
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x16
bclr x13, x14, x17
c.addiw x13, 29
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
mul x16, x14, x17
clz x20, x16
c.slli x19, 18
slti x13, x17, -1224
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x15, (x8)
fsgnjx.d f18, f18, f13
csrrs x15, fflags, x0
fnmsub.s f19, f16, f16, f15, rup
csrrs x17, fflags, x0
fleq.s x14, f13, f20
csrrs x13, fflags, x0
sh2add x15, x18, x17
sll x15, x17, x13
fence.i
sll x19, x13, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -290
fleq.d x19, f18, f13
csrrs x20, fflags, x0
c.xor x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919040
amoand.w x14, x14, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x19, x13, -979
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f16, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x15, x13, 16
fcvt.d.l f18, x15, dyn
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x8)
lui x14, 823296
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rdn
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x15, x15, x17
remw x17, x16, x14
ctz x15, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
fround.s f20, f13, rup
csrrs x14, fflags, x0
sub x17, x15, x14
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 1(x10)
feq.s x20, f18, f15
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x20, (x12)
fcvt.s.d f18, f20, rdn
csrrs x19, fflags, x0
li x11, 2415919057
amominu.w.rl x20, x18, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f16, f13, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x13, x18
fcvt.lu.d x14, f18, dyn
csrrs x16, fflags, x0
sext.h x18, x15
li x2, 2415919036
c.sdsp x20, 16(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x17, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x12, 2415919061
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x17, (x12)
li x8, 2415919045
sb x19, 5(x8)
fence.i
froundnx.d f14, f15, dyn
csrrs x15, fflags, x0
sltu x19, x19, x15
li x9, 2415919056
amoand.d.rl x19, x18, (x9)
li x12, 2415919069
amomin.d.aq x13, x14, (x12)
li x9, 2415919048
amomax.d.aqrl x17, x20, (x9)
c.addi x19, 6
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x14, x14, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x17, x13, (x12)
fcvt.d.w f18, x15
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, dyn
csrrs x13, fflags, x0
c.subw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.x.d x19, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f20, f18, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x15
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x19
c.addi x17, 5
li x15, -19749451982708989
csrrs x18, mtval, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -896
fround.d f15, f18, dyn
csrrs x14, fflags, x0
fsgnj.d f13, f13, f15
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x15, (x11)
li x11, 2415919070
amoadd.w.aq x18, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f19, x17, rup
csrrs x15, fflags, x0
c.sub x15, x15
fmax.d f18, f20, f16
csrrs x15, fflags, x0
clz x14, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x16, x20, 10
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x10)
srl x13, x16, x16
froundnx.s f20, f20, rup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
fmaxm.s f15, f18, f20
csrrs x20, fflags, x0
li x9, 2415919071
amoand.w.rl x19, x16, (x9)
fence ow, ow
sext.b x20, x17
li x8, 2415919065
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x20, x18, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x10, 2415919035
amoswap.w.aqrl x15, x18, (x10)
c.andi x14, 1
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13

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