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
li x13, 0xee8a4692e70125b0
li x14, 0xbe88476a67e9fb9
li x15, 0xf80721924858c771
li x16, 0xaf49aacb18cd03fc
li x17, 0x4007ccd28721d281
li x18, 0xcb42508aab0b861b
li x19, 0x11d4802156b79338
li x20, 0xb3521486503b5b49
li x8, 0xfbea5909563cd84
fmv.d.x f13, x8
li x8, 0x211ee80e57785395
fmv.d.x f14, x8
li x8, 0xf06ef5b26570cf0e
fmv.d.x f15, x8
li x8, 0x1fbaf6930e490560
fmv.d.x f16, x8
li x8, 0x44a1305d50c7a32a
fmv.d.x f17, x8
li x8, 0x8bdb7727f8fe38cb
fmv.d.x f18, x8
li x8, 0x5761da021073803e
fmv.d.x f19, x8
li x8, 0x19fb9a4f859e70fc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbcbee9dab716bc67
sd x10, 0(x9)
li x10, 0xd87f39614c1a4c1c
sd x10, 8(x9)
li x10, 0x814a3a5b8718604c
sd x10, 16(x9)
li x10, 0x6c38b9671cbd6487
sd x10, 24(x9)
li x10, 0x30a8c96ad38ea4cb
sd x10, 32(x9)
li x10, 0xe7257b4392ddabb7
sd x10, 40(x9)
li x10, 0x47a2e38f11d0fc8f
sd x10, 48(x9)
li x10, 0x10f14ec90e5dd7d3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919034
sd x20, 2(x11)
fadd.d f16, f15, f15, rup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 13(x8)
fcvt.w.d x16, f14, rne
csrrs x18, fflags, x0
fcvt.d.l f19, x19, dyn
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
fcvt.d.w f16, x20
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x17, fflags, x0
divu x19, x18, x15
fsub.s f16, f18, f18, rtz
csrrs x20, fflags, x0
fsgnjx.d f18, f20, f16
csrrs x18, fflags, x0
fleq.s x20, f15, f17
csrrs x14, fflags, x0
fleq.s x15, f14, f15
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x18, fflags, x0
sll x15, x14, x15
fle.s x19, f14, f18
csrrs x15, fflags, x0
c.li x15, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
subw x19, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1614
li x10, 2415919069
sd x17, 4(x10)
li x12, 2415919050
li x15, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x14, (x12)
fmaxm.s f19, f15, f18
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 14
clzw x16, x20
mul x16, x18, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 3
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x12)
maxu x18, x17, x15
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1164
divuw x13, x18, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -112
li x2, 2415919053
c.lwsp x14, 16(sp)
srli x18, x17, 23
fsqrt.s f18, f15, rup
csrrs x16, fflags, x0
li x2, 2415919033
c.lwsp x16, 0(sp)
li x11, 2415919058
amoand.w.aq x13, x19, (x11)
fmv.x.w x17, f18
csrrs x17, fflags, x0
fmul.d f15, f13, f13, rup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 63
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x13, x19
sllw x19, x20, x17
c.add x20, x15
and x17, x19, x15
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x11)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 13(x12)
mulhu x20, x20, x17
li x8, 2415919058
c.ld x15, 8(x8)
sh2add x15, x17, x16
flt.d x20, f13, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x13, 8
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x18, (x11)
c.mv x15, x14
divw x17, x13, x14
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x20, 1951
li x9, 2415919063
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x20, (x9)
addi x20, x14, 1092
li x12, 2415919058
sh x15, 9(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
ori x16, x17, -1026
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x20
c.li x15, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x10, 2415919033
amomax.w.aq x18, x15, (x10)
li x14, 1
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x14
zext.h x15, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
minu x13, x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x16, 188
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 14(x8)
csrrs x19, fflags, x0
fence.tso
li x10, 2415919071
sw x14, 5(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x17, x16
fround.s f15, f16, rtz
csrrs x14, fflags, x0
zext.h x18, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
add x19, x15, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
froundnx.s f19, f14, dyn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x13
sh3add x15, x14, x19
fmin.d f13, f16, f15
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x16, x18, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x16, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x20, instret, 30
mulw x14, x13, x19
li x9, 2415919043
fld f19, 10(x9)
csrrs x14, fflags, x0
srli x15, x18, 51
fence.i
fleq.d x19, f13, f15
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x15
li x12, 2415919039
sw x18, 11(x12)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 2(x10)
csrrs x16, fflags, x0
zext.h x15, x20
max x16, x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x14, (x10)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 11(x9)
csrrs x18, fflags, x0
fcvt.s.l f20, x18, rup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x14
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f20, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f15, f18, f17
csrrs x14, fflags, x0
c.ebreak
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x17, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rmm
csrrs x15, fflags, x0
li x10, 2415919069
amoadd.w.aq x19, x19, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x18, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x16
fsqrt.s f16, f19, rtz
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
fcvt.l.s x13, f15, rup
csrrs x19, fflags, x0
fence.i
feq.s x16, f19, f19
csrrs x20, fflags, x0
fmin.d f16, f13, f20
csrrs x15, fflags, x0
fence.i
fdiv.d f13, f17, f13, rup
csrrs x16, fflags, x0
li x12, 2415919072
fsw f19, 5(x12)
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x14
min x20, x13, x17
fcvt.d.s f17, f16
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x17, fflags, x0
li x10, 2415919059
amoor.w.aq x15, x17, (x10)
binv x17, x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 29
fcvt.d.lu f14, x20, dyn
csrrs x14, fflags, x0
c.srai x15, 20
slti x18, x16, 1181
fmin.s f19, f15, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bclr x17, x20, x13
li x11, 2415919033
c.ld x15, 8(x11)
fence.i
bclr x18, x18, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x15, x15
fleq.s x20, f15, f13
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
fsgnjx.s f18, f14, f15
csrrs x20, fflags, x0
binvi x16, x19, 26
li x9, 2415919066
amoand.d.aq x18, x15, (x9)
fmin.s f18, f19, f19
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x13
fsgnjn.s f13, f16, f19
csrrs x13, fflags, x0
fmv.x.w x19, f17
csrrs x19, fflags, x0
srlw x15, x15, x14
fcvt.l.s x16, f17, dyn
csrrs x13, fflags, x0
maxu x16, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 27
cpopw x13, x17
feq.d x20, f15, f15
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x8)
srl x13, x18, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x20, x13, x13
li x8, 2415919042
amoor.d x13, x13, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x12, 2415919044
li x13, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x13
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x9)
c.andi x14, -7
li x9, 2415919049
amomaxu.w x20, x17, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x16
li x12, 2415919064
fsw f18, 16(x12)
csrrs x16, fflags, x0
li x9, 2415919055
amomaxu.w.rl x20, x18, (x9)
srliw x19, x20, 23
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x14, 31
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x17, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 8
bclr x13, x20, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 4(x9)
c.srai x13, 38
add x14, x17, x17
fleq.s x18, f20, f15
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
fround.d f19, f18, dyn
csrrs x13, fflags, x0
li x8, 2415919072
c.lw x13, 4(x8)
c.subw x14, x14
li x8, 2415919070
amoxor.d.aqrl x15, x17, (x8)
fence.i
ori x14, x16, 1160
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x18
fle.s x19, f17, f19
csrrs x14, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
andi x14, x16, 1403
fsub.s f18, f16, f16, dyn
csrrs x16, fflags, x0
fadd.s f15, f15, f19, rtz
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2138518387633195934 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7391273302755466932 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x20, x17, x16
lui x16, 1011712
li x8, 2415919055
c.sd x14, 16(x8)
fmv.x.w x15, f15
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x15
fleq.d x13, f13, f15
csrrs x19, fflags, x0
fence.i
li x11, 2415919045
li x16, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x18, (x11)
zext.h x15, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x13, x16
fcvt.w.d x18, f13, rdn
csrrs x15, fflags, x0
li x12, 2415919045
amoor.w x14, x17, (x12)
li x8, 2415919039
fsd f17, 5(x8)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919071
amomin.w x18, x14, (x12)
feq.d x16, f19, f13
csrrs x14, fflags, x0
fsqrt.d f15, f13, rup
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f13, f19, f16, dyn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x19, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x19, -241
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x19
fdiv.s f13, f16, f13, rup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5294843329877072735 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8633130071422126716 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x19, 0x6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x13, x13, 1238
divuw x18, x16, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x13
fence.i
fle.d x14, f13, f19
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
max x14, x17, x16
li x8, 2415919053
amoxor.d.rl x16, x15, (x8)
li x10, 2415919042
amoxor.d.aqrl x18, x18, (x10)
fleq.s x20, f18, f15
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, dyn
csrrs x13, fflags, x0
fminm.s f17, f14, f13
csrrs x16, fflags, x0
li x11, 2415919071
amomaxu.w x14, x20, (x11)
fmaxm.s f19, f16, f14
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919068
lbu x19, 9(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x10, 2415919045
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x19, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x17
bset x13, x20, x13
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x16, (x8)
li x10, 2415919069
li x16, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x17, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, 31
li x15, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 7
fmax.s f14, f15, f15
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x20
divuw x13, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x19, fflags, x0
addw x13, x15, x15
fle.d x13, f16, f16
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x9)
csrrs x19, fflags, x0
lui x18, 364544
fcvt.s.d f16, f16, rne
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x13, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x15, (x8)
fsub.s f18, f17, f17, dyn
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 44
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 2
li x11, 2415919052
c.sd x13, 16(x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x18
fli.s f15, 1.75
csrrs x13, fflags, x0
fence.i
fltq.d x13, f18, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x16, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 8(x12)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 2(x12)
fdiv.d f18, f19, f19, dyn
csrrs x13, fflags, x0
c.ebreak
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x17, x19, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 6
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x19, x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x19
slli.uw x20, x16, 14
li x12, 2415919064
lh x17, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6954275682954495841 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x16, x19, x20
fround.d f13, f16, dyn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x17, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f18, f14, rup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x20, (x11)
c.addi16sp sp, 16
feq.d x15, f16, f15
csrrs x20, fflags, x0
li x2, 2415919043
c.lwsp x13, 4(sp)
c.li x16, -9
fmul.s f17, f15, f14, rne
csrrs x19, fflags, x0
fmaxm.s f19, f15, f19
csrrs x18, fflags, x0
fltq.d x20, f16, f14
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x18, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919053
amoor.w.aq x17, x17, (x11)
c.srli x13, 55
fence io, or
fle.d x18, f20, f17
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 6(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f19, f13, f14
csrrs x14, fflags, x0
bset x15, x13, x16
c.or x13, x15
remuw x18, x18, x17
sltu x19, x17, x20
sh1add x13, x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x20
sh1add.uw x20, x13, x20
zext.h x15, x19
bseti x17, x17, 58
li x10, 2415919055
amomaxu.w.rl x20, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.and x15, x13
fmin.s f14, f17, f13
csrrs x13, fflags, x0
fsgnj.d f13, f14, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x13, f16, dyn
csrrs x18, fflags, x0
li x11, 2415919037
amominu.d.rl x20, x20, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 155
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrw x20, fcsr, x13
fence.tso
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x12)
fclass.d x16, f14
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x16, x13, 8
fminm.s f19, f20, f15
csrrs x13, fflags, x0
fcvt.lu.s x18, f14, rup
csrrs x20, fflags, x0
subw x16, x13, x19
fmadd.s f14, f16, f20, f17, rmm
csrrs x13, fflags, x0
li x15, -2193907466699915104
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch0, x15
sub x15, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919032
amominu.d.aqrl x18, x17, (x11)
fle.s x16, f16, f18
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x17, x20
remu x14, x20, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x15, x16, x17
fmadd.s f13, f15, f14, f19, dyn
csrrs x14, fflags, x0
fround.s f20, f13, rtz
csrrs x20, fflags, x0
mulh x14, x14, x20
fminm.s f20, f13, f15
csrrs x14, fflags, x0
li x8, 2415919051
c.sd x15, 16(x8)
li x8, 2415919055
lb x17, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 719666868 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2735322554 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x19, 62
fcvt.d.l f14, x14, rmm
csrrs x18, fflags, x0
fcvt.s.lu f16, x18, rmm
csrrs x19, fflags, x0
remu x15, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919068
amoxor.d.aqrl x18, x17, (x9)
addiw x16, x15, 2044
c.addiw x15, -25
fmaxm.s f17, f20, f14
csrrs x16, fflags, x0
sraw x19, x18, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x18
li x9, 2415919054
amominu.d.rl x19, x16, (x9)
li x9, 2415919070
amomax.w.rl x18, x16, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x20
fleq.d x15, f19, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x13
li x12, 2415919045
sh x17, 14(x12)
bext x14, x13, x18
fence.i
fmul.s f19, f19, f18, rdn
csrrs x13, fflags, x0
fcvt.w.s x17, f20, dyn
csrrs x13, fflags, x0
li x11, 2415919046
sb x19, 8(x11)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 1(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x19, fflags, x0
li x11, 2415919060
amoand.w x18, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 11(x8)
csrrs x16, fflags, x0
remu x16, x15, x13
fleq.d x20, f15, f20
csrrs x17, fflags, x0
li x10, 2415919061
lwu x14, 3(x10)
csrrwi x13, dpc, 20
fmin.d f20, f20, f17
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
mulhu x15, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f13, f14, f14
csrrs x18, fflags, x0
xor x18, x17, x20
li x9, 2415919070
fld f13, 16(x9)
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rne
csrrs x16, fflags, x0
fence.i
cpop x15, x18
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
fcvt.w.d x18, f18, dyn
csrrs x15, fflags, x0
li x8, 2415919067
amomin.w.aqrl x20, x16, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x13, (x8)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x16
fence.i
slli x14, x20, 58
c.slli x16, 32
c.addi16sp sp, 16
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 6(x12)
fmadd.d f16, f18, f13, f17, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x9)
orc.b x15, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x18, (x8)
or x17, x16, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x10)
csrrs x13, fflags, x0
slli x14, x14, 19
div x15, x15, x15
flt.s x13, f14, f19
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x10)
fleq.s x19, f13, f13
csrrs x19, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 3(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x19, x15, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x17, x18
sh1add x14, x13, x17
fli.d f14, 4.0
csrrs x15, fflags, x0
li x16, -9223372036854775799
csrrc x16, mcause, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 1892
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919051
lbu x20, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x14, f17, f20
csrrs x13, fflags, x0
sllw x14, x13, x20
fleq.d x16, f19, f14
csrrs x20, fflags, x0
fcvt.s.l f18, x18, rtz
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x20, x19
fcvt.d.l f18, x19, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x18
fence.i
sltu x19, x18, x20
bclr x17, x13, x17
or x17, x13, x19
fli.s f15, inf
csrrs x17, fflags, x0
fminm.d f16, f14, f13
csrrs x18, fflags, x0
mulhu x18, x14, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f18, x16, dyn
csrrs x14, fflags, x0
fclass.s x15, f17
csrrs x14, fflags, x0
flt.s x13, f17, f13
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x20, fflags, x0
ctz x16, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x11, 2415919033
c.ld x13, 8(x11)
fcvt.l.d x20, f17, dyn
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x16, x17, (x12)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x18
div x17, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x16
ctzw x13, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x14, x17, x15
c.andi x13, -7
sraiw x19, x16, 0
fmul.s f15, f16, f13, rup
csrrs x13, fflags, x0
c.and x13, x14
fcvt.lu.d x16, f15, rmm
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x17, (x12)
addiw x19, x16, -672
fcvt.d.s f15, f18
csrrs x15, fflags, x0
fcvt.l.d x18, f15, rdn
csrrs x17, fflags, x0
li x9, 2415919064
c.sw x15, 4(x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
sra x13, x19, x15
csrrwi x18, fflags, 31
fltq.d x19, f18, f17
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x14, x20, x20
li x11, 2415919071
lwu x18, 5(x11)
rem x16, x15, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 32
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x11)
mulh x14, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f13, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919064
amoswap.w.aqrl x18, x16, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x17, x20, (x12)
c.or x13, x13
slliw x18, x13, 15
fsgnjn.s f20, f20, f20
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x20, 523
fsub.s f13, f17, f18, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x17, x19
li x8, 2415919059
sh x13, 8(x8)
c.addw x14, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x12)
fsgnjx.d f19, f16, f20
csrrs x15, fflags, x0
fcvt.d.s f20, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f19, f13, f19
csrrs x13, fflags, x0
c.addiw x17, -26
fdiv.d f16, f20, f14, rdn
csrrs x19, fflags, x0
li x8, 2415919060
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x8)
fcvt.l.s x14, f16, rtz
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x14, (x12)
fcvt.d.s f18, f15
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 9(x9)
binv x18, x15, x20
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 4(x10)
fmaxm.s f15, f14, f20
csrrs x16, fflags, x0
fence io, w
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f20, f13, f19, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x19, 6
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x14
fence.i
remu x19, x14, x14
li x12, 2415919053
amomax.d.aq x13, x14, (x12)
li x2, 2415919039
c.ldsp x20, 16(sp)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 15(x12)
csrrs x14, fflags, x0
li x8, 2415919034
amomin.d x13, x15, (x8)
slliw x15, x19, 29
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x14, x19
li x12, 2415919045
amomax.w x17, x18, (x12)
fmv.w.x f14, x19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f15, f14, rtz
csrrs x13, fflags, x0
fence.i
li x2, 2415919072
c.sdsp x13, 0(sp)
li x8, 2415919043
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x17, (x8)
fli.s f19, 2.0
csrrs x14, fflags, x0
c.xor x15, x15
fminm.s f19, f16, f14
csrrs x19, fflags, x0
fsgnjx.s f16, f17, f17
csrrs x18, fflags, x0
slti x14, x20, -902
fmul.s f16, f13, f13, rmm
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x16
fence.i
bclr x14, x15, x15
fltq.d x18, f17, f13
csrrs x13, fflags, x0
froundnx.s f17, f13, rtz
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x16, x18
fmul.s f18, f19, f19, rdn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x17, x15, 523
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x17
fsqrt.s f19, f13, rtz
csrrs x17, fflags, x0
min x16, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032
c.ld x13, 8(x11)
srl x19, x18, x14
slti x16, x17, 1984
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 13(x12)
fleq.s x16, f15, f13
csrrs x20, fflags, x0
li x8, 2415919046
ld x14, 5(x8)
fle.s x18, f19, f16
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 1645
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 9(x9)
fmaxm.d f20, f20, f18
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f14, f15, f14, f17, rup
csrrs x16, fflags, x0
li x9, 2415919072
c.sw x14, 0(x9)
sraw x14, x19, x14
binvi x18, x16, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
cpopw x15, x13
fnmsub.d f18, f20, f18, f13, dyn
csrrs x20, fflags, x0
li x12, 2415919036
sw x19, 5(x12)
fcvt.l.d x14, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919052
amoswap.d.aqrl x16, x19, (x12)
ori x14, x20, -1753
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x20
fltq.s x19, f15, f20
csrrs x16, fflags, x0
c.addiw x15, 9
sext.h x20, x16
c.lui x14, 0x3
fltq.d x19, f19, f17
csrrs x20, fflags, x0
fcvt.d.w f13, x20
csrrs x16, fflags, x0
srl x15, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f13, f13, f13
csrrs x18, fflags, x0
srliw x16, x18, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fnmadd.d f14, f14, f16, f17, dyn
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 52
li x2, 2415919049
c.sdsp x19, 0(sp)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x20, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 24
fleq.d x17, f14, f13
csrrs x16, fflags, x0
fmul.s f17, f14, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, 453
li x11, 2415919042
c.sw x14, 16(x11)
li x12, 2415919034
amoswap.w.rl x16, x20, (x12)
li x9, 2415919055
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x15, (x9)
sh2add.uw x14, x14, x14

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