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
li x13, 0x1c7f98c9695bfc22
li x14, 0x20fdbc4195a204c3
li x15, 0x848cbdcd337e3381
li x16, 0x86c9a02b113ee863
li x17, 0x1bd0e6777e38b2a1
li x18, 0xd303434646fb1f95
li x19, 0xed7f26d968c1fac1
li x20, 0x6772a8e030b1313
li x8, 0xf5e385a3b91e88f4
fmv.d.x f13, x8
li x8, 0x87adb453c1d9c54c
fmv.d.x f14, x8
li x8, 0x3f6c6fb578a1d535
fmv.d.x f15, x8
li x8, 0xee7d65f01b0418fb
fmv.d.x f16, x8
li x8, 0x989c6730f9dd1c4d
fmv.d.x f17, x8
li x8, 0xeb4a4c6dbcb26d66
fmv.d.x f18, x8
li x8, 0xe8373c65b3ee2768
fmv.d.x f19, x8
li x8, 0x5d31c45b80371d62
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9b932b607bbe8a7
sd x10, 0(x9)
li x10, 0x3832b8fb3b1ff18c
sd x10, 8(x9)
li x10, 0xbc7e6d624d975e42
sd x10, 16(x9)
li x10, 0x9f1f45bc02b45f60
sd x10, 24(x9)
li x10, 0x239322cf9b350353
sd x10, 32(x9)
li x10, 0x8417f0d32ee3666c
sd x10, 40(x9)
li x10, 0x17e60d45e2e1240b
sd x10, 48(x9)
li x10, 0x3c302aa35e606545
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x13, x20, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 45
fcvt.wu.d x16, f19, rtz
csrrs x19, fflags, x0
fcvt.lu.s x13, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919053
lh x18, 13(x9)
li x8, 2415919061
lhu x18, 2(x8)
fnmsub.d f15, f13, f15, f18, rtz
csrrs x15, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x16, (x12)
fmul.d f20, f19, f17, rmm
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x18, 74
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 13(x12)
csrrs x13, fflags, x0
fcvt.d.s f20, f15
csrrs x19, fflags, x0
c.and x13, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x19
c.addi16sp sp, 16
remu x17, x16, x19
subw x14, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x13, x15
fsgnjx.d f17, f15, f13
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 9(x11)
add.uw x15, x19, x18
li x18, 146
csrrc x19, fcsr, x18
sra x19, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x20
c.xor x15, x14
c.lui x13, 0x5
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
min x14, x15, x17
fclass.s x13, f15
csrrs x14, fflags, x0
fsgnj.s f17, f16, f15
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 28
li x2, 2415919043
c.sdsp x13, 16(sp)
mulw x19, x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x10, 2415919056
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x16, (x10)
froundnx.s f17, f20, dyn
csrrs x20, fflags, x0
fcvt.wu.d x18, f20, rdn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x16, 22
fmsub.d f20, f17, f18, f15, rdn
csrrs x17, fflags, x0
clzw x13, x16
c.nop
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 9(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x15, 42
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
csrrsi x19, dcsr, 7
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x13, x18
fence.i
addi x16, x20, -1159
sh2add.uw x17, x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x14, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x13, 29
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x20, x18, x14
fli.s f14, 2.0
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
fence.tso
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
fcvt.lu.s x19, f16, rup
csrrs x18, fflags, x0
fleq.d x13, f16, f14
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 2(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f16, f20, f15, f20, rmm
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x17, x20
cpopw x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 8(x9)
fcvt.d.s f15, f18
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919036
amoadd.d.aqrl x17, x13, (x10)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 6(x9)
csrrs x14, fflags, x0
li x9, 2415919059
amomax.d.aqrl x18, x13, (x9)
fmin.d f15, f20, f14
csrrs x15, fflags, x0
slti x15, x18, 1716
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x19
fmul.s f17, f14, f18, rne
csrrs x14, fflags, x0
csrrwi x15, dscratch1, 24
fcvt.lu.s x19, f13, rmm
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 15(x9)
csrrs x18, fflags, x0
sraiw x16, x14, 18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x13, fflags, x0
slti x13, x16, 433
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 62
fltq.d x14, f14, f14
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rup
csrrs x16, fflags, x0
fmin.d f17, f17, f19
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 4(x11)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x14
binvi x15, x14, 26
fsub.d f20, f18, f16, rtz
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x13, x15, x15
li x10, 2415919056
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x18, (x10)
fsgnjx.d f16, f16, f14
csrrs x15, fflags, x0
li x10, 2415919042
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x14, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x20
fsgnjn.s f13, f13, f18
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x14, x19, x15
li x9, 2415919053
amomax.d.aq x16, x17, (x9)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 3(x11)
fence io, w
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8301011920494543694 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x17, x13, x16
fmv.w.x f15, x17
csrrs x14, fflags, x0
li x9, 2415919036
amoor.w.rl x18, x15, (x9)
fcvt.s.wu f17, x17, rne
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
sub x18, x17, x19
addi x16, x20, -1943
li x10, 2415919048
amoadd.w.aqrl x19, x13, (x10)
bext x19, x15, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x15, fflags, x0
fcvt.l.s x18, f17, rdn
csrrs x16, fflags, x0
fnmsub.d f14, f17, f17, f13, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x20, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 61
ctzw x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x19, x16, x19
li x8, 2415919033
lhu x17, 9(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
srlw x15, x13, x16
mulw x16, x15, x16
li x9, 2415919036
amomaxu.d x13, x15, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
slli.uw x17, x13, 14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x16, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
orc.b x14, x16
li x10, 2415919066
amoand.w.rl x13, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f15, f19, f13, f16, rdn
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 15(x8)
csrrs x16, fflags, x0
fence.i
clz x20, x16
fadd.s f16, f20, f14, rup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x20
andi x13, x13, 86
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
fltq.d x15, f14, f13
csrrs x20, fflags, x0
remu x16, x17, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x18, -1942
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -1022
fmsub.s f14, f17, f17, f17, rne
csrrs x20, fflags, x0
sraiw x16, x20, 27
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x17
li x2, 2415919050
c.swsp x13, 4(sp)
c.addi x19, 7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3455577192 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1727203179 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x18, f16, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 56
add.uw x18, x20, x20
fltq.s x17, f18, f17
csrrs x19, fflags, x0
c.li x16, -13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, 1333
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x20
ctzw x17, x16
binv x19, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x19, f15, f16
csrrs x17, fflags, x0
fsgnjx.s f19, f14, f14
csrrs x19, fflags, x0
li x17, -4786749266470271732
csrrs x13, mtval2, x17
li x9, 2415919032
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919044
amoxor.w.aqrl x13, x13, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x13, f17, f20
csrrs x17, fflags, x0
divuw x18, x17, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x12)
fmax.d f16, f17, f17
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
add.uw x16, x17, x19
li x9, 2415919057
amoadd.d x17, x18, (x9)
c.ebreak
li x8, 2415919054
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x14, (x8)
c.subw x13, x14
fcvt.s.l f15, x16, rne
csrrs x20, fflags, x0
li x12, 2415919049
ld x13, 15(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x18
srliw x17, x16, 8
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x17, (x8)
froundnx.d f15, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919063
amominu.w x14, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f14, f15, f19
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 522
c.addi x20, -1
fadd.s f20, f13, f18, rtz
csrrs x15, fflags, x0
fcvt.wu.s x15, f17, rne
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x13
mulh x15, x20, x17
slt x20, x19, x19
fence.i
lui x18, 770048
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919064
lh x18, 5(x8)
fcvt.d.l f20, x16, rtz
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
min x14, x18, x19
sll x19, x18, x19
srai x14, x20, 21
fdiv.d f14, f17, f20, rdn
csrrs x18, fflags, x0
fsgnjn.s f14, f19, f16
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x15, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x18, (x10)
lui x19, 634880
c.lui x19, 0xfffe9
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x14, x15, (x11)
li x11, 2415919062
sh x17, 16(x11)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x19
or x14, x19, x15
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x17
sltu x20, x15, x16
sh3add x14, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x18, x14
fle.d x18, f15, f13
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x17, x19, x20
c.addi x16, 31
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 15(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x15, f13, f19
csrrs x15, fflags, x0
sh3add.uw x16, x20, x20
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x9)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x16, x18, x16
fsgnjx.s f16, f20, f20
csrrs x16, fflags, x0
li x9, 2415919052
amomax.w.aqrl x15, x13, (x9)
fence iow, r
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x19, x13
srlw x20, x17, x15
feq.s x20, f20, f13
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
fcvt.s.w f19, x17, rup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x15, 32
fmaxm.s f17, f15, f13
csrrs x17, fflags, x0
cpopw x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
li x8, 2415919037
amoxor.w.aqrl x20, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x13, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f16, x17, rmm
csrrs x17, fflags, x0
fcvt.l.s x13, f20, rmm
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x14, x14, x14
fleq.d x19, f13, f19
csrrs x20, fflags, x0
fcvt.s.wu f14, x14, dyn
csrrs x14, fflags, x0
li x18, 3
csrrw x13, frm, x18
srai x18, x14, 46
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 347
fence ow, iorw
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 15(x10)
fmadd.d f18, f15, f15, f16, dyn
csrrs x17, fflags, x0
c.sub x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
add x14, x20, x17
fcvtmod.w.d x20, f13, rtz
csrrs x16, fflags, x0
fcvt.wu.s x16, f17, dyn
csrrs x13, fflags, x0
srlw x13, x16, x19
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 14(x8)
li x9, 2415919059
fld f18, 3(x9)
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x13
fcvt.d.s f20, f13
csrrs x16, fflags, x0
c.subw x13, x15
fence.i
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 6(x10)
bclri x18, x13, 10
c.andi x15, -3
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x15, (x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
lui x18, 274432
li x11, 2415919041
amoadd.d.rl x13, x14, (x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x18, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x19, x13, x20
froundnx.s f16, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x17, x17
li x9, 2415919048
amoadd.w.aq x16, x18, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x15, x13, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x18
fmaxm.s f15, f20, f19
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 51
minu x15, x17, x14
binvi x18, x20, 14
fmadd.s f15, f19, f14, f14, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f19, x20, dyn
csrrs x13, fflags, x0
fltq.d x14, f18, f14
csrrs x18, fflags, x0
li x8, 2415919034
amoadd.w x15, x19, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3499042677 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3755576530 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919050
amoxor.d x14, x17, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fleq.d x14, f18, f19
csrrs x13, fflags, x0
li x8, 2415919066
lbu x17, 16(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x18, fflags, x0
fcvt.d.l f20, x15, dyn
csrrs x16, fflags, x0
fmax.d f19, f20, f18
csrrs x15, fflags, x0
fence.i
li x9, 2415919058
amomax.w.aq x15, x15, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x13, x16, 254
fnmadd.d f17, f20, f16, f13, rne
csrrs x20, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x15, x15
fnmsub.d f13, f15, f14, f17, dyn
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x20, x20
fminm.d f20, f20, f20
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 1(x10)
addw x17, x20, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x20, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
binvi x16, x17, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 11
c.addi x17, 22
fence.i
sh3add.uw x20, x13, x17
bexti x19, x18, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 22
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919054
lbu x16, 11(x10)
binvi x13, x15, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
fle.s x16, f19, f14
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x16, 1255
binvi x15, x17, 28
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x20
fleq.s x19, f18, f17
csrrs x19, fflags, x0
c.ebreak
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 15(x10)
li x9, 2415919049
sw x20, 7(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
li x9, 2415919056
amomax.w x19, x15, (x9)
slli x18, x19, 20
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rdn
csrrs x14, fflags, x0
c.addi x13, 29
fsgnj.d f17, f14, f14
csrrs x20, fflags, x0
fminm.d f15, f15, f13
csrrs x13, fflags, x0
li x11, 2415919044
amoswap.d.rl x13, x16, (x11)
fround.s f16, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x17, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x18, x20
li x12, 2415919052
ld x18, 12(x12)
ori x19, x13, -955
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x15, x18
c.srli x14, 21
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x15, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x15, (x9)
divuw x15, x14, x15
li x9, 2415919034
amoor.w.aq x17, x15, (x9)
or x15, x18, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 54
mul x14, x14, x14
li x10, 2415919042
c.ld x15, 0(x10)
fround.d f18, f18, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919060
amoand.w.aqrl x17, x16, (x10)
slt x17, x14, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x20
fminm.d f17, f19, f16
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x16, -442
li x11, 2415919066
c.sd x13, 16(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x15
c.or x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
fmin.s f18, f14, f14
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rne
csrrs x14, fflags, x0
divu x18, x18, x16
li x11, 2415919059
c.lw x14, 16(x11)
c.andi x14, 1
fle.d x14, f20, f18
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
fsgnjx.d f16, f19, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f15, f16, f16
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
mulhsu x19, x19, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x16
fsqrt.s f17, f19, rdn
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x17, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addw x14, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x14
bext x16, x17, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 13(x12)
li x8, 2415919068
amomaxu.d.rl x14, x14, (x8)
srliw x15, x17, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x14, 13
minu x14, x14, x20
li x9, 2415919050
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x15, (x9)
c.xor x14, x13
addiw x15, x16, -190
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x16, x20
li x11, 2415919049
amoswap.d.aq x20, x18, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x17, 453
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f13, f16, f13
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x9, 2415919033
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x16, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -1216
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
sub x13, x14, x17
fmv.d.x f17, x13
csrrs x18, fflags, x0
fmsub.d f17, f17, f14, f18, dyn
csrrs x16, fflags, x0
fmaxm.s f13, f13, f14
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x14
li x2, 2415919036
c.swsp x19, 4(sp)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 5(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x20, (x10)
fli.s f14, 0.5
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x13, x17
divu x16, x18, x16
fltq.d x16, f15, f15
csrrs x20, fflags, x0
fdiv.d f20, f13, f13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919071
amomaxu.w.aqrl x16, x13, (x10)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rtz
csrrs x15, fflags, x0
fdiv.d f16, f14, f17, rdn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x17
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x19, (x8)
div x18, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x19
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x19, x19, 54
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x20
fence.tso
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x14, x18, x18
or x14, x16, x18
li x8, 2415919063
li x20, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x13, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x15, x20
fmin.d f14, f19, f16
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x14, x14
fcvt.lu.s x20, f15, rtz
csrrs x15, fflags, x0
fence.i
fleq.d x20, f18, f14
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 7(x10)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x14, f14, f20
csrrs x16, fflags, x0
bclr x17, x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x13, x17
fltq.s x13, f13, f20
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x15, (x9)
ctz x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f20, f13, dyn
csrrs x17, fflags, x0
fence.i
c.slli x13, 37
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x20, -32
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x19
fleq.d x18, f14, f17
csrrs x17, fflags, x0
fmadd.d f18, f18, f15, f15, dyn
csrrs x13, fflags, x0
c.addw x15, x13
c.andi x15, -21
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919040
lhu x19, 11(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x20, 26
li x2, 2415919063
c.ldsp x20, 8(sp)
fmax.d f15, f16, f19
csrrs x14, fflags, x0
li x10, 2415919045
sw x18, 6(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x20, f15, f16
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
c.lui x14, 0x1f
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -6
fence.i
c.andi x15, 16
fle.d x18, f17, f14
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x13, x20
fence rw, ior
fcvtmod.w.d x14, f19, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x9, 2415919066
c.ld x15, 8(x9)
li x10, 2415919065
amominu.w.aqrl x14, x20, (x10)
sraiw x15, x20, 18
fltq.d x14, f16, f14
csrrs x16, fflags, x0
c.lui x17, 0x8
clz x19, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rne
csrrs x14, fflags, x0
fleq.d x17, f15, f16
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919056
c.swsp x16, 12(sp)
srl x15, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f14, f13, f17, f18, rup
csrrs x18, fflags, x0
srli x13, x19, 33
c.srai x15, 12
fcvt.w.s x14, f16, rdn
csrrs x17, fflags, x0
or x19, x19, x15
fli.s f20, 0x1.0p-7
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.sub x14, x15
sll x20, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f19, x16
csrrs x18, fflags, x0
flt.d x17, f20, f18
csrrs x19, fflags, x0
add.uw x14, x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x15
fmsub.s f20, f15, f20, f18, rne
csrrs x18, fflags, x0
li x9, 2415919035
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x16, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x20, x16
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
zext.h x17, x16
li x8, 2415919046
fld f15, 3(x8)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919062
lh x18, 10(x10)
fle.d x16, f15, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rne
csrrs x20, fflags, x0
fence.i
fsub.s f17, f13, f16, dyn
csrrs x20, fflags, x0
li x9, 2415919068
li x16, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x20, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 13
fli.d f18, 256.0
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x13, x14
fcvt.w.d x18, f15, dyn
csrrs x13, fflags, x0
fence.i
li x12, 2415919047
sb x20, 3(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x16, fflags, x0
li x11, 2415919047
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x16, (x11)
fmadd.d f18, f20, f14, f13, rmm
csrrs x17, fflags, x0
fmax.d f17, f14, f14
csrrs x20, fflags, x0
addiw x20, x14, 52
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
orc.b x17, x19
li x12, 2415919053
amoand.d.aqrl x14, x15, (x12)
li x9, 2415919051
amomaxu.w.aqrl x15, x14, (x9)
fsgnj.d f20, f15, f15
csrrs x17, fflags, x0
li x11, 2415919043
ld x18, 6(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
li x12, 2415919042
lw x14, 4(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x17, fflags, x0
li x8, 2415919068
c.sw x14, 4(x8)
fmv.w.x f17, x15
csrrs x19, fflags, x0
c.sub x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x17, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x20, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x15
c.xor x13, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1139
fence.tso
csrrsi x15, fflags, 9
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
fcvt.d.l f18, x20, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919038
c.swsp x17, 4(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -3729204456085692023 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5431655554895945310 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x18, x15, x14
bset x15, x13, x15
fcvt.wu.d x17, f16, rmm
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x19, (x8)
fmaxm.s f14, f18, f16
csrrs x18, fflags, x0
fleq.s x18, f19, f20
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x16
li x12, 2415919066
sb x14, 5(x12)
fcvt.d.lu f15, x15, rtz
csrrs x19, fflags, x0
c.slli x13, 56
fnmsub.s f20, f16, f13, f18, rtz
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)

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