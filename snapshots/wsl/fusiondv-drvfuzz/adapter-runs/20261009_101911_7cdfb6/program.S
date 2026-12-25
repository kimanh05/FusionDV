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
li x13, 0x2e005a5ac89ede6f
li x14, 0x5399c021bc4ced13
li x15, 0x575da98b071458cb
li x16, 0x8b8dca71865ab39e
li x17, 0x57caf46ac7be090b
li x18, 0x68b5f89375d9837e
li x19, 0x18d84733349cc44c
li x20, 0x5f0876d6353a5bce
li x8, 0xf4c94575cf0e0a9d
fmv.d.x f13, x8
li x8, 0xb5fb2663f4641850
fmv.d.x f14, x8
li x8, 0x80810c06a03532fa
fmv.d.x f15, x8
li x8, 0x6b8c486f4dc83667
fmv.d.x f16, x8
li x8, 0xedcd805e8e7c285f
fmv.d.x f17, x8
li x8, 0x39481693a0dead54
fmv.d.x f18, x8
li x8, 0x379b0dc65f0792ec
fmv.d.x f19, x8
li x8, 0x271fce24329a810f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc12d77c301d15799
sd x10, 0(x9)
li x10, 0xbfec020d081c75c1
sd x10, 8(x9)
li x10, 0xe771370cfd1d225f
sd x10, 16(x9)
li x10, 0x6bd8343a790fd533
sd x10, 24(x9)
li x10, 0x9e2a301f107b21fd
sd x10, 32(x9)
li x10, 0x1230725b3cd6a820
sd x10, 40(x9)
li x10, 0xa323354ffbcfd509
sd x10, 48(x9)
li x10, 0x210ad844a4d1bf1a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x17
li x8, 2415919039
sh x19, 9(x8)
sllw x18, x18, x17
div x20, x20, x18
li x9, 2415919069
amoor.d.aqrl x14, x18, (x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x19
slt x13, x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 42
li x10, 2415919067
fld f20, 8(x10)
csrrs x15, fflags, x0
fli.s f19, 0.75
csrrs x16, fflags, x0
slti x13, x15, 96
li x11, 2415919066
sh x15, 1(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919044
lh x20, 12(x8)
fence.i
fcvt.d.lu f17, x14, rtz
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x9)
slli x18, x15, 58
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 1636
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x15
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 13(x9)
binvi x16, x16, 52
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x14
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x12)
fmsub.d f15, f13, f18, f19, dyn
csrrs x14, fflags, x0
subw x19, x14, x14
fmin.d f17, f17, f16
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x19
fmul.s f17, f18, f16, rtz
csrrs x18, fflags, x0
li x9, 2415919045
amoand.d.rl x16, x13, (x9)
slli x14, x14, 32
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x17, x15
bclr x14, x15, x16
sub x15, x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f20, f17, f18, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919036
amoor.w x15, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x14, (x8)
c.li x19, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x13
c.addw x14, x13
li x12, 2415919033
amoswap.w.aq x13, x14, (x12)
addi x18, x20, -963
srlw x15, x15, x19
feq.d x18, f13, f17
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
csrrsi x13, mtval, 28
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x15
li x10, 2415919066
amomaxu.w.aq x18, x20, (x10)
li x8, 2415919047
lbu x18, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919037
fsw f15, 14(x9)
csrrs x20, fflags, x0
li x10, 2415919057
fsw f17, 5(x10)
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
orc.b x15, x19
li x12, 2415919038
c.lw x13, 12(x12)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x19
divuw x20, x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x20
fminm.d f15, f18, f13
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4683610321006495710 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7478887573758646059 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x18, -1361
c.nop
c.addi x14, 20
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 15(x11)
csrrs x20, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 2(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
min x16, x18, x16
fcvt.s.wu f15, x17, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x14, x19, 11
fsgnj.s f13, f18, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4248078066522064002 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.d x16, f16, f15
csrrs x19, fflags, x0
li x9, 2415919054
lh x13, 7(x9)
flt.d x17, f16, f13
csrrs x16, fflags, x0
sllw x15, x16, x20
xor x18, x20, x14
fli.s f17, 0.375
csrrs x14, fflags, x0
fnmsub.s f20, f17, f17, f17, dyn
csrrs x14, fflags, x0
c.andi x14, 21
c.sub x13, x15
li x10, 2415919060
amoswap.w.rl x15, x20, (x10)
fence.i
xor x13, x15, x14
fmaxm.d f19, f17, f20
csrrs x19, fflags, x0
fround.d f16, f13, rne
csrrs x15, fflags, x0
bexti x18, x20, 29
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x15
c.srai x15, 27
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x20
fence.i
fmsub.s f16, f16, f16, f20, dyn
csrrs x19, fflags, x0
sext.b x18, x13
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 11(x9)
csrrs x14, fflags, x0
fdiv.s f16, f13, f19, rne
csrrs x14, fflags, x0
minu x18, x17, x13
clzw x13, x17
ctzw x13, x13
fcvt.lu.d x13, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x13, x18
fminm.d f18, f16, f15
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 12(x9)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
slti x17, x15, 362
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f17, f15, rup
csrrs x14, fflags, x0
fltq.s x14, f14, f13
csrrs x18, fflags, x0
fround.d f15, f17, dyn
csrrs x15, fflags, x0
divu x17, x20, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x14, x18
li x9, 2415919046
c.sd x15, 16(x9)
addw x20, x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x13, x13
c.addw x15, x13
fmax.d f17, f17, f16
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rup
csrrs x13, fflags, x0
li x10, 2415919071
amoxor.d.aq x19, x18, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.ebreak
li x8, 2415919058
amomin.w.aq x13, x17, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919048
amomax.d x14, x14, (x8)
li x11, 2415919072
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x14, x17, x13
andi x19, x16, -1493
add.uw x16, x20, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
sh2add.uw x13, x15, x16
li x12, 2415919043
c.sw x14, 12(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x16, x17
fcvt.l.d x16, f14, rne
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
fmaxm.d f17, f18, f20
csrrs x15, fflags, x0
fadd.s f13, f19, f15, rdn
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x17, x17
divuw x20, x15, x18
li x2, 2415919038
c.lwsp x14, 16(sp)
fmaxm.s f16, f15, f14
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rne
csrrs x15, fflags, x0
li x8, 2415919060
fsw f15, 5(x8)
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x14, x15
li x11, 2415919050
c.sw x14, 16(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 8
fcvt.l.s x18, f16, rtz
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 3
li x8, 2415919059
sd x20, 8(x8)
fdiv.d f20, f16, f20, rmm
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x13, (x8)
feq.s x14, f14, f18
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x20, x19
ctzw x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x13
fleq.s x14, f16, f16
csrrs x19, fflags, x0
li x11, 2415919071
amomaxu.d x14, x17, (x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x14, frm, 1
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 6(x8)
li x8, 2415919032
amomaxu.w x13, x19, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x16, x14, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rmm
csrrs x18, fflags, x0
fminm.s f14, f14, f17
csrrs x20, fflags, x0
flt.d x14, f14, f17
csrrs x20, fflags, x0
li x8, 2415919072
amoand.w.aqrl x14, x16, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, -25
fmv.x.d x13, f14
csrrs x18, fflags, x0
c.ebreak
froundnx.s f17, f16, dyn
csrrs x20, fflags, x0
fdiv.s f17, f13, f16, dyn
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x17
li x12, 2415919032
fsw f19, 13(x12)
csrrs x18, fflags, x0
mulhsu x17, x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
li x11, 2415919039
c.lw x13, 0(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x15, (x11)
li x11, 2415919049
sh x19, 6(x11)
fence.i
li x12, 2415919039
amoxor.d.rl x17, x15, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x19, fflags, x0
fltq.d x15, f17, f16
csrrs x13, fflags, x0
fcvt.d.s f19, f17
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 3(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x17, (x12)
sh2add.uw x15, x14, x14
c.li x20, -4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x14, x18, 13
or x18, x14, x15
li x11, 2415919045
sw x15, 4(x11)
cpopw x13, x18
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
fence irw, r
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x17
sh2add x13, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x15
fence.tso
sll x19, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fsub.d f17, f16, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x10)
remw x14, x14, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x14, (x12)
feq.d x15, f14, f17
csrrs x14, fflags, x0
li x8, 2415919041
li x19, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x20, (x8)
bexti x13, x19, 30
fmin.s f18, f20, f13
csrrs x20, fflags, x0
fleq.d x19, f16, f18
csrrs x18, fflags, x0
li x9, 2415919042
lw x13, 3(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x15, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 4363523777666647592
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x15
slli x20, x17, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x13, x14
srliw x15, x19, 0
fadd.d f20, f16, f16, dyn
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2141032128 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f20, f15, f14
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x20, x13, x18
fcvt.d.l f13, x14, dyn
csrrs x17, fflags, x0
fli.d f18, 0.75
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
xor x20, x20, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x17, -29
sltiu x18, x16, -190
li x10, 2415919045
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x13, (x10)
binvi x17, x17, 57
lui x17, 49152
sext.b x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fle.d x15, f16, f19
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x18
fround.s f13, f13, rup
csrrs x20, fflags, x0
fsqrt.d f13, f18, rne
csrrs x17, fflags, x0
fleq.s x17, f13, f18
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x20
fsgnjx.d f15, f15, f14
csrrs x19, fflags, x0
xori x17, x18, -1822
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, dyn
csrrs x14, fflags, x0
li x9, 2415919061
c.sd x13, 8(x9)
fnmsub.s f15, f20, f18, f18, dyn
csrrs x13, fflags, x0
li x9, 2415919040
sd x18, 13(x9)
fleq.s x16, f20, f14
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x20, x16
flt.s x13, f14, f14
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x18, fflags, x0
fcvt.w.s x16, f13, rtz
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x17
fcvt.d.s f13, f13
csrrs x15, fflags, x0
sltiu x17, x15, -1159
fsgnj.d f20, f14, f20
csrrs x15, fflags, x0
fsgnjn.s f17, f16, f14
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919062
li x19, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x16, (x9)
addiw x15, x14, -1296
fsub.s f16, f18, f17, rup
csrrs x14, fflags, x0
sltiu x18, x17, 1517
c.addi x13, 25
flt.d x16, f13, f14
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rup
csrrs x17, fflags, x0
sh1add.uw x20, x19, x15
li x2, 2415919039
c.swsp x19, 4(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
c.srai x14, 26
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x19
fcvt.l.s x18, f13, dyn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fcvt.d.s f13, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f15, f14, rne
csrrs x14, fflags, x0
remu x17, x16, x20
li x9, 2415919036
amoswap.w.rl x16, x13, (x9)
fence.i
max x15, x14, x15
slli.uw x20, x14, 19
fmin.d f18, f13, f17
csrrs x17, fflags, x0
fsub.d f19, f13, f19, rne
csrrs x19, fflags, x0
rem x14, x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x15, (x12)
xor x19, x14, x19
feq.s x13, f16, f19
csrrs x16, fflags, x0
li x10, 2415919054
flw f16, 2(x10)
csrrs x20, fflags, x0
fmin.d f18, f19, f19
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x15, x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x13, (x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
c.li x16, -19
divw x16, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x19, (x11)
fcvt.l.d x13, f18, rup
csrrs x16, fflags, x0
slli x19, x18, 21
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
sraw x15, x13, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x13, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x20, x16, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fli.d f17, 0.25
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 5
slli.uw x17, x19, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x19, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x19
bext x19, x18, x14
fli.d f18, 8.0
csrrs x19, fflags, x0
fsub.d f13, f13, f15, rtz
csrrs x16, fflags, x0
subw x15, x16, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 6
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, dyn
csrrs x13, fflags, x0
fmsub.s f15, f18, f17, f20, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x13, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x18, (x12)
li x8, 2415919070
c.ld x14, 0(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x15, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 50
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 5(x10)
li x12, 2415919038
fld f13, 1(x12)
csrrs x20, fflags, x0
cpop x13, x19
fli.s f19, 0x1.0p-16
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
fence ow, o
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
fcvt.l.d x16, f14, dyn
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 12(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x13, x17
c.lui x20, 0x3
fmul.s f16, f16, f16, dyn
csrrs x18, fflags, x0
divw x17, x19, x16
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 9(x12)
csrrs x16, fflags, x0
fence.i
bclr x18, x16, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f19, 0.625
csrrs x15, fflags, x0
fltq.s x18, f20, f17
csrrs x17, fflags, x0
li x9, 2415919054
lwu x16, 12(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x19, x16
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x14
li x10, 2415919044
lhu x18, 5(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x16, x20
fence.tso
sub x16, x19, x13
fnmsub.d f19, f18, f13, f14, dyn
csrrs x14, fflags, x0
fcvt.w.s x13, f19, rne
csrrs x16, fflags, x0
bexti x20, x17, 0
li x10, 2415919057
amomin.d.aqrl x19, x19, (x10)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
c.addw x14, x15
c.andi x14, -14
li x10, 2415919041
amomin.w x20, x15, (x10)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 34
c.mv x20, x16
fence.i
li x8, 2415919040
amomin.w x19, x17, (x8)
c.subw x13, x14
mulh x16, x19, x20
fmul.d f17, f20, f15, dyn
csrrs x19, fflags, x0
binvi x16, x16, 15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rmm
csrrs x19, fflags, x0
slli x17, x19, 19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x14
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x14
c.li x16, 16
fltq.s x20, f19, f17
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x16, fflags, x0
andi x14, x17, 1774
fltq.s x20, f19, f19
csrrs x20, fflags, x0
fmul.d f20, f14, f14, dyn
csrrs x14, fflags, x0
clz x14, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x14, fflags, x0
fleq.s x19, f19, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
fsqrt.d f15, f20, rne
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x17, (x11)
fmaxm.s f20, f18, f15
csrrs x20, fflags, x0
fmadd.s f15, f17, f20, f17, rne
csrrs x13, fflags, x0
fence.tso
slli.uw x14, x17, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x17, f16, f14
csrrs x13, fflags, x0
li x9, 2415919038
amomin.d.aqrl x19, x13, (x9)
addiw x20, x16, 1324
fmin.d f13, f15, f20
csrrs x20, fflags, x0
fsgnjx.s f18, f15, f14
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x19, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x16
fleq.d x18, f17, f18
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x13, x20, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rdn
csrrs x17, fflags, x0
feq.s x15, f16, f17
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, rtz
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, -30
csrrsi x17, dpc, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x15, f17, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x20
slti x19, x17, -1960
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x11)
c.addiw x19, 17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
clzw x19, x14
fence.tso
li x9, 2415919038
c.lw x13, 12(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x13, x13
sext.h x20, x13
sra x18, x18, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x18, x15, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x17, (x12)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 2415919042
amomax.w.aq x20, x13, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rne
csrrs x18, fflags, x0
fmsub.s f20, f16, f16, f14, rne
csrrs x17, fflags, x0
c.srai x13, 47
mulw x18, x13, x16
li x15, 1460498787113397095
csrrc x13, dscratch1, x15
fmaxm.d f15, f17, f19
csrrs x19, fflags, x0
li x9, 2415919067
c.ld x13, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5513440295970170772 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8715073131043151473 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919048
sd x17, 8(x11)
slt x15, x19, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x17, 1538
bext x16, x19, x13
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x14, 286720
fcvt.wu.s x20, f20, rne
csrrs x14, fflags, x0
fence.i
sh2add.uw x17, x14, x18
li x12, 2415919035
amomaxu.w x19, x16, (x12)
fsgnj.s f13, f19, f20
csrrs x16, fflags, x0
li x12, 2415919068
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x17, (x12)
flt.d x16, f17, f17
csrrs x13, fflags, x0
c.addi16sp sp, 16
fcvt.lu.d x19, f14, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3079418761 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3085864762 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x14, x17, -761
feq.s x16, f16, f15
csrrs x18, fflags, x0
c.slli x19, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x18, x20, x17
rem x20, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add.uw x16, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x15, x17, x17
sraiw x16, x19, 23
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x12)
sraw x16, x14, x18
c.ebreak
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x13
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -2
fround.s f15, f20, rdn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rne
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x14, 5
sh3add.uw x14, x14, x13
csrrci x14, dscratch1, 5
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 7(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3778215680 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286567763 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x20, x13
fdiv.s f14, f15, f15, dyn
csrrs x14, fflags, x0
fmadd.d f15, f13, f20, f13, dyn
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x14
fmv.d.x f18, x13
csrrs x16, fflags, x0
fltq.s x16, f15, f16
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x13, 326
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
fcvt.lu.s x19, f16, dyn
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 53
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x19, x13, 52
clz x13, x15
li x8, 2415919062
amoor.d.rl x15, x14, (x8)
c.sub x14, x13
sext.h x19, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rne
csrrs x18, fflags, x0
remu x18, x14, x16
xor x20, x13, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x15, x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x13
c.or x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x20, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
slt x15, x15, x14
fmul.d f20, f13, f20, rup
csrrs x13, fflags, x0
bext x14, x18, x20
minu x18, x18, x17
li x8, 2415919040
ld x18, 1(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f16, f16, f20, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fround.s f14, f14, rtz
csrrs x16, fflags, x0
ori x20, x18, -796
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
c.li x20, -15
li x11, 2415919067
fsd f19, 12(x11)
csrrs x17, fflags, x0
fmv.w.x f16, x15
csrrs x19, fflags, x0
fcvt.s.wu f16, x17, rmm
csrrs x19, fflags, x0
li x2, 2415919059
c.swsp x14, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x20
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x8)
fcvt.w.s x18, f15, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f18, f15, f19
csrrs x20, fflags, x0
xor x18, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 9(x10)
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x11, 2415919053
amoor.w.aq x16, x15, (x11)
fsgnj.s f15, f19, f20
csrrs x18, fflags, x0
sub x14, x14, x17
csrrwi x14, instret, 19
binvi x15, x15, 45
li x10, 2415919072
amomax.d.aqrl x18, x18, (x10)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x10)
csrrs x15, fflags, x0
li x9, 2415919038
c.sw x13, 16(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x18, (x10)
fcvt.w.d x18, f20, rne
csrrs x20, fflags, x0
fcvt.s.d f20, f18, rup
csrrs x15, fflags, x0
fcvt.lu.d x17, f13, rmm
csrrs x13, fflags, x0
fli.d f16, 128.0
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f18, f13, dyn
csrrs x13, fflags, x0
remw x20, x15, x19
fence.i
fleq.s x13, f15, f15
csrrs x19, fflags, x0
or x17, x19, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f19, f20
csrrs x18, fflags, x0
fnmadd.d f18, f15, f18, f20, dyn
csrrs x14, fflags, x0
sh2add.uw x13, x18, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x15, x13
sh2add x14, x14, x14
fence.i
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 6(x8)
fence.i
li x10, 2415919043
amoswap.w x19, x14, (x10)
fdiv.d f15, f17, f17, dyn
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x11, 2415919054
lb x18, 2(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x14, -15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f14, f16, f20
csrrs x20, fflags, x0
fnmadd.s f13, f20, f17, f14, rne
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x18, x14
fnmadd.s f18, f15, f20, f19, rne
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x15, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x14, fflags, x0
minu x14, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 8
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
fcvt.w.d x20, f20, rmm
csrrs x16, fflags, x0
fmadd.d f20, f16, f15, f13, dyn
csrrs x20, fflags, x0
li x10, 2415919049
amominu.w.rl x18, x16, (x10)
li x11, 2415919067
lb x17, 16(x11)
flt.s x14, f13, f19
csrrs x14, fflags, x0
fence.i
li x12, 2415919042
c.sd x14, 0(x12)
fle.d x20, f16, f18
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x19
remw x17, x20, x17
bclri x14, x16, 0
fcvt.d.lu f13, x17, rdn
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 8(x11)
li x8, 2415919043
amoswap.d.aq x19, x16, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x19
c.li x13, -19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f18, f16, f18, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x14, x16
bset x15, x19, x13
fcvt.l.s x15, f20, dyn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x16, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919048
amominu.d.rl x17, x18, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x17
flt.d x15, f17, f20
csrrs x15, fflags, x0
fence.i
li x12, 2415919069
amoor.w.aqrl x13, x16, (x12)
fli.s f17, 0.25
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
fmax.s f18, f20, f20
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x14, -660
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x17
cpopw x18, x16
li x11, 2415919036
amoswap.w.rl x13, x16, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
bexti x19, x18, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8913995760121092362 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f14 # Post data-sensitive cleanup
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