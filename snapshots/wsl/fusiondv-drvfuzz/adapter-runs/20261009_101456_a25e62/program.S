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
li x13, 0x796b884ab2f7d2cf
li x14, 0xbeadb8a6b3eb043c
li x15, 0x37330b34cc15465e
li x16, 0xc415e3bd3bb5a042
li x17, 0x819f32ecedbcc513
li x18, 0x9e06777ace8dd96
li x19, 0x1eebc7a5d727f221
li x20, 0xf882090e9a6a447f
li x8, 0xd2d727b763085f35
fmv.d.x f13, x8
li x8, 0x9b4ff6bdafc16da0
fmv.d.x f14, x8
li x8, 0x2f0e5f01c4fa0c90
fmv.d.x f15, x8
li x8, 0xd69d5106111a9dba
fmv.d.x f16, x8
li x8, 0xcdc56a1453b4e28a
fmv.d.x f17, x8
li x8, 0xaa88ac7d6f395488
fmv.d.x f18, x8
li x8, 0x3daee4749e162e6
fmv.d.x f19, x8
li x8, 0xfba005e6a1eee3f1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8831ec241b395df4
sd x10, 0(x9)
li x10, 0x7f4f27d4d85c6e99
sd x10, 8(x9)
li x10, 0x8cafdaa275dda87e
sd x10, 16(x9)
li x10, 0x277c5b3ada32ed29
sd x10, 24(x9)
li x10, 0x908a646e5d64903b
sd x10, 32(x9)
li x10, 0x6f5f3cad02046c7e
sd x10, 40(x9)
li x10, 0x18f2bcf535a4cd60
sd x10, 48(x9)
li x10, 0x67dcc9263bdc5b8c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x13
fcvt.d.wu f20, x18
csrrs x18, fflags, x0
fmin.s f13, f14, f15
csrrs x19, fflags, x0
sll x20, x14, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x19, x20, 57
fle.s x17, f19, f18
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x19, -857
sh1add.uw x13, x19, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 3(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x18
fcvt.s.l f15, x14, dyn
csrrs x14, fflags, x0
min x14, x19, x20
sh1add.uw x16, x14, x13
li x11, 2415919037
fld f14, 1(x11)
csrrs x18, fflags, x0
li x11, 2415919049
c.sd x14, 8(x11)
fence.tso
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 5
sltiu x19, x20, -398
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x10, 2415919066
amomin.d.aqrl x15, x15, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x13, 48
sext.b x15, x20
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 14(x12)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 6(x9)
csrrs x15, fflags, x0
fli.d f16, 0x1.0p-3
csrrs x20, fflags, x0
c.li x19, -17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x18, x20
minu x17, x19, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fround.d f17, f15, rmm
csrrs x13, fflags, x0
fcvt.lu.d x14, f15, dyn
csrrs x16, fflags, x0
fle.s x15, f18, f16
csrrs x18, fflags, x0
cpopw x14, x16
bclr x15, x15, x14
flt.s x18, f15, f17
csrrs x20, fflags, x0
fmin.s f20, f13, f17
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x17, (x10)
srai x19, x19, 14
c.add x17, x13
fence.i
fround.s f18, f20, rdn
csrrs x14, fflags, x0
li x10, 2415919070
sw x16, 0(x10)
fcvt.wu.d x16, f17, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x10, 2415919065
amomin.w.rl x19, x18, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x14, x19
li x11, 2415919041
lwu x13, 4(x11)
fmsub.s f17, f14, f20, f17, rup
csrrs x14, fflags, x0
c.li x13, -25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x20, x17, x16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 7(x12)
csrrs x15, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x14, x20
li x10, 2415919033
amoxor.d x13, x13, (x10)
li x2, 2415919060
c.lwsp x18, 8(sp)
fence.i
fcvt.d.lu f14, x15, dyn
csrrs x17, fflags, x0
fence.tso
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 3
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x13, x16, x18
c.xor x14, x15
c.ebreak
fmsub.d f14, f17, f16, f19, rdn
csrrs x16, fflags, x0
sext.b x17, x13
c.and x15, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
bset x20, x19, x18
li x2, 2415919048
c.swsp x16, 0(sp)
fdiv.s f20, f19, f13, dyn
csrrs x18, fflags, x0
fli.d f19, 0.875
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x18, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x20, (x8)
cpop x14, x17
fmv.x.w x15, f14
csrrs x15, fflags, x0
divw x17, x18, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x19, x13
flt.s x14, f13, f19
csrrs x13, fflags, x0
sh1add x19, x18, x17
li x12, 2415919042
amominu.d.aqrl x15, x20, (x12)
or x17, x15, x19
cpop x13, x18
fltq.d x18, f19, f16
csrrs x20, fflags, x0
fcvt.lu.s x13, f13, rdn
csrrs x16, fflags, x0
fclass.d x17, f16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x16, x18, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x17, x15, -77
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 10(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x16, (x9)
fcvt.d.wu f14, x15
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7652308391369688592 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4463243274875716411 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x19, (x9)
li x9, 2415919053
lb x19, 3(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x11, 2415919035
lb x19, 5(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x18, x17, -572
c.andi x13, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, -741
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x10)
fdiv.s f14, f17, f13, rne
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 23
li x15, -1235775175053701212
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, dpc, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x15, 1198
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rmm
csrrs x18, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x19, fflags, x0
li x2, 2415919040
c.ldsp x20, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x17, x15, 32
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x14, x19
fcvt.s.wu f14, x18, dyn
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rne
csrrs x20, fflags, x0
c.add x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sub x18, x17, x17
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x16
li x8, 2415919039
amomaxu.d x19, x16, (x8)
fle.s x15, f19, f15
csrrs x15, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 13(x11)
csrrs x20, fflags, x0
sraiw x16, x18, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x13, x19
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 45
li x11, 2415919060
amoor.d.aq x19, x13, (x11)
fence.i
fli.d f14, 1.75
csrrs x20, fflags, x0
rem x13, x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x15, x18
remuw x14, x16, x19
clzw x14, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
minu x13, x13, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 19
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
min x18, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x18, (x12)
orc.b x18, x16
fdiv.s f14, f19, f19, dyn
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
fmaxm.s f17, f19, f14
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x10)
c.addi x20, 24
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
min x20, x20, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x17, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x17, fflags, x0
fmax.d f14, f14, f13
csrrs x15, fflags, x0
c.add x15, x20
fmv.x.d x16, f17
csrrs x14, fflags, x0
fdiv.s f15, f15, f20, rmm
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x17, (x9)
sra x16, x16, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f13, f14, f17
csrrs x18, fflags, x0
fcvt.d.lu f15, x17, dyn
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x13, x14, (x10)
fmul.d f14, f17, f13, rtz
csrrs x14, fflags, x0
fleq.d x14, f16, f13
csrrs x16, fflags, x0
fmv.d.x f20, x13
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
li x19, -5763825613532787193
csrrc x16, mscratch, x19
bclri x13, x13, 60
li x8, 2415919057
fsd f15, 6(x8)
csrrs x13, fflags, x0
fcvt.d.wu f18, x17
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x18, x18, x19
fcvtmod.w.d x20, f15, rtz
csrrs x16, fflags, x0
slti x20, x17, -262
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x14, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x16
fcvt.w.d x18, f20, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
c.and x15, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x14
cpopw x14, x14
fcvt.d.w f20, x18
csrrs x15, fflags, x0
fsgnj.d f17, f15, f14
csrrs x18, fflags, x0
li x8, 2415919071
amoand.w x15, x16, (x8)
srai x20, x13, 22
fleq.s x15, f17, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
fcvt.wu.s x17, f14, rtz
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x14, fflags, x0
add x18, x19, x13
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1563
fcvt.d.s f14, f15
csrrs x18, fflags, x0
fli.s f15, min
csrrs x18, fflags, x0
fmaxm.d f17, f13, f13
csrrs x13, fflags, x0
sh1add.uw x15, x18, x13
li x9, 2415919043
li x15, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x9)
fcvt.s.lu f18, x15, rup
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 4(x10)
sext.h x19, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x14, x15, x14
sh1add x18, x19, x15
srli x14, x20, 63
fnmadd.d f15, f17, f14, f18, rtz
csrrs x13, fflags, x0
fcvt.l.s x20, f20, dyn
csrrs x13, fflags, x0
li x8, 2415919067
amoor.d.aq x16, x15, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x14, fflags, x0
sub x19, x20, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x17, (x11)
li x10, 2415919054
amoxor.w.rl x14, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032
lh x18, 8(x8)
srliw x16, x18, 28
add x14, x15, x17
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 21
sh2add.uw x17, x19, x20
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f16, 0.75
csrrs x20, fflags, x0
fcvt.l.s x18, f13, rtz
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 41
cpopw x19, x13
bext x19, x16, x15
mulhu x13, x19, x17
fmadd.d f19, f19, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x20, x14, 3
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x10)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x13
c.nop
li x15, 81
csrrc x18, fcsr, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 16(x11)
csrrs x20, fflags, x0
li x18, 6
csrrs x15, fflags, x18
fround.s f13, f13, rup
csrrs x19, fflags, x0
li x9, 2415919071
amomax.w.aqrl x13, x16, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rtz
csrrs x17, fflags, x0
fadd.d f13, f19, f15, dyn
csrrs x14, fflags, x0
and x17, x17, x20
li x11, 2415919034
c.lw x13, 4(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x13
sh1add x14, x15, x15
li x12, 2415919056
c.sw x15, 8(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x17, x20
add x14, x20, x13
slti x14, x18, 555
bset x14, x19, x16
fence.i
fleq.d x18, f17, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
cpopw x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 14
sraiw x20, x20, 0
max x19, x15, x17
mulh x16, x17, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x20, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
fminm.s f18, f16, f13
csrrs x14, fflags, x0
sh2add x16, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence iw, ow
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x18
fadd.s f19, f19, f20, rne
csrrs x17, fflags, x0
fsqrt.s f15, f15, rup
csrrs x20, fflags, x0
fltq.d x20, f14, f18
csrrs x18, fflags, x0
fsgnjx.s f13, f18, f15
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x14, x14
fence.tso
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x11)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 12(x12)
csrrs x14, fflags, x0
fsgnj.d f15, f15, f13
csrrs x16, fflags, x0
remu x15, x19, x16
slliw x16, x17, 9
li x16, -1 # SDModel boundary_value: integer boundary operand
or x14, x16, x13
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 3(x10)
csrrs x17, fflags, x0
fence.i
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x8)
csrrs x16, fflags, x0
c.lui x17, 0xa
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x14, f16, f15
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 12(x11)
div x14, x16, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 8
li x12, 2415919070
fsw f20, 5(x12)
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x19, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 18
fcvt.d.wu f14, x13
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x11)
li x10, 2415919057
li x19, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x13, (x10)
fmax.d f18, f14, f13
csrrs x14, fflags, x0
fsgnj.s f20, f15, f19
csrrs x16, fflags, x0
li x2, 2415919040
c.sdsp x18, 0(sp)
fence.i
fmul.d f13, f19, f17, dyn
csrrs x13, fflags, x0
c.xor x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x19, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
and x20, x18, x15
c.xor x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x18
li x9, 2415919058
amomaxu.d x15, x13, (x9)
c.ebreak
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli.uw x13, x19, 61
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x13
addi x16, x15, 1842
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x14, (x12)
fcvt.w.d x19, f18, rne
csrrs x19, fflags, x0
froundnx.d f15, f19, dyn
csrrs x20, fflags, x0
c.and x15, x13
li x9, 2415919057
ld x13, 6(x9)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 11(x9)
bset x20, x18, x16
fsgnjx.s f16, f15, f20
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 11(x10)
li x8, 2415919058
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x18, (x8)
max x14, x13, x16
andi x18, x13, -1654
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x17
fnmadd.s f18, f14, f15, f13, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
ori x15, x20, -1071
c.addi16sp sp, 16
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x17
fli.d f20, 0.5
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x15, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x14, x17, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7674301291224026056 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -141447667537669318 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.d x16, f14, rdn
csrrs x17, fflags, x0
mulw x20, x14, x14
li x9, 2415919056
amominu.w.aq x15, x17, (x9)
fleq.d x17, f20, f14
csrrs x15, fflags, x0
divuw x14, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
bexti x15, x13, 8
c.and x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x14
mulh x18, x14, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x10, 2415919056
amomax.d.rl x14, x13, (x10)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919034
lwu x14, 16(x10)
c.ebreak
binvi x15, x19, 0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x17, x19, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 10
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x20, x18
sh2add x19, x19, x19
srlw x13, x19, x16
fround.s f19, f18, rup
csrrs x17, fflags, x0
maxu x14, x17, x20
bset x18, x18, x18
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fadd.d f18, f13, f20, rtz
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 48
bexti x16, x13, 33
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x20, (x12)
csrrci x17, cycle, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fle.s x20, f16, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f14, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f16, f18, f18, rmm
csrrs x18, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 13(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f18, f17, f20
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 5(x9)
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x19
fsqrt.d f20, f18, rne
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
slt x15, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 5
c.li x16, 8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x14, x17
fcvt.s.l f15, x17, rmm
csrrs x20, fflags, x0
srliw x19, x14, 14
fcvt.d.w f17, x20
csrrs x19, fflags, x0
sll x15, x17, x18
srlw x16, x17, x14
fnmadd.s f19, f18, f18, f19, rne
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x13, 1481
fnmsub.s f19, f17, f16, f19, rtz
csrrs x13, fflags, x0
li x8, 2415919058
fsd f17, 11(x8)
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, dyn
csrrs x18, fflags, x0
li x9, 2415919034
amominu.w.aq x14, x13, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x15, x15, x20
srlw x20, x13, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x20, x17, x18
li x10, 2415919066
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x19, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x20, (x12)
li x8, 2415919036
fld f19, 16(x8)
csrrs x20, fflags, x0
li x10, 2415919045
amominu.d.aq x19, x15, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 10
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.addiw x17, 29
fence.tso
fcvt.s.d f16, f14, dyn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 2
c.xor x14, x14
froundnx.d f14, f14, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 12
and x18, x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 239602865 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 806087916 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.s x16, f20, rdn
csrrs x16, fflags, x0
c.addi x16, -5
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f17, f19, rdn
csrrs x17, fflags, x0
li x9, 2415919042
amoxor.d.aqrl x14, x16, (x9)
fmul.d f20, f15, f18, rmm
csrrs x14, fflags, x0
fmul.s f18, f17, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919041
fsw f16, 9(x9)
csrrs x13, fflags, x0
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x16, x17
remu x14, x20, x18
ori x13, x13, -344
fmv.x.w x13, f19
csrrs x20, fflags, x0
li x10, 2415919039
amoswap.w x17, x19, (x10)
li x2, 2415919063
c.lwsp x13, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f16, f15, f14, f16, dyn
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3763489213 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1711623523 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x16, f14, f13
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 63
mulh x17, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x10)
fli.s f14, 0x1.0p-16
csrrs x20, fflags, x0
li x12, 2415919041
sw x16, 16(x12)
sub x19, x20, x18
c.li x16, -12
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x14
c.sub x15, x15
slli x13, x14, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f14, f20, f20
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x14, 24
li x11, 2415919068
lb x17, 0(x11)
fle.s x18, f17, f19
csrrs x15, fflags, x0
maxu x15, x19, x15
lui x18, 0
c.addi16sp sp, 16
li x9, 2415919064
lwu x18, 11(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x19
li x12, 2415919061
amoand.w.aq x20, x13, (x12)
c.andi x14, -26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x14, x15
c.nop
addi x17, x13, 734
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x19, x16
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x20
fence.i
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x18, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x12, 2415919038
flw f18, 11(x12)
csrrs x14, fflags, x0
divw x13, x13, x19
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 10(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rtz
csrrs x16, fflags, x0
add.uw x16, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x19, x13, x15
fcvt.w.d x18, f16, rdn
csrrs x16, fflags, x0
lui x20, 798720
orc.b x19, x20
c.and x15, x14
csrrwi x19, dcsr, 22
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 13(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x15, (x12)
sh3add x16, x14, x17
sltiu x17, x17, -778
li x9, 2415919050
lbu x18, 16(x9)
fcvt.d.s f15, f17
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 8(x8)
li x11, 2415919033
amoswap.d.rl x15, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x13, x20, -1211
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x14, x14, x19
fsgnjn.s f17, f14, f13
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x20, (x12)
fsqrt.d f14, f17, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f17, f18
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
fsgnj.d f19, f14, f17
csrrs x16, fflags, x0
li x11, 2415919051
amoxor.w.aq x13, x18, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x14, (x8)
fmin.s f20, f16, f14
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x14, (x12)
li x10, 2415919039
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x17, (x10)
remw x20, x19, x19
fcvt.wu.s x17, f20, rdn
csrrs x15, fflags, x0
fcvt.w.s x15, f19, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x15, f15
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x8, 2415919045
amominu.d x15, x17, (x8)
feq.s x16, f19, f16
csrrs x20, fflags, x0
li x8, 2415919033
ld x19, 3(x8)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
li x10, 2415919061
amoadd.d x19, x19, (x10)
c.subw x15, x15
csrrwi x18, dscratch1, 0
fdiv.s f14, f13, f13, rmm
csrrs x17, fflags, x0
fmsub.s f14, f19, f13, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919058
amoswap.w.aq x20, x17, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x15, fflags, x0
fence.i
fmax.d f20, f20, f17
csrrs x20, fflags, x0
fleq.s x13, f16, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7527324111984219165 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 9(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x20
fmv.x.d x13, f15
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x14
flt.d x18, f14, f17
csrrs x19, fflags, x0
flt.s x18, f20, f20
csrrs x14, fflags, x0
mulw x14, x20, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f17, x19, rdn
csrrs x16, fflags, x0
c.ebreak
minu x14, x19, x18
fmaxm.s f18, f17, f14
csrrs x15, fflags, x0
fsub.d f15, f18, f18, rne
csrrs x18, fflags, x0
fcvt.s.l f18, x18, rup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f14, f19
csrrs x15, fflags, x0
fli.s f19, 0x1.0p-8
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x15, x19, (x10)
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x18
li x11, 2415919064
ld x17, 5(x11)
li x2, 2415919032
c.ldsp x20, 16(sp)
fcvt.d.lu f18, x16, dyn
csrrs x16, fflags, x0
fmv.x.w x15, f15
csrrs x18, fflags, x0
li x12, 2415919060
amoor.w.rl x19, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
fence.tso
subw x18, x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
max x20, x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
fence.i
fminm.s f17, f18, f20
csrrs x17, fflags, x0
li x9, 2415919042
flw f17, 9(x9)
csrrs x15, fflags, x0
c.add x14, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x19
fcvt.d.l f17, x15, dyn
csrrs x19, fflags, x0
csrrci x17, mtval, 26
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x16, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x18
fsgnjn.d f14, f16, f14
csrrs x20, fflags, x0
fsgnjn.s f13, f17, f19
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 10
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x13, 60
fcvt.l.s x13, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919034
c.ld x14, 8(x11)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 7(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
fence.i
fsqrt.d f16, f18, rdn
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 55
c.addw x15, x13
c.srai x14, 15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 11
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 12(x12)
divw x17, x17, x18
sraw x19, x18, x20
li x8, 2415919044
sw x18, 8(x8)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 10(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x16
li x10, 2415919053
amoxor.d x17, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x20, x20, 774
fsgnj.d f13, f15, f20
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