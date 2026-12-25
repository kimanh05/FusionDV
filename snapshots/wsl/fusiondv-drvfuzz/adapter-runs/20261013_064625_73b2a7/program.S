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
li x13, 0xd64a62bd367f3050
li x14, 0x8f1c877d18a926ff
li x15, 0xdf2d0206897a8899
li x16, 0x119fae368dc1562c
li x17, 0xfb9780ab69733680
li x18, 0x61cad79de4f7c7f4
li x19, 0xecb20d59debe5a3a
li x20, 0x757f8feec683e45f
li x8, 0x93f77adfc89c12bd
fmv.d.x f13, x8
li x8, 0xd97df3bdbce7f846
fmv.d.x f14, x8
li x8, 0x8264d4d22a32362b
fmv.d.x f15, x8
li x8, 0x43014673d4e69822
fmv.d.x f16, x8
li x8, 0x49b8d0ca90c1e620
fmv.d.x f17, x8
li x8, 0x34ceebf2de4db4ca
fmv.d.x f18, x8
li x8, 0x7a8e9fe65b9a0faa
fmv.d.x f19, x8
li x8, 0xa52c33ed96fb2015
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfd09dfb484bbd1d1
sd x10, 0(x9)
li x10, 0xe74e234cfebc5252
sd x10, 8(x9)
li x10, 0xa302f124d302c27a
sd x10, 16(x9)
li x10, 0x773d9aecbab60261
sd x10, 24(x9)
li x10, 0x8c1a53b08258c0a
sd x10, 32(x9)
li x10, 0xe9751a257341d9ac
sd x10, 40(x9)
li x10, 0x890fb257dcb1857b
sd x10, 48(x9)
li x10, 0xd99eadc364d75ccf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x14, x15, x16
c.or x14, x14
li x11, 2415919066
li x15, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x16, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x16, -332
fclass.d x20, f20
csrrs x17, fflags, x0
sext.b x18, x17
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 4(x9)
bset x14, x19, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 0.375
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x15
divuw x15, x15, x14
li x12, 2415919050
lb x20, 6(x12)
fminm.d f13, f18, f16
csrrs x20, fflags, x0
fmadd.d f15, f16, f17, f17, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x20
fround.d f17, f16, rup
csrrs x17, fflags, x0
fround.s f20, f18, rdn
csrrs x17, fflags, x0
clzw x16, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x13
li x11, 2415919037
amominu.d x13, x18, (x11)
li x9, 2415919057
fsw f18, 5(x9)
csrrs x20, fflags, x0
li x12, 2415919039
li x17, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x13, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x13
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 11(x12)
feq.s x13, f14, f14
csrrs x17, fflags, x0
fcvt.s.w f19, x14, rup
csrrs x15, fflags, x0
li x8, 2415919064
lh x19, 16(x8)
slliw x18, x16, 14
srliw x19, x17, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919070
amomax.w.aqrl x15, x17, (x8)
fnmsub.s f14, f14, f13, f14, rtz
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x17, x13
fcvt.l.d x13, f16, rdn
csrrs x16, fflags, x0
rem x18, x13, x20
li x10, 2415919069
lw x17, 7(x10)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x11)
addiw x20, x14, -159
sltu x20, x20, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x13, -1818
li x8, 2415919064
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x14, (x8)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 8(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x13, fflags, x0
fence.tso
fmv.d.x f18, x14
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x14
bclri x18, x16, 2
fence.i
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x16, x13, -21
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x16
csrrwi x17, mscratch, 26
xor x19, x18, x20
li x11, 2415919053
amoor.d.aqrl x18, x17, (x11)
fence.i
fcvt.wu.d x14, f15, rtz
csrrs x16, fflags, x0
fence.i
c.and x13, x15
bclri x15, x14, 18
fmaxm.d f16, f18, f15
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.s.lu f17, x14, rmm
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 31
fminm.d f19, f19, f20
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rne
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x14, x19
remw x20, x17, x14
remuw x19, x16, x14
li x2, 2415919037
c.ldsp x16, 16(sp)
slt x18, x18, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x18, (x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x13, f14, f14
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x16, 16
fence.i
slli x16, x20, 41
fmsub.s f18, f18, f13, f19, rne
csrrs x17, fflags, x0
fli.d f13, 2.0
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 15
fcvt.d.l f19, x18, rtz
csrrs x18, fflags, x0
li x11, 2415919058
flw f15, 0(x11)
csrrs x14, fflags, x0
slt x19, x18, x16
fcvt.d.wu f18, x15
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x16, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x16, x19, x16
li x10, 2415919065
lhu x18, 5(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1839
fltq.d x17, f14, f15
csrrs x19, fflags, x0
li x12, 2415919053
c.sw x13, 8(x12)
li x12, 2415919051
c.sd x15, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
xor x13, x15, x16
fnmadd.d f15, f15, f13, f20, rtz
csrrs x13, fflags, x0
addiw x14, x19, -998
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f20, f15, f19, f14, rmm
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919071
lb x13, 14(x9)
fence ir, i
c.sub x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x14, x14
fround.d f13, f14, rmm
csrrs x19, fflags, x0
li x12, 2415919042
lh x13, 13(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x20
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x17, x20
li x2, 2415919039
c.swsp x13, 4(sp)
clzw x17, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 20
slli x13, x15, 62
fcvt.w.s x17, f14, rtz
csrrs x14, fflags, x0
fcvt.s.l f15, x19, rne
csrrs x20, fflags, x0
fcvt.w.s x15, f16, rdn
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x13, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x18
clzw x18, x16
li x10, 2415919036
amomin.d.rl x17, x15, (x10)
li x9, 2415919051
amoswap.w.aqrl x14, x17, (x9)
fcvt.lu.d x14, f15, dyn
csrrs x17, fflags, x0
li x19, -3070169763722682193
csrrw x13, mtval, x19
fsub.d f20, f15, f16, rtz
csrrs x19, fflags, x0
divw x13, x19, x14
flt.s x17, f13, f14
csrrs x15, fflags, x0
min x16, x15, x15
li x8, 2415919072
li x16, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x13, (x8)
fcvt.d.wu f18, x17
csrrs x19, fflags, x0
c.nop
fsgnjn.d f14, f19, f13
csrrs x13, fflags, x0
c.and x14, x13
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x14, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 44
fcvt.lu.d x14, f13, rup
csrrs x20, fflags, x0
li x12, 2415919049
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x13, (x12)
li x12, 2415919064
fsd f16, 3(x12)
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 12(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x18
slli.uw x20, x15, 20
li x11, 2415919038
lhu x14, 12(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x17, fflags, x0
bext x20, x17, x20
c.subw x15, x15
fli.d f19, 1.0
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 8
fmaxm.s f17, f20, f20
csrrs x18, fflags, x0
sh3add x18, x17, x20
fcvt.lu.d x20, f17, rup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x12, 2415919067
lw x17, 4(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x16, x15
li x11, 2415919067
sw x15, 16(x11)
fsgnjx.s f15, f19, f16
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f15, f19, f14, rne
csrrs x15, fflags, x0
li x10, 2415919067
amomaxu.w.rl x17, x13, (x10)
fclass.d x14, f15
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 14(x8)
fcvt.l.d x14, f15, rne
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fmsub.s f20, f17, f17, f16, dyn
csrrs x13, fflags, x0
li x8, 2415919056
amoadd.d x18, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919036
fsw f14, 5(x8)
csrrs x18, fflags, x0
fadd.s f18, f17, f16, dyn
csrrs x16, fflags, x0
c.ebreak
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x13
mulhu x13, x18, x19
fcvt.lu.d x17, f13, dyn
csrrs x14, fflags, x0
c.srli x13, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x17
fcvt.d.wu f19, x13
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
li x9, 2415919060
sw x17, 2(x9)
fence iow, ior
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x17, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x19, x17, 572
fli.s f17, 1.75
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f16, f16, f14, rtz
csrrs x13, fflags, x0
li x10, 2415919056
amoxor.w.rl x14, x16, (x10)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x9)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x13, (x10)
flt.d x19, f15, f18
csrrs x15, fflags, x0
fcvt.lu.s x17, f19, dyn
csrrs x14, fflags, x0
li x12, 2415919044
lwu x14, 11(x12)
li x9, 2415919058
lw x20, 2(x9)
minu x20, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f15, 8.0
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x18
fround.s f19, f19, rmm
csrrs x18, fflags, x0
fclass.s x17, f13
csrrs x17, fflags, x0
fcvt.s.l f20, x17, rdn
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x19
fmaxm.d f19, f16, f19
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x17, -929
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x15, x18
add x18, x18, x14
fmaxm.s f16, f20, f19
csrrs x20, fflags, x0
fmax.s f15, f20, f20
csrrs x17, fflags, x0
mul x14, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 0(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x14
fclass.d x20, f19
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x20
fcvt.wu.d x13, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 13(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x20, x13, 1003
fleq.d x15, f13, f17
csrrs x16, fflags, x0
li x11, 2415919037
amomax.d x20, x18, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x19, fflags, x0
li x10, 2415919051
amomin.w.rl x14, x15, (x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919054
fsd f19, 9(x12)
csrrs x20, fflags, x0
fmax.s f16, f19, f15
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 44
fcvt.lu.d x19, f17, rdn
csrrs x18, fflags, x0
li x12, 2415919058
amoand.w.aq x20, x14, (x12)
fsqrt.d f16, f19, dyn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x13, x14
fmin.s f18, f15, f20
csrrs x15, fflags, x0
c.lui x14, 0x1b
feq.s x15, f19, f18
csrrs x18, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x12)
csrrs x20, fflags, x0
fence.i
c.addi16sp sp, 16
sll x20, x14, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, rup
csrrs x13, fflags, x0
slli.uw x17, x20, 24
li x2, 2415919044
c.sdsp x19, 16(sp)
xori x19, x17, 1403
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x13, fflags, x0
feq.d x19, f13, f17
csrrs x13, fflags, x0
sra x13, x15, x15
fleq.d x16, f20, f17
csrrs x13, fflags, x0
li x12, 2415919072
amoswap.w.aqrl x16, x20, (x12)
fsgnjn.s f13, f18, f18
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x13
c.li x13, -5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919054
lhu x20, 2(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x18, fflags, x0
lui x15, 454656
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f15, f18
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x18, x20
csrrci x18, dcsr, 2
fround.d f19, f15, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x14, x14, x13
c.slli x14, 51
addiw x20, x13, -1097
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x13
sllw x20, x19, x13
srli x17, x18, 45
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 327603257 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1930268676 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
bexti x14, x15, 47
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 41
c.ebreak
sra x13, x15, x16
li x9, 2415919045
amoxor.w.aqrl x20, x16, (x9)
mulh x19, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x15, x13
divw x16, x13, x13
mulh x15, x16, x20
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 10(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x18, fflags, x0
fmadd.s f16, f17, f20, f17, rup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 21
fence.i
c.ebreak
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 15(x9)
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
lui x18, 1044480
sra x13, x16, x17
ctzw x14, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x13, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fsgnjn.s f15, f20, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919065
amoand.w.aq x13, x15, (x8)
fcvt.s.l f15, x16, rup
csrrs x13, fflags, x0
li x15, 5261416485400532565
csrrs x20, dscratch1, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -1210
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
clzw x14, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x19, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 19
zext.h x16, x13
sraiw x17, x18, 3
fsgnj.d f20, f20, f13
csrrs x13, fflags, x0
fence.i
fmul.s f16, f18, f20, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add x19, x15, x15
mul x15, x13, x15
fcvt.d.lu f19, x16, rup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 1(x10)
csrrs x13, fflags, x0
fcvt.wu.d x20, f14, rup
csrrs x20, fflags, x0
fltq.d x19, f14, f18
csrrs x18, fflags, x0
li x10, 2415919035
amoand.w x19, x14, (x10)
li x8, 2415919055
lb x17, 7(x8)
sh3add.uw x18, x19, x17
fsgnjx.s f20, f19, f16
csrrs x14, fflags, x0
li x11, 2415919044
amoswap.d.rl x14, x20, (x11)
maxu x13, x14, x13
sh2add.uw x19, x20, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x19
addw x15, x16, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -320
sltiu x15, x18, -1276
bext x19, x14, x13
li x9, 2415919050
li x14, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x18, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x16, x20
remw x14, x17, x16
ctz x18, x13
fdiv.s f15, f20, f18, rmm
csrrs x15, fflags, x0
max x17, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 22
minu x17, x13, x14
fcvt.d.lu f16, x19, rmm
csrrs x20, fflags, x0
fsqrt.d f18, f15, rtz
csrrs x14, fflags, x0
fminm.s f17, f14, f17
csrrs x19, fflags, x0
clzw x17, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
add x19, x16, x19
csrrwi x16, mtval2, 31
subw x13, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
bseti x17, x18, 19
li x12, 2415919065
amomin.d.aqrl x16, x19, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x18, x20, 1127
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x15, f20, rmm
csrrs x19, fflags, x0
fence.tso
fli.s f16, 0x1.0p-16
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x17, (x8)
fcvt.s.w f16, x16, rdn
csrrs x16, fflags, x0
zext.h x13, x14
fmin.s f18, f15, f18
csrrs x17, fflags, x0
fround.s f14, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x17, f17, rtz
csrrs x16, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 4(x11)
fcvt.wu.s x13, f15, rdn
csrrs x13, fflags, x0
li x9, 2415919043
amoor.d.aqrl x14, x18, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x19
maxu x13, x17, x19
fence.i
min x18, x15, x20
fltq.d x17, f14, f15
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 24
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x18, (x9)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 10(x9)
srliw x20, x14, 10
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1332750002038260242 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 429073226009695397 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
minu x14, x18, x13
fsqrt.s f16, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919065
lhu x16, 0(x10)
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
fmaxm.s f18, f16, f17
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 16
csrrc x16, mcause, x19
c.srai x14, 9
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x18
c.add x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x13, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 610746853 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3224170638 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x12, 2415919043
amomax.w.aqrl x18, x13, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x14, (x12)
srl x17, x18, x19
fmaxm.s f14, f19, f19
csrrs x16, fflags, x0
add x14, x14, x15
fsgnjx.d f16, f20, f16
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x19
li x9, 2415919058
flw f13, 8(x9)
csrrs x13, fflags, x0
fcvt.d.l f19, x14, dyn
csrrs x13, fflags, x0
fnmadd.s f14, f20, f14, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919034
amoor.d.aq x19, x18, (x12)
flt.d x19, f18, f14
csrrs x16, fflags, x0
li x8, 2415919041
c.ld x13, 8(x8)
c.lui x15, 0x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x18, x19
fence.i
li x8, 2415919050
amoxor.d.aqrl x18, x14, (x8)
fleq.d x14, f18, f16
csrrs x16, fflags, x0
fclass.d x15, f15
csrrs x14, fflags, x0
orc.b x18, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x13, x13
divu x18, x16, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x15, fflags, x0
li x8, 2415919071
amomin.w x14, x17, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x19
clzw x18, x18
sraw x16, x19, x19
addiw x15, x14, 729
fmv.w.x f14, x15
csrrs x20, fflags, x0
fence.i
divu x14, x13, x16
ctz x14, x16
fence rw, w
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x12)
fcvt.lu.s x13, f17, rdn
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x15
li x11, 2415919051
fsd f15, 9(x11)
csrrs x15, fflags, x0
li x8, 2415919032
amoor.d.aqrl x20, x15, (x8)
c.li x13, -23
fmul.s f18, f20, f18, rne
csrrs x17, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
remw x17, x20, x15
li x12, 2415919043
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x17, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x16
fmul.s f18, f13, f13, dyn
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x14
c.addw x13, x13
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x19
fnmadd.s f13, f14, f16, f19, rmm
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
fcvt.s.l f19, x19, rmm
csrrs x18, fflags, x0
slti x20, x13, 781
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x19, x16, 465
subw x14, x16, x19
bset x15, x19, x16
remw x14, x13, x19
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 9(x10)
li x9, 2415919048
amomaxu.w.aq x13, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 85
csrrc x17, fcsr, x16
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
fmadd.d f13, f18, f19, f19, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -1283
slli.uw x14, x14, 30
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x8)
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 12
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, min
csrrs x19, fflags, x0
li x14, -5554974190975534695
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
fsgnjx.d f20, f16, f16
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 1
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
slti x14, x13, -686
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919045
c.sw x14, 12(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x15
li x11, 2415919056
amominu.w.rl x18, x16, (x11)
li x10, 2415919072
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x10)
fence w, o
sext.h x15, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x13, (x12)
fcvt.s.lu f19, x20, rdn
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
sh3add x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f16, x16, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x20, -2023
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x13
fsub.s f16, f16, f16, rne
csrrs x13, fflags, x0
fltq.d x16, f14, f15
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x18, x14
feq.s x14, f13, f13
csrrs x19, fflags, x0
li x10, 2415919067
amoxor.w.aqrl x20, x18, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 16
bclri x13, x13, 60
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
fcvt.l.d x15, f15, dyn
csrrs x16, fflags, x0
feq.s x20, f16, f14
csrrs x13, fflags, x0
fmin.s f16, f17, f20
csrrs x20, fflags, x0
orc.b x15, x13
fsgnj.d f13, f20, f18
csrrs x16, fflags, x0
fnmadd.s f13, f16, f15, f14, rup
csrrs x17, fflags, x0
fcvt.lu.d x20, f17, rdn
csrrs x17, fflags, x0
li x8, 2415919045
amoadd.d.aqrl x16, x14, (x8)
flt.s x20, f18, f16
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919040
amomaxu.w x13, x13, (x11)
li x8, 2415919068
amominu.d x17, x15, (x8)
sh2add x14, x17, x20
csrrsi x13, time, 29
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x15, 532
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
fclass.d x20, f17
csrrs x14, fflags, x0
srai x18, x19, 51
fli.s f18, 0.75
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
fmadd.s f16, f20, f20, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x14, x19
li x12, 2415919061
fld f16, 10(x12)
csrrs x16, fflags, x0
fmv.d.x f17, x19
csrrs x15, fflags, x0
fleq.d x18, f14, f20
csrrs x16, fflags, x0
fmin.d f14, f19, f15
csrrs x17, fflags, x0
li x12, 2415919035
amomax.w.aqrl x14, x18, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 4
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x15
li x2, 2415919040
c.ldsp x13, 8(sp)
fmv.d.x f13, x14
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x2, 2415919051
c.sdsp x17, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 6(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, 22
fminm.s f16, f20, f14
csrrs x17, fflags, x0
binvi x17, x16, 17
fmax.s f15, f16, f14
csrrs x14, fflags, x0
xori x19, x15, 62
remuw x19, x17, x16
fsgnjn.d f15, f18, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 12(x9)
sra x18, x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
c.add x18, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919039
c.sd x13, 8(x10)
divuw x15, x13, x18
li x8, 2415919059
lbu x16, 2(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 686
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 25
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x15, (x8)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x9)
froundnx.d f13, f17, dyn
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
subw x16, x16, x13
fdiv.s f18, f17, f16, rdn
csrrs x17, fflags, x0
fmaxm.s f14, f13, f19
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
fsgnjx.d f16, f19, f14
csrrs x18, fflags, x0
fcvt.s.l f20, x20, rdn
csrrs x17, fflags, x0
fnmadd.d f13, f20, f20, f17, dyn
csrrs x13, fflags, x0
min x17, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x16, -867
c.mv x19, x14
li x10, 2415919042
ld x13, 11(x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x8)
flt.d x15, f16, f19
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x14, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x15, x18
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x17, x19
fence iow, w
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x17, x20
li x20, -7399084812872255713
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x20
fence.i
divw x17, x17, x14
li x10, 2415919068
lwu x16, 15(x10)
minu x20, x16, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
bseti x17, x16, 47
lui x19, 716800
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 3(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x16, 11
ori x14, x15, -50
bset x16, x17, x19
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x9)
fcvt.s.wu f15, x20, rup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
fcvt.s.d f15, f19, rtz
csrrs x17, fflags, x0
li x8, 2415919046
ld x19, 4(x8)
ori x17, x19, 924
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x13, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, dyn
csrrs x18, fflags, x0
clzw x14, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
bclr x13, x20, x19
fminm.s f18, f16, f19
csrrs x18, fflags, x0
fdiv.d f17, f16, f17, rdn
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x16, x17, 35
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16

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