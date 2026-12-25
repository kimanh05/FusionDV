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
li x13, 0x94aff97061046809
li x14, 0x2aaec48b556b3f9c
li x15, 0x57987cbc0a3578fc
li x16, 0x6f8f5469b2b3fec4
li x17, 0xc251cb483fb0e32
li x18, 0x2dca31e55da81902
li x19, 0xed071fde909661bb
li x20, 0x78bdf7ec5ae92d81
li x8, 0x34fbea945697f15f
fmv.d.x f13, x8
li x8, 0x208713305fdc015f
fmv.d.x f14, x8
li x8, 0xadbb342c56f54361
fmv.d.x f15, x8
li x8, 0xf3bccc77a9bf60da
fmv.d.x f16, x8
li x8, 0x8b2799990436ede3
fmv.d.x f17, x8
li x8, 0x81c0ac06220818b7
fmv.d.x f18, x8
li x8, 0x94cc679875acf48
fmv.d.x f19, x8
li x8, 0xfddc21893d6737e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbaa39dd2c33f6b9f
sd x10, 0(x9)
li x10, 0x47ee78ae157fe327
sd x10, 8(x9)
li x10, 0xb9f1ee5148596f36
sd x10, 16(x9)
li x10, 0x21cbe7a4ae367907
sd x10, 24(x9)
li x10, 0x6c4d08759a38c857
sd x10, 32(x9)
li x10, 0x6918d4c56cec637
sd x10, 40(x9)
li x10, 0xa3d05b5a8ef596f1
sd x10, 48(x9)
li x10, 0xe0ea668b919906d3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x16, x13
fleq.d x20, f17, f20
csrrs x15, fflags, x0
addi x14, x14, 1886
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
and x18, x17, x20
max x18, x20, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 484
li x10, 2415919063
c.sw x13, 4(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x19, 2
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 11(x8)
csrrs x17, fflags, x0
slliw x14, x20, 18
sext.b x14, x17
li x10, 2415919049
flw f16, 1(x10)
csrrs x18, fflags, x0
li x11, 2415919048
lhu x18, 14(x11)
sext.b x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919057
amomax.w.rl x19, x18, (x10)
xor x14, x15, x13
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 11(x8)
csrrs x18, fflags, x0
fcvt.s.w f19, x14, rdn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x20
cpop x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f13, f17, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
ctz x20, x13
fsgnjn.s f13, f17, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f18, f20, rdn
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x13, x14, 15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 4(x8)
c.nop
feq.s x15, f15, f14
csrrs x18, fflags, x0
li x12, 2415919048
amoor.w.aqrl x15, x18, (x12)
clz x18, x13
li x2, 2415919033
c.sdsp x16, 8(sp)
srl x13, x13, x15
binv x15, x14, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
fmadd.s f16, f19, f20, f19, rne
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 41
minu x15, x16, x18
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x14, x17
remuw x17, x14, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x16, 49
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x16
li x8, 2415919062
amominu.w x14, x13, (x8)
li x19, -9223372036854775807
csrrs x13, mcause, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x14
c.addi x13, 28
sltiu x19, x18, -769
li x10, 2415919060
lb x17, 4(x10)
divu x17, x16, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
or x18, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 4.0
csrrs x18, fflags, x0
fle.s x13, f14, f15
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 7(x12)
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x14
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
flt.s x14, f16, f19
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 1964
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 11
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, dyn
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -803
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x15, x20
add.uw x17, x16, x16
fcvt.l.d x19, f16, rmm
csrrs x18, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 59
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
sraiw x16, x20, 31
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f20, f17, f17, rdn
csrrs x19, fflags, x0
fnmsub.s f13, f13, f13, f18, rup
csrrs x16, fflags, x0
fmax.s f13, f19, f20
csrrs x13, fflags, x0
li x9, 2415919064
c.ld x14, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
binvi x17, x16, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x13, x13
fence.i
fcvt.d.l f17, x18, dyn
csrrs x19, fflags, x0
fmadd.s f14, f13, f13, f20, rne
csrrs x17, fflags, x0
slliw x20, x16, 1
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x16, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
ctz x13, x20
slliw x14, x17, 24
addiw x15, x18, -1004
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f14, x20, dyn
csrrs x14, fflags, x0
fence.tso
li x8, 2415919060
fsd f13, 13(x8)
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x18, 15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x14, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x13, x16
c.sub x13, x14
subw x19, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x14
sll x15, x15, x16
sh1add x14, x14, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x10, 2415919048
amominu.d.aq x14, x18, (x10)
li x10, 2415919057
sh x17, 11(x10)
srli x15, x17, 35
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 11(x9)
froundnx.d f15, f15, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x17, fflags, x0
fcvt.s.l f14, x17, dyn
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x16, x16, x17
li x2, 2415919038
c.sdsp x17, 16(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x16
fcvt.s.wu f20, x19, rne
csrrs x17, fflags, x0
lui x16, 512000
li x11, 2415919063
amomax.d x15, x20, (x11)
fmaxm.d f20, f14, f18
csrrs x13, fflags, x0
fcvt.s.d f20, f17, rne
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3371544046 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 82129587 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 39
c.subw x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x17, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x15, x18, x19
bclr x18, x13, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
fmv.x.w x13, f19
csrrs x17, fflags, x0
li x9, 2415919039
c.sw x14, 16(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x13
li x8, 2415919055
amoand.d.aqrl x17, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f14, f20, f16
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 30
li x9, 2415919040
amoand.d.aq x14, x18, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fcvt.d.w f14, x13
csrrs x20, fflags, x0
fclass.s x17, f20
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x17, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.wu f15, x18, rdn
csrrs x16, fflags, x0
c.li x15, -1
bclr x17, x13, x17
li x9, 2415919038
amoadd.w x13, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x13, x15, x18
cpop x18, x20
fleq.d x18, f18, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x19, f18
csrrs x16, fflags, x0
xori x20, x19, -814
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x10, 2415919051
c.ld x13, 8(x10)
slliw x14, x16, 22
li x11, 2415919065
amoxor.d.rl x18, x20, (x11)
fmv.x.d x16, f14
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919035
flw f14, 8(x9)
csrrs x13, fflags, x0
fcvt.wu.s x20, f18, rup
csrrs x15, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 12(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x13, x19
li x11, 2415919038
lbu x15, 1(x11)
divu x16, x16, x13
li x9, 2415919055
c.ld x14, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x17, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x18, x18, x19
remuw x13, x18, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 14(x10)
csrrs x14, fflags, x0
fmsub.d f20, f15, f14, f19, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x13, (x8)
li x9, 2415919051
ld x20, 8(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x16, x14, 1961
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
mulh x13, x16, x19
fence.i
divw x17, x20, x20
andi x16, x17, -286
li x10, 2415919070
lb x20, 13(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x15, x19, x19
li x8, 2415919049
amomin.w.aqrl x14, x14, (x8)
fence orw, iw
srlw x13, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x20, x14, x13
fsqrt.d f19, f19, dyn
csrrs x13, fflags, x0
fsgnjx.d f14, f15, f15
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x16, fflags, x0
fmax.d f16, f13, f18
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rdn
csrrs x14, fflags, x0
li x10, 2415919059
amoswap.d.aqrl x18, x17, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x17, x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
xor x19, x19, x15
slli x19, x14, 38
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rdn
csrrs x16, fflags, x0
feq.s x15, f20, f15
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 44
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f20, f20, f18, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919062
c.sw x15, 0(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x14, x13
and x14, x20, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
c.xor x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
max x13, x17, x18
cpop x16, x14
li x12, 2415919038
c.sw x15, 8(x12)
fcvt.d.w f18, x19
csrrs x19, fflags, x0
and x20, x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3913852092 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4213146788 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.and x14, x15
slliw x19, x15, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x13, 7
li x2, 2415919035
c.sdsp x13, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x14, f18
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x9, 2415919057
amoand.d.aqrl x14, x17, (x9)
remu x16, x16, x20
c.lui x15, 0x1f
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x18, x19, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, dyn
csrrs x20, fflags, x0
fence.i
li x11, 2415919066
c.sd x15, 16(x11)
fleq.s x15, f13, f16
csrrs x16, fflags, x0
sllw x18, x13, x15
fle.s x19, f17, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f18, x18, rne
csrrs x17, fflags, x0
fmin.s f13, f17, f20
csrrs x13, fflags, x0
bexti x20, x15, 50
slli.uw x19, x18, 4
fsqrt.d f19, f19, dyn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
c.addi x17, -21
fcvt.d.lu f14, x13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 10
fmul.d f20, f14, f14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x13, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x13, f18, f15
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x17
clz x19, x14
fcvt.d.l f18, x19, dyn
csrrs x17, fflags, x0
remuw x17, x18, x17
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x12)
csrrs x17, fflags, x0
c.li x20, 1
fmv.x.d x19, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x20, x18, (x10)
fclass.s x16, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x17, f18, f14
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x14
fence.tso
fcvt.d.lu f17, x16, rdn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x20, x13, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x20, (x9)
fcvt.l.s x13, f13, rne
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x15, (x8)
fsgnjn.d f13, f16, f19
csrrs x20, fflags, x0
bset x15, x14, x15
fsgnjn.d f18, f13, f16
csrrs x14, fflags, x0
or x19, x13, x18
fence.i
c.addw x15, x13
fmv.w.x f17, x20
csrrs x13, fflags, x0
mulhu x15, x20, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x19, x18, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rne
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x14, 1299
fleq.s x19, f16, f20
csrrs x20, fflags, x0
li x2, 2415919069
c.sdsp x20, 16(sp)
addi x16, x13, 1995
minu x14, x17, x17
srai x15, x17, 10
fleq.s x13, f14, f20
csrrs x19, fflags, x0
xor x15, x17, x14
flt.s x13, f20, f20
csrrs x18, fflags, x0
li x2, 2415919064
c.lwsp x16, 4(sp)
sh3add x17, x16, x14
andi x19, x14, 1136
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 3(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rdn
csrrs x15, fflags, x0
fcvt.l.s x16, f13, rmm
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 9
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x16, f15, f15
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x16, x17, 24
sll x14, x15, x19
orc.b x17, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x13, (x9)
lui x14, 1015808
fli.s f16, 8.0
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x19, fflags, x0
li x9, 2415919039
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x16, (x9)
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
max x13, x17, x19
li x12, 2415919041
c.sd x15, 8(x12)
lui x20, 184320
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x15, x13
divu x17, x20, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x15, x15, (x12)
fence.i
c.srai x14, 37
fsgnjn.d f14, f20, f20
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x20
fltq.s x18, f15, f14
csrrs x14, fflags, x0
andi x20, x19, -1093
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x14
c.andi x15, 4
c.addi x13, -20
fsqrt.s f20, f20, dyn
csrrs x14, fflags, x0
li x12, 2415919040
amominu.d.aqrl x14, x16, (x12)
sraiw x15, x15, 24
fcvt.s.lu f17, x15, rdn
csrrs x20, fflags, x0
feq.s x15, f17, f14
csrrs x17, fflags, x0
li x10, 2415919062
c.sw x14, 4(x10)
mul x15, x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
or x14, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4518567911052156170 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -9042018187390099444 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x15
fclass.s x13, f20
csrrs x19, fflags, x0
fence.i
sltu x19, x18, x15
lui x16, 999424
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x17, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x19, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x19, (x10)
froundnx.s f16, f14, rdn
csrrs x14, fflags, x0
fcvt.lu.s x14, f18, rdn
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
fleq.d x14, f18, f20
csrrs x18, fflags, x0
fmax.d f19, f14, f19
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x17
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 1(x12)
csrrs x14, fflags, x0
fdiv.d f17, f18, f17, rmm
csrrs x13, fflags, x0
li x11, 2415919037
ld x19, 11(x11)
li x10, 2415919062
amoand.d.rl x19, x16, (x10)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x14, 15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x14, (x11)
li x8, 2415919069
amomin.w.aq x15, x20, (x8)
fcvt.s.lu f15, x13, dyn
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
fence r, io
li x8, 2415919068
amoand.w.rl x16, x13, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 8(x8)
csrrs x20, fflags, x0
li x10, 2415919071
amomax.w.aq x14, x16, (x10)
c.lui x16, 0xfffe0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919065
amoxor.w.aqrl x16, x13, (x12)
fcvt.s.d f17, f20, rdn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x20, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rtz
csrrs x17, fflags, x0
li x11, 2415919062
c.sw x15, 4(x11)
li x11, 2415919041
amoand.w.rl x14, x17, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fence.i
sh2add x19, x13, x16
add x17, x16, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rne
csrrs x15, fflags, x0
fence.i
fcvt.d.w f15, x17
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rtz
csrrs x17, fflags, x0
c.sub x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x18, x19
fcvt.w.d x13, f18, rup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x19
c.subw x15, x14
li x10, 2415919053
c.ld x13, 0(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x14, (x12)
srlw x18, x13, x15
subw x19, x16, x14
mulh x18, x19, x15
fsgnj.s f13, f20, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x16, (x9)
c.addw x15, x14
addw x18, x19, x19
mulhsu x13, x20, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fcvt.w.s x19, f17, dyn
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
fnmadd.d f13, f18, f17, f19, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x18, x16, 9
fcvt.w.s x13, f14, rmm
csrrs x14, fflags, x0
li x12, 2415919059
amoand.d.aqrl x20, x16, (x12)
flt.s x15, f19, f18
csrrs x13, fflags, x0
li x12, 2415919038
amoxor.d.rl x17, x19, (x12)
remuw x20, x15, x16
li x12, 2415919053
sw x13, 1(x12)
fcvt.l.d x16, f19, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.b x19, x18
li x12, 2415919053
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x14, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
fence i, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
fcvt.l.s x19, f14, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
bclri x15, x13, 15
fmv.d.x f13, x18
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x17, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x18
li x15, 4191489778136284245
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x15
li x8, 2415919039
amomaxu.w x17, x16, (x8)
li x12, 2415919057
amoor.w.aq x20, x19, (x12)
li x10, 2415919061
fld f20, 8(x10)
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x13, x20, (x9)
fsub.s f16, f19, f16, rtz
csrrs x18, fflags, x0
c.mv x15, x18
c.subw x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x14, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rmm
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x19
slli x18, x19, 57
li x18, 1124800856
csrrc x19, dcsr, x18
fence.i
ctz x17, x18
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x17, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 3
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x16, f16, rtz
csrrs x19, fflags, x0
clz x20, x13
froundnx.d f17, f16, dyn
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 12
xor x13, x14, x17
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 10(x10)
addw x14, x17, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x13, x19
fcvt.wu.s x16, f17, rmm
csrrs x17, fflags, x0
slt x19, x19, x13
fnmsub.d f16, f13, f20, f20, rup
csrrs x16, fflags, x0
max x18, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x16
binv x14, x16, x19
fminm.s f15, f15, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.d x19, f19, dyn
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x9, 2415919051
amominu.w.aqrl x20, x18, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
sh3add.uw x18, x13, x14
addiw x20, x17, -619
c.or x15, x15
csrrci x17, frm, 11
li x9, 2415919036
amoadd.d.aq x16, x14, (x9)
li x8, 2415919053
amomin.w.rl x19, x16, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x20, x17, x18
add.uw x13, x19, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 1(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x18, x20, (x9)
fence.i
li x12, 2415919049
c.lw x15, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919046
amominu.d.aq x19, x17, (x11)
li x10, 2415919038
amomax.w.aq x20, x16, (x10)
flt.s x20, f20, f19
csrrs x20, fflags, x0
fence.i
froundnx.s f19, f17, dyn
csrrs x15, fflags, x0
fence.tso
fclass.d x16, f18
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x17, x19, -57
fcvt.d.l f15, x14, rdn
csrrs x16, fflags, x0
cpopw x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
srlw x19, x16, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x17
li x12, 2415919067
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x14, (x12)
fmaxm.s f20, f16, f18
csrrs x17, fflags, x0
addi x16, x17, 1540
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x19
li x11, 2415919049
sw x20, 16(x11)
fcvt.l.d x16, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x20
cpop x20, x16
c.nop
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x18, (x9)
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x19, x17
fsgnjx.d f13, f15, f17
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 9(x10)
csrrs x18, fflags, x0
fmadd.d f20, f15, f13, f20, rup
csrrs x20, fflags, x0
srli x13, x17, 29
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x14, (x12)
fminm.d f15, f18, f13
csrrs x19, fflags, x0
fltq.s x17, f15, f18
csrrs x19, fflags, x0
fcvt.w.s x13, f13, rmm
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 11(x10)
li x8, 2415919058
lhu x15, 0(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x18
fmaxm.d f20, f15, f13
csrrs x13, fflags, x0
li x12, 2415919058
amoor.d.aqrl x13, x17, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x19, x13, x15
li x11, 2415919049
amoand.w x14, x16, (x11)
slti x14, x20, -1770
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x14
li x11, 2415919072
sb x17, 12(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x13, 1948
fence iow, ow
slli.uw x13, x16, 31
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f14, f18, f15, rup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x14
li x2, 2415919070
c.lwsp x13, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x14, f13
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
fclass.d x13, f16
csrrs x15, fflags, x0
bseti x20, x13, 11
c.add x17, x18
sh3add.uw x19, x20, x19
li x10, 2415919057
amomax.d x16, x16, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x15
lui x17, 954368
fmul.s f14, f18, f17, rmm
csrrs x13, fflags, x0
fmul.d f19, f14, f13, rtz
csrrs x14, fflags, x0
fsqrt.s f17, f14, rtz
csrrs x15, fflags, x0
fminm.d f18, f19, f19
csrrs x16, fflags, x0
binvi x18, x13, 62
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add.uw x16, x19, x20
fmadd.d f16, f17, f17, f18, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6520206454426273861 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5656301284748814371 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x19, f20, f17
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x16, x20
fmax.s f15, f14, f18
csrrs x13, fflags, x0
li x8, 2415919032
c.sw x15, 8(x8)
fcvtmod.w.d x14, f14, rtz
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -27
fcvt.d.w f19, x14
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x18, (x8)
fence.i
fcvt.wu.d x17, f15, rup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.mv x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x14, x18, x18
sraiw x13, x17, 15
c.srli x14, 3
max x18, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f13, f19, f20, f18, dyn
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x8)
fmax.d f13, f18, f18
csrrs x16, fflags, x0
froundnx.d f19, f16, dyn
csrrs x18, fflags, x0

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