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
li x13, 0xb0761e4e6f39218c
li x14, 0xa94f173d60e7c59e
li x15, 0x5ee380013b4370a5
li x16, 0x4fba64e72e4af900
li x17, 0xdb5d8a5e1faff976
li x18, 0x864f4b41373b5b7d
li x19, 0x23c6840e9aebd5b5
li x20, 0x400af438be6d5925
li x8, 0xe8e3cf270c9084b7
fmv.d.x f13, x8
li x8, 0xe0c6f42862550c74
fmv.d.x f14, x8
li x8, 0x963c257ef7a57938
fmv.d.x f15, x8
li x8, 0x4d9a2ffe516c68b8
fmv.d.x f16, x8
li x8, 0x657c121b0cc4acde
fmv.d.x f17, x8
li x8, 0xd016132b4a2a668
fmv.d.x f18, x8
li x8, 0x69370599910319b
fmv.d.x f19, x8
li x8, 0x53f88622473e0421
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcefa416a484fbb14
sd x10, 0(x9)
li x10, 0xbe546489a1efc985
sd x10, 8(x9)
li x10, 0x810c3b344468923b
sd x10, 16(x9)
li x10, 0x5a1647d1de8843f5
sd x10, 24(x9)
li x10, 0x4faba1939e729ba3
sd x10, 32(x9)
li x10, 0x8c601ea9e0ce3dbb
sd x10, 40(x9)
li x10, 0xc82af4f333f5d747
sd x10, 48(x9)
li x10, 0x282e46c32a3bd6c1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x17, 913408
fence iorw, orw
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 11
fnmadd.s f14, f15, f15, f18, rmm
csrrs x14, fflags, x0
fleq.s x13, f19, f13
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x20, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x20, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 59
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x19
li x12, 2415919055
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x16, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x17
fmadd.d f13, f19, f15, f15, rtz
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x14, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 16(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x19, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rdn
csrrs x13, fflags, x0
fli.s f15, 0.25
csrrs x15, fflags, x0
c.li x16, 24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x17, 2555645020834216468
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -1898
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 26
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 3(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2393457522 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 168630274 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
fmaxm.s f14, f19, f14
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x10)
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f17, f17, f17, f16, rdn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x13, x18, -1072
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 5(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x19
fsgnj.s f14, f13, f13
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x15
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 3(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x19, x13, 13
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x12)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 9(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 3
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x19, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x16, x14
fli.s f15, 65536.0
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x15, 27
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x13, 1341
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x18, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f18, f19, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
min x14, x17, x14
fminm.s f16, f15, f19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x19, x15, 45
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
min x16, x17, x19
fsgnj.d f13, f18, f18
csrrs x16, fflags, x0
fence.tso
c.lui x17, 0xfffe7
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x15, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x18, x17
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x20, -1931
li x9, 2415919045
li x20, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x12, 2415919049
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
fence.i
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 13(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 42
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x20, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
li x8, 2415919058
li x20, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x19, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x15, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x19, f13, f19
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x15, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 23
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1569436167 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1643823403 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x17
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 12(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x13, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x19, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x16, x16
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rmm
csrrs x18, fflags, x0
fminm.s f20, f14, f20
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x14
fmaxm.s f15, f20, f15
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x14, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x20, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x17
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 465149055546588505 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x15, x19, x17
fltq.d x19, f13, f16
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
fmul.s f14, f15, f15, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x20, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x19, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x13, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x17, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x18
fence or, i
fli.s f15, 0.375
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rtz
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 6(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x13, x14, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x17, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x15, 18
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 47
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x17, x16, 57
fadd.s f15, f16, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x14, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x18, x17
fli.d f14, nan
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
csrrsi x14, frm, 14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 7(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 37
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f19, f20, f20, dyn
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x19
csrrsi x19, mtval2, 15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
fence rw, irw
fleq.d x17, f14, f15
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x14, x17, 268
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f14, f18, f14
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x18, x13, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x19, 820
fence.i
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x8)
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x9)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 14(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3296975909996264347 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1970766114964755587 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x19, 0x9
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x16, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -31
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x14, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x19, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x13, x13
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 12(x9)
li x8, 2415919061
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, min
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x14, f18, f18
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 49
li x19, -6268546937767223097
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, instret, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x13, -931
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f16, f20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f15, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 28
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x17, (x9)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x15, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x15, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f20, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1532599033399058688 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x14, fflags, x0
fsgnjx.d f17, f18, f18
csrrs x17, fflags, x0
li x10, 2415919057
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 56
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rtz
csrrs x19, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 6(x10)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 5(x10)
fmaxm.s f16, f17, f19
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x18, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
min x17, x14, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x15
fsgnjn.s f14, f19, f19
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x15, x18
fleq.s x18, f20, f15
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x16
fli.d f14, 16.0
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2344061660622377305 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x19, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 15(x9)
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, dyn
csrrs x14, fflags, x0
fli.s f19, inf
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 241
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f14, f14, f14, f20, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x16, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x19, 228
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x15
fminm.d f19, f18, f13
csrrs x16, fflags, x0
fmaxm.s f17, f19, f14
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 5(x9)
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x18, (x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x14, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x17, x16, -658
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x14, x16, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 52
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x16, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919039
li x16, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x13, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x17, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x16, x20, x20
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 15(x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f14, nan
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x18, (x9)
fleq.d x20, f19, f17
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rne
csrrs x13, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x19, 29
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x20, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x15, x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x14, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x17, x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rtz
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
fmaxm.s f13, f19, f20
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x14, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x16
li x10, 2415919057
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x20, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x20
flt.d x19, f18, f18
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 10(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x17, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1885
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x13, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x19, x17, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x20, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fltq.d x18, f14, f18
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x18, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x18, x16
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x13, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f18, f15, f15
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x19, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x14, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rdn
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x14, x14, x14
fltq.d x16, f20, f13
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x15, x19, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 25
fltq.s x13, f13, f16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x19, 0xffff7
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x17
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 7(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, 6
fminm.s f13, f19, f16
csrrs x19, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 14(x8)
csrrs x13, fflags, x0
c.nop
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919039
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x15, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -23
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x12)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 4(x12)
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 3(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f20, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x20
fli.s f17, 0.875
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f13, f15, f15, rdn
csrrs x15, fflags, x0
fminm.d f16, f20, f15
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x18, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 63
fmsub.d f16, f13, f13, f16, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x15
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
fsub.d f13, f20, f20, dyn
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 27
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x20, x14, x14
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 14(x11)
li x11, 2415919049
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x19, x14, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 39
fsgnjn.d f20, f20, f20
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 31
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x17, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
min x13, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x11)
fence.i
li x11, 2415919063
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919036
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rne
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x16, x13, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x18, -1715
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x18, (x9)
fli.s f19, 0.375
csrrs x13, fflags, x0
fleq.d x14, f20, f17
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x13, x18, x18
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 56
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 8(x11)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 50
li x9, 2415919055
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x18
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 11
lui x13, 274432
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x18, 942080
li x8, 2415919040
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x20, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x17, x14, -2021
fence.i
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence iorw, io
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x18, instret, 13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 0(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 1400
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x15, -774
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x20, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 30
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x8)
fltq.s x16, f15, f17
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x20, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x13, x18
csrrsi x19, dpc, 25
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 48
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x19, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x16
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x20, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 2(x11)
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x15
csrrwi x18, dcsr, 28
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x18, 1674
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x17, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 22
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x16, x15, -1454
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x17, (x8)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x11)
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x13, (x8)
fmin.d f17, f17, f17
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x16
lui x15, 671744
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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