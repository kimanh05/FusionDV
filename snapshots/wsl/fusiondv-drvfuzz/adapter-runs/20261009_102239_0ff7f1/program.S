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
li x13, 0xc711473e52110cba
li x14, 0xa6202954f86581d7
li x15, 0x47c142bab2685ef1
li x16, 0xed4ad7a2299c3137
li x17, 0x300927b15e93ddda
li x18, 0xe0d1b4a88ae3b055
li x19, 0xc180fb82ba717091
li x20, 0x1163e80c4929dc73
li x8, 0x821874943b9ea5cd
fmv.d.x f13, x8
li x8, 0x6e33bd35ad866bbe
fmv.d.x f14, x8
li x8, 0x5fc4b06598fede5b
fmv.d.x f15, x8
li x8, 0xd3dd81e0ff97f88e
fmv.d.x f16, x8
li x8, 0xc2b6716a4f772e6
fmv.d.x f17, x8
li x8, 0xd33b1af5071f7c65
fmv.d.x f18, x8
li x8, 0xe3cc2bd71fc9e78c
fmv.d.x f19, x8
li x8, 0x64ba4f47bb02a406
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e9273f8f1ae40eb
sd x10, 0(x9)
li x10, 0xa120f1101d8e06d
sd x10, 8(x9)
li x10, 0x37fad99a9bc079b
sd x10, 16(x9)
li x10, 0xd11a9b26f5ecbd38
sd x10, 24(x9)
li x10, 0x3fea72b548d6560a
sd x10, 32(x9)
li x10, 0x6fea61df72e9fd34
sd x10, 40(x9)
li x10, 0x143b71db989525a0
sd x10, 48(x9)
li x10, 0x5c05facbb5374e23
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919047
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x8)
li x9, 2415919041
amoadd.w x16, x18, (x9)
remuw x13, x20, x19
li x9, 2415919036
lhu x17, 7(x9)
li x8, 2415919049
amoand.w.aq x19, x19, (x8)
fence.tso
fcvt.s.d f19, f17, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x17, 6
fcvt.l.d x16, f14, rdn
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x15, x16, x13
fsub.s f13, f18, f19, dyn
csrrs x13, fflags, x0
fsgnjn.d f18, f13, f17
csrrs x13, fflags, x0
fleq.s x16, f13, f18
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x20, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
mulh x14, x13, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x14
li x9, 2415919057
sb x20, 1(x9)
bclr x13, x14, x20
fadd.s f20, f20, f17, rup
csrrs x15, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 14(x11)
fsqrt.s f18, f13, rdn
csrrs x19, fflags, x0
fcvt.s.d f18, f19, rup
csrrs x17, fflags, x0
li x11, 2415919034
sb x16, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x20
c.li x13, 22
fcvt.w.d x18, f16, dyn
csrrs x20, fflags, x0
li x8, 2415919035
c.sw x15, 4(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x17
sh3add.uw x20, x13, x16
fcvt.wu.s x19, f15, dyn
csrrs x20, fflags, x0
li x11, 2415919044
amomin.d x13, x13, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, dyn
csrrs x15, fflags, x0
fminm.d f14, f19, f16
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
fsub.d f20, f14, f14, dyn
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
bclri x16, x13, 62
srlw x17, x14, x20
sh1add x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rne
csrrs x13, fflags, x0
li x8, 2415919036
amominu.w.aqrl x19, x20, (x8)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
ctzw x18, x15
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x13
fence.tso
fmin.d f20, f16, f20
csrrs x15, fflags, x0
li x9, 2415919038
fsd f14, 6(x9)
csrrs x18, fflags, x0
remuw x20, x13, x20
binvi x14, x15, 12
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x19
fleq.s x20, f14, f18
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 11(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4512801182805481384 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1903480204076882928 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x13, (x8)
fence.tso
li x12, 2415919034
amoxor.d.rl x13, x14, (x12)
sllw x18, x20, x16
li x2, 2415919048
c.ldsp x17, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
li x11, 2415919040
fld f19, 10(x11)
csrrs x15, fflags, x0
li x10, 2415919071
amoswap.d.rl x17, x15, (x10)
fcvt.d.l f17, x16, rup
csrrs x15, fflags, x0
divw x17, x15, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x13, (x12)
srl x16, x17, x17
sh3add.uw x15, x19, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x19
feq.s x20, f14, f14
csrrs x19, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x19, fflags, x0
fdiv.s f13, f13, f18, dyn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x11, 2415919043
c.sw x15, 0(x11)
srliw x17, x14, 2
fsgnj.d f13, f18, f18
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 3(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 10
orc.b x20, x16
sltu x15, x15, x14
sext.h x20, x14
li x8, 2415919043
amoxor.w.aq x14, x18, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f19, x16
csrrs x20, fflags, x0
c.addiw x19, 14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x18
fdiv.s f19, f20, f17, rne
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 1
fence.i
c.srli x15, 24
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x16, x15, -1226
li x11, 2415919056
fld f19, 10(x11)
csrrs x14, fflags, x0
li x9, 2415919057
amomin.w.rl x19, x20, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sllw x16, x18, x16
fround.d f15, f13, dyn
csrrs x18, fflags, x0
max x20, x19, x19
c.lui x15, 0x10
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x13, x14
fltq.d x15, f19, f16
csrrs x15, fflags, x0
li x10, 2415919039
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x19, (x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, 653
sh1add x13, x18, x19
fence.i
sll x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f20, f14, f16, f16, rmm
csrrs x18, fflags, x0
rem x13, x16, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x10)
fsgnj.d f19, f15, f15
csrrs x19, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x14, x18, x19
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 12(x12)
li x8, 2415919065
fsd f13, 11(x8)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x14, x20, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x14
mulh x14, x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x15, x15
li x10, 2415919071
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x19, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919045
amoor.d.aqrl x20, x16, (x10)
fmin.s f14, f19, f14
csrrs x15, fflags, x0
fcvt.w.s x13, f17, rtz
csrrs x16, fflags, x0
maxu x18, x18, x17
li x12, 2415919066
lwu x13, 5(x12)
fcvt.d.l f16, x14, dyn
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 7(x8)
csrrs x14, fflags, x0
li x8, 2415919045
amomin.w x20, x14, (x8)
sub x14, x14, x15
fmul.s f13, f16, f17, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x14, x20
fnmadd.d f17, f14, f18, f15, rne
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x18, x18, x15
slti x14, x19, -1261
c.srli x15, 46
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 4
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x15
fmul.d f13, f18, f18, dyn
csrrs x17, fflags, x0
fence.i
fmsub.d f20, f15, f20, f16, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bclri x17, x20, 14
li x10, 2415919064
amomin.w.aq x15, x20, (x10)
fcvt.d.s f20, f15
csrrs x16, fflags, x0
feq.s x15, f16, f16
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
orc.b x17, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x16, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f16, f15, f15
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x13
lui x17, 643072
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 36
sh3add.uw x15, x17, x14
ctz x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919057
amoand.w.rl x16, x14, (x8)
fleq.d x14, f20, f17
csrrs x14, fflags, x0
fmsub.s f15, f17, f19, f15, rne
csrrs x18, fflags, x0
sh3add.uw x14, x15, x14
subw x17, x14, x14
remu x14, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
li x11, 2415919047
c.sd x14, 8(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rne
csrrs x17, fflags, x0
c.addw x14, x14
sra x17, x17, x14
fmin.d f19, f17, f15
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x19, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x12)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x10)
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x8, 2415919057
amominu.d x14, x19, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add.uw x17, x20, x16
fmin.d f17, f20, f13
csrrs x15, fflags, x0
fnmsub.s f19, f20, f18, f20, rne
csrrs x20, fflags, x0
divuw x17, x14, x17
fleq.s x18, f15, f14
csrrs x19, fflags, x0
sllw x14, x13, x20
divw x14, x17, x13
fcvt.d.l f15, x15, dyn
csrrs x17, fflags, x0
li x9, 2415919039
amoswap.d x16, x15, (x9)
fsgnj.s f14, f16, f17
csrrs x14, fflags, x0
li x12, 2415919063
sb x13, 16(x12)
mulhu x19, x13, x18
fence.tso
mulh x19, x13, x17
subw x19, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x18, x14, x20
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f19, f14
csrrs x15, fflags, x0
li x8, 2415919032
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x15, (x8)
srai x16, x18, 24
fmadd.s f16, f16, f18, f18, dyn
csrrs x16, fflags, x0
li x9, 2415919042
lb x15, 5(x9)
li x12, 2415919058
amoswap.w x17, x13, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
sh3add.uw x17, x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 55
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919057
lb x17, 4(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919060
amomaxu.w.aq x17, x15, (x11)
fleq.d x20, f16, f14
csrrs x18, fflags, x0
srliw x15, x19, 23
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 8(x8)
sra x14, x16, x17
fcvtmod.w.d x16, f13, rtz
csrrs x19, fflags, x0
li x8, 2415919071
sw x19, 16(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 12
fcvt.d.l f17, x17, rup
csrrs x17, fflags, x0
li x12, 2415919048
c.sd x14, 0(x12)
c.slli x13, 62
li x8, 2415919044
lbu x17, 3(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x13, fflags, x0
c.xor x13, x13
li x12, 2415919067
fsw f20, 4(x12)
csrrs x14, fflags, x0
li x11, 2415919051
amoxor.d x16, x13, (x11)
slli x20, x14, 25
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x18, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f16, f17, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 13
li x11, 2415919053
c.sw x14, 8(x11)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 15(x11)
fadd.s f14, f15, f18, rdn
csrrs x16, fflags, x0
li x12, 2415919065
amomax.d x19, x18, (x12)
c.addi16sp sp, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
and x14, x16, x14
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
fsgnjx.d f17, f19, f16
csrrs x14, fflags, x0
remu x16, x19, x18
sllw x17, x13, x14
fle.d x19, f16, f15
csrrs x17, fflags, x0
c.ebreak
slli x14, x17, 42
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence w, w
fsqrt.d f15, f15, rdn
csrrs x20, fflags, x0
div x19, x14, x17
c.srli x15, 26
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x15
li x2, 2415919058
c.ldsp x13, 8(sp)
sh1add.uw x15, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fcvt.s.lu f18, x15, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 9
fmaxm.s f15, f13, f13
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rtz
csrrs x17, fflags, x0
fsub.d f20, f18, f19, rmm
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x17, x14
fcvt.s.wu f18, x14, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x14, x18, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x16, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x18, x13, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x19, (x10)
li x9, 2415919065
c.lw x15, 12(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x15, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x20, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
lui x19, 81920
li x8, 2415919061
sh x16, 0(x8)
fleq.d x19, f17, f16
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x18
c.nop
fmin.s f20, f14, f15
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x14, x15
c.mv x19, x15
fcvt.wu.d x15, f20, dyn
csrrs x16, fflags, x0
addiw x15, x18, 656
fclass.d x18, f18
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x13
remuw x16, x17, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x17
fcvt.d.s f18, f19
csrrs x13, fflags, x0
fence.i
li x8, 2415919053
lb x20, 9(x8)
li x10, 2415919070
li x14, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x15, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
bclri x13, x14, 13
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x17, x18, -620
li x11, 2415919032
c.sd x15, 8(x11)
lui x19, 110592
sext.b x15, x19
fclass.d x15, f17
csrrs x15, fflags, x0
fle.d x15, f13, f17
csrrs x13, fflags, x0
xor x14, x20, x16
fsqrt.s f13, f18, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x13, 417792
fcvt.lu.d x14, f13, dyn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919042
c.lwsp x18, 0(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x13, 0xfffff
c.addw x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
slli x16, x16, 4
sraiw x19, x16, 28
lui x17, 73728
ctz x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x19
fence.i
fence.i
bexti x16, x13, 5
mulhsu x16, x19, x13
fclass.d x18, f15
csrrs x17, fflags, x0
fmsub.d f17, f15, f13, f13, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
maxu x14, x18, x17
li x2, 2415919055
c.lwsp x17, 4(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x16, x13, -1275
fli.d f18, nan
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bclri x17, x18, 8
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x14, x17
fmsub.s f16, f20, f18, f14, rtz
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
max x19, x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x17, (x10)
sraw x14, x19, x17
li x8, 2415919060
ld x20, 15(x8)
fence.i
fli.s f18, nan
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x16, x13
xor x13, x17, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919066
flw f16, 16(x12)
csrrs x17, fflags, x0
fcvt.l.d x16, f16, rtz
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x15
fleq.d x14, f13, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -911
li x10, 2415919068
amominu.d.aq x18, x19, (x10)
fence.i
addi x16, x17, 233
c.ebreak
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x16, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -7
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 5(x10)
fsgnjx.d f14, f16, f19
csrrs x14, fflags, x0
fence.i
sext.b x15, x14
li x11, 2415919038
ld x20, 2(x11)
addiw x13, x19, 708
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f13, f16, rne
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x16, fflags, x0
fsgnjn.d f16, f17, f20
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 54
fminm.s f13, f18, f15
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x19, x15, x13
li x10, 2415919034
amoand.w x19, x13, (x10)
li x14, 14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, fflags, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 4(x11)
csrrs x16, fflags, x0
fence.i
fli.s f18, 65536.0
csrrs x19, fflags, x0
srl x20, x13, x20
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fcvt.wu.s x19, f19, rne
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
fmsub.s f17, f19, f20, f14, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x20, x14, 1555
c.nop
fmul.s f20, f15, f14, rne
csrrs x15, fflags, x0
slliw x13, x15, 3
fence i, iorw
fmax.s f19, f13, f16
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x20, x19
fsgnjn.s f14, f17, f17
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 10(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.s x16, f19, rne
csrrs x17, fflags, x0
li x10, 2415919063
amoxor.w.rl x16, x20, (x10)
fclass.d x15, f16
csrrs x17, fflags, x0
fclass.d x18, f13
csrrs x19, fflags, x0
li x10, 2415919071
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x17, x13, 326
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x16, 56
feq.s x16, f20, f15
csrrs x13, fflags, x0
fence.i
csrrsi x15, fflags, 7
fsgnj.d f15, f19, f18
csrrs x20, fflags, x0
li x10, 2415919059
lh x13, 16(x10)
and x16, x16, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x19
clz x18, x14
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x8)
fleq.s x18, f18, f19
csrrs x14, fflags, x0
li x9, 2415919035
amomaxu.d.rl x15, x19, (x9)
fsqrt.d f15, f19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x20, x20, -838
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x13, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f16, f16, f20, f20, rtz
csrrs x20, fflags, x0
fmin.s f15, f17, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
zext.h x16, x15
sltiu x16, x17, 504
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x16
and x19, x17, x14
ctzw x14, x20
fence ior, ow
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 4(x9)
li x11, 2415919044
amoand.w.aqrl x20, x13, (x11)
fmv.d.x f13, x14
csrrs x18, fflags, x0
li x9, 2415919039
lw x18, 3(x9)
froundnx.d f14, f18, rup
csrrs x19, fflags, x0
fmaxm.s f18, f17, f20
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x13, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x20, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x16, (x9)
bclri x16, x19, 5
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 1(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
ori x17, x16, -141
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 6(x10)
xor x15, x14, x16
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 13(x8)
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x18, x19
li x8, 2415919039
lh x15, 3(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f16, f20, f17
csrrs x13, fflags, x0
mulhsu x19, x16, x19
c.mv x15, x15
fleq.d x13, f19, f13
csrrs x14, fflags, x0
fnmsub.s f18, f16, f14, f15, dyn
csrrs x13, fflags, x0
fcvt.l.s x13, f20, dyn
csrrs x13, fflags, x0
fcvt.lu.d x15, f16, rne
csrrs x15, fflags, x0
li x9, 2415919047
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x13, (x9)
fltq.d x15, f20, f16
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x9, 2415919048
lhu x17, 3(x9)
c.addiw x17, 24
c.ebreak
li x8, 2415919057
c.ld x13, 8(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
li x12, 2415919069
amomaxu.d.aq x17, x18, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919072
amoor.w.aqrl x18, x14, (x9)
cpopw x16, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x13, x14, (x11)
li x12, 2415919060
ld x17, 4(x12)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x14
fmaxm.d f14, f15, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x18, fflags, x0
li x14, 1141382808
csrrc x17, dcsr, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x14
bext x15, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919058
amoadd.d.aq x15, x14, (x12)
sh1add x14, x14, x19
fmaxm.d f19, f19, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x11, 2415919037
sw x17, 11(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x17, x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x18, 19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x15
li x10, 2415919058
amoor.w.aqrl x20, x17, (x10)
orc.b x16, x19
divuw x18, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 901797626 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2358420995 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x15, x13
c.ebreak
bclr x13, x18, x15
fle.s x13, f14, f14
csrrs x16, fflags, x0
fence.i
fleq.s x16, f18, f15
csrrs x13, fflags, x0
c.or x13, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x20
slt x16, x20, x18
fmul.s f16, f20, f20, dyn
csrrs x13, fflags, x0
fmsub.s f17, f19, f16, f16, dyn
csrrs x18, fflags, x0
lui x15, 958464
li x2, 2415919063
c.swsp x15, 8(sp)
c.addiw x19, 31
fli.d f19, 3.0
csrrs x13, fflags, x0
c.li x16, -16
sh2add.uw x13, x15, x14
li x10, 2415919071
c.sd x13, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bclri x19, x14, 31
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x20
clz x19, x14
li x12, 2415919064
c.lw x15, 12(x12)
feq.d x13, f16, f15
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x20, 0xfffe8
li x10, 2415919044
ld x15, 5(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x13
bseti x20, x18, 3
li x10, 2415919037
ld x17, 7(x10)
froundnx.s f17, f16, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x13, 38
froundnx.d f20, f16, rdn
csrrs x19, fflags, x0
minu x19, x20, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x16, fflags, x0
fsgnj.s f18, f15, f20
csrrs x14, fflags, x0
li x2, 2415919056
c.ldsp x13, 0(sp)
c.lui x19, 0xfffed
li x10, 2415919061
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x19, (x10)
slti x18, x18, 617
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.lui x13, 0x18
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x17, x19, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 48
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x16, f19, dyn
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x17, x20
fle.d x19, f15, f18
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x18, (x10)
srl x18, x15, x17
c.li x18, 6
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x14
fmadd.s f13, f20, f13, f13, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
or x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919040
c.ldsp x17, 0(sp)
fadd.d f17, f20, f15, rdn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x13, x20
fcvt.d.s f19, f18
csrrs x14, fflags, x0
bclr x18, x14, x14
li x11, 2415919071
amominu.d x16, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
bset x13, x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x16, (x8)
slliw x16, x14, 28
c.add x18, x17
fmul.d f18, f15, f15, dyn
csrrs x19, fflags, x0
fminm.s f20, f20, f18
csrrs x13, fflags, x0
fmin.d f18, f18, f14
csrrs x20, fflags, x0
csrrwi x14, mtval, 28
divu x15, x16, x14
c.lui x17, 0x13
csrrsi x14, dpc, 7
addi x18, x19, -1439
li x12, 2415919072
amomax.w x14, x13, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f16, 0.375
csrrs x13, fflags, x0
li x9, 2415919048
amoswap.d x17, x19, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
fence.i
li x9, 2415919060
ld x16, 16(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
subw x16, x17, x14
fadd.s f18, f14, f20, dyn
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x16
csrrwi x14, mscratch, 27
fence.i
sh3add.uw x13, x19, x17
fcvt.d.wu f14, x19
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 9(x12)
li x9, 2415919066
amominu.d.aqrl x15, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 2(x11)
csrrs x13, fflags, x0
fmadd.s f16, f16, f20, f20, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6039251234933276537
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x16
c.add x14, x16
fcvt.d.l f19, x13, rup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f15, f13, f18
csrrs x16, fflags, x0
xor x14, x13, x18
csrrsi x17, mtval, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919049
amoswap.d x18, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
min x16, x20, x15
addw x13, x19, x20
c.or x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x16, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x13
fmax.s f14, f17, f17
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x12)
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