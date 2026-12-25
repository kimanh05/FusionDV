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
li x13, 0x5d1f065bba7d72f5
li x14, 0x78adddceb48f3452
li x15, 0xb946361ea5842ee3
li x16, 0xe995d1820dd977c4
li x17, 0x4f85fe7c1e8c7eeb
li x18, 0x49b0860ff932bc03
li x19, 0x7b388fffadeab394
li x20, 0xf66df73416b84fdb
li x8, 0xfbb9ae5277df39f4
fmv.d.x f13, x8
li x8, 0x2fbd9c83a299051a
fmv.d.x f14, x8
li x8, 0xe5072676efe55311
fmv.d.x f15, x8
li x8, 0x2b3bae25a632996d
fmv.d.x f16, x8
li x8, 0x54aa377a58a1a73b
fmv.d.x f17, x8
li x8, 0x31db84b0952a5114
fmv.d.x f18, x8
li x8, 0x3a6ae86c135c6f64
fmv.d.x f19, x8
li x8, 0xcbfac3e670368686
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x64bc9c2735d55f20
sd x10, 0(x9)
li x10, 0x5705dd969b532d5a
sd x10, 8(x9)
li x10, 0x97815adc8fc59551
sd x10, 16(x9)
li x10, 0x2f4d9dc478cdaecd
sd x10, 24(x9)
li x10, 0x9bd49c1bf21c77a1
sd x10, 32(x9)
li x10, 0x3fec5378f39407f9
sd x10, 40(x9)
li x10, 0x5a607604a057e8d6
sd x10, 48(x9)
li x10, 0x3c50a32218e95495
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919050
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x19, (x10)
orc.b x19, x17
fdiv.s f13, f13, f13, rup
csrrs x19, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x13, (x8)
c.addi x18, 13
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x14
rem x16, x18, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x12, 2415919057
amoand.w x16, x19, (x12)
fmax.d f14, f13, f13
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x16, x17, 47
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, dyn
csrrs x15, fflags, x0
c.li x19, -11
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 43
lui x19, 258048
bexti x19, x20, 13
slti x16, x16, 1866
li x8, 2415919051
amominu.d.aq x20, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclri x20, x20, 7
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 2(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x18, 147
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 10
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x16
fli.s f19, 0.75
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 2(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x15, x20
csrrwi x16, fflags, 29
sh2add.uw x18, x18, x20
li x8, 2415919062
lhu x18, 2(x8)
li x9, 2415919035
fsd f20, 3(x9)
csrrs x15, fflags, x0
fmadd.s f15, f18, f20, f15, rdn
csrrs x16, fflags, x0
srai x17, x16, 4
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x20
c.ebreak
fsgnj.d f16, f15, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3545618675 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2731500816 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f20, f13, rup
csrrs x15, fflags, x0
fence.i
srlw x14, x14, x19
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x9)
sext.b x20, x20
fcvt.d.wu f18, x14
csrrs x18, fflags, x0
fleq.d x16, f20, f17
csrrs x16, fflags, x0
fltq.d x17, f20, f14
csrrs x15, fflags, x0
li x11, 2415919065
c.sd x15, 0(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 48
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x13, x15, x19
fmul.d f19, f13, f15, rne
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 4(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x16, fflags, x0
fmaxm.d f16, f18, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x2, 2415919038
c.lwsp x20, 16(sp)
andi x18, x17, -47
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1107470480
csrrw x15, dcsr, x20
c.xor x14, x13
bexti x13, x13, 46
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f19, x17
csrrs x15, fflags, x0
slti x16, x19, 40
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x20, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x20
slli.uw x20, x19, 35
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
fleq.s x19, f16, f18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x13, fflags, x0
mulhu x17, x18, x13
c.srai x14, 14
sll x13, x16, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x9)
li x12, 2415919052
amoswap.w.rl x18, x18, (x12)
c.addw x13, x15
xori x15, x15, -257
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x16
fleq.s x20, f14, f20
csrrs x16, fflags, x0
c.srli x13, 8
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x18
fcvt.wu.d x18, f17, rup
csrrs x17, fflags, x0
slti x16, x17, 1150
fence irw, irw
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x16, x18, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x18, x16
bclri x19, x13, 38
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f19, f19, f17
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 1(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x16, x13
fsgnjn.s f14, f16, f14
csrrs x19, fflags, x0
li x12, 2415919042
amoand.w.aqrl x15, x18, (x12)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x15
sext.h x19, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x15, (x10)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 7(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x20, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
minu x13, x15, x20
fence.i
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x20, x14, x16
cpop x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x20, x15, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f16, x17, rup
csrrs x20, fflags, x0
fence.i
fcvt.w.d x20, f17, rtz
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x13
fround.d f14, f13, rne
csrrs x14, fflags, x0
ori x14, x18, -292
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x20, x16
fminm.s f14, f15, f16
csrrs x19, fflags, x0
fmv.x.w x14, f14
csrrs x14, fflags, x0
li x11, 2415919037
sb x18, 6(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x16
minu x17, x17, x19
fence.i
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 29
c.add x20, x20
fsqrt.s f16, f17, dyn
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 11(x10)
csrrs x13, fflags, x0
fsgnjx.s f19, f18, f19
csrrs x16, fflags, x0
li x12, 2415919054
li x14, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x12)
fltq.d x17, f17, f14
csrrs x20, fflags, x0
fminm.s f14, f13, f14
csrrs x19, fflags, x0
csrrci x18, dscratch0, 25
fli.d f18, nan
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x19
fmsub.s f19, f19, f18, f18, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
fmax.d f17, f20, f17
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919065
amomaxu.d x15, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919049
amomaxu.w.aqrl x16, x18, (x10)
feq.s x15, f13, f16
csrrs x20, fflags, x0
cpop x16, x15
fli.s f20, min
csrrs x20, fflags, x0
fence.i
fleq.d x20, f16, f20
csrrs x15, fflags, x0
fmadd.d f17, f20, f18, f20, rdn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x14, (x9)
li x11, 2415919065
amoor.d.aq x18, x14, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x18, 25
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f14, x17, rtz
csrrs x20, fflags, x0
addiw x15, x20, -1657
li x12, 2415919048
lbu x16, 4(x12)
fcvt.s.l f17, x20, rne
csrrs x19, fflags, x0
fsub.d f15, f14, f19, rtz
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x13, x13, x17
lui x18, 16384
divu x19, x20, x20
fsqrt.s f17, f15, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x20, f15, rne
csrrs x19, fflags, x0
fleq.d x18, f19, f20
csrrs x20, fflags, x0
c.li x20, -6
clz x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x20, x19
li x11, 2415919060
flw f19, 0(x11)
csrrs x15, fflags, x0
fli.s f18, 0x1.0p-3
csrrs x16, fflags, x0
fcvt.d.s f19, f15
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rdn
csrrs x14, fflags, x0
li x8, 2415919063
amoor.d.rl x15, x16, (x8)
fcvt.d.s f16, f20
csrrs x19, fflags, x0
sll x16, x18, x18
c.lui x16, 0x11
rem x14, x20, x13
divw x16, x13, x20
li x9, 2415919046
amoor.w.rl x18, x16, (x9)
c.mv x14, x16
fcvt.lu.s x16, f13, dyn
csrrs x13, fflags, x0
fsgnjx.s f13, f16, f20
csrrs x15, fflags, x0
li x8, 2415919059
amominu.w.aq x15, x15, (x8)
fcvt.lu.s x18, f14, dyn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
li x11, 2415919065
sb x19, 10(x11)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x9, 2415919062
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x14, (x9)
divu x20, x17, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x9)
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add x13, x16, x18
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x19, (x9)
sh2add.uw x15, x14, x16
fli.s f20, 8.0
csrrs x17, fflags, x0
fnmsub.d f17, f13, f20, f17, rmm
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrsi x13, dpc, 27
flt.s x17, f15, f17
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
and x18, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x18, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919044
amomax.d.aq x14, x18, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 13(x12)
li x2, 2415919035
c.swsp x18, 8(sp)
fle.s x17, f20, f14
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x20, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x19
sh1add.uw x17, x14, x13
fence.tso
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 41
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x13
slliw x16, x17, 20
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1909
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x17, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
fltq.s x16, f14, f17
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x18
fleq.s x16, f17, f20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f14, f17, f13
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f14, f20, f17
csrrs x19, fflags, x0
fclass.s x16, f20
csrrs x20, fflags, x0
fmv.x.d x16, f20
csrrs x15, fflags, x0
remu x13, x18, x16
fnmadd.s f16, f16, f18, f15, rmm
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 7(x12)
add x17, x16, x16
srlw x18, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919043
ld x19, 6(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rmm
csrrs x15, fflags, x0
li x20, -2272753200115117148
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch0, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x13
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 3(x9)
csrrs x19, fflags, x0
li x12, 2415919040
amoswap.d.rl x19, x18, (x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x14
li x9, 2415919068
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x18, (x9)
c.srli x15, 1
fcvt.lu.d x15, f14, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x15
fcvt.s.lu f15, x20, rup
csrrs x15, fflags, x0
li x10, 2415919061
amomin.w.aq x20, x14, (x10)
fle.s x13, f18, f13
csrrs x16, fflags, x0
fsub.s f18, f19, f19, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x11, 2415919045
fsw f16, 11(x11)
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x14
fcvt.w.s x16, f20, rdn
csrrs x18, fflags, x0
fcvt.d.lu f13, x16, rup
csrrs x19, fflags, x0
c.lui x15, 0xfffe2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 7(x12)
li x10, 2415919057
c.sd x14, 0(x10)
fadd.d f16, f13, f13, rup
csrrs x16, fflags, x0
fcvt.s.d f20, f17, rtz
csrrs x18, fflags, x0
fcvt.l.d x16, f15, dyn
csrrs x13, fflags, x0
ctzw x20, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fltq.s x13, f19, f13
csrrs x15, fflags, x0
fmsub.s f18, f14, f17, f18, dyn
csrrs x17, fflags, x0
srai x15, x17, 14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x20, (x8)
fcvt.d.s f20, f16
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x19, x20, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x19, x14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x18
bext x16, x16, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x17, x19
fmax.d f19, f18, f15
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x8)
orc.b x17, x14
fleq.s x14, f17, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919064
c.ldsp x13, 0(sp)
add x20, x15, x15
fcvt.s.lu f18, x20, rne
csrrs x19, fflags, x0
andi x13, x14, -1801
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x15, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919057
sd x19, 6(x11)
sraiw x18, x18, 1
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x16
c.or x14, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x12, 2415919055
amoswap.d.rl x15, x15, (x12)
srlw x18, x18, x14
srl x17, x20, x15
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x18
fcvt.lu.s x14, f16, rup
csrrs x13, fflags, x0
fmv.d.x f20, x17
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x15, x14
c.addw x13, x13
fmsub.d f18, f13, f20, f14, rmm
csrrs x15, fflags, x0
fsgnjx.s f16, f14, f20
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fcvtmod.w.d x15, f13, rtz
csrrs x20, fflags, x0
addi x13, x17, 1869
fence iorw, w
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 2(x12)
flt.s x16, f14, f19
csrrs x19, fflags, x0
fcvt.wu.d x13, f14, rtz
csrrs x17, fflags, x0
sh1add x17, x16, x20
bext x16, x17, x15
li x2, 2415919035
c.swsp x17, 8(sp)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x2, 2415919068
c.swsp x20, 0(sp)
sltiu x14, x18, 529
cpop x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sext.h x14, x14
fmv.d.x f18, x14
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
bseti x16, x16, 17
fcvt.d.w f18, x19
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 15(x8)
fcvt.d.l f18, x14, rne
csrrs x14, fflags, x0
sraw x16, x13, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x14
li x12, 2415919047
amominu.d.aqrl x18, x19, (x12)
fleq.s x16, f17, f20
csrrs x18, fflags, x0
bext x16, x16, x14
fsgnjn.d f17, f15, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x19, x20, 176
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 13(x8)
csrrs x20, fflags, x0
fnmadd.d f17, f20, f19, f19, dyn
csrrs x19, fflags, x0
fadd.d f15, f18, f17, rdn
csrrs x19, fflags, x0
c.slli x15, 13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x13
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
andi x16, x14, 876
fmin.d f13, f14, f14
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1614
cpopw x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x14, -2
fadd.d f16, f18, f15, rup
csrrs x17, fflags, x0
c.and x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919061
amoadd.d x18, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x18
c.addi16sp sp, 16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f14, f13, f20, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x13
li x12, 2415919053
sb x19, 14(x12)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x18, -2024
fcvt.wu.s x18, f17, rdn
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
max x18, x13, x16
c.add x13, x14
fmin.d f16, f15, f20
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x17
li x2, 2415919058
c.swsp x19, 12(sp)
min x15, x18, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
and x18, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f13, x13, rne
csrrs x18, fflags, x0
li x12, 2415919041
lh x17, 1(x12)
li x8, 2415919052
c.lw x14, 4(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x15, (x12)
fmaxm.d f19, f15, f20
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 8(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
c.srli x13, 39
fnmadd.s f16, f15, f15, f18, rup
csrrs x17, fflags, x0
c.nop
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x13, fflags, x0
sh1add x17, x14, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
fence orw, io
fmv.x.d x18, f13
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x17, (x11)
li x8, 2415919070
amomaxu.w x16, x17, (x8)
li x9, 2415919057
sb x18, 1(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 21
clzw x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 15(x12)
li x9, 2415919038
amoand.w.aq x18, x18, (x9)
li x12, 2415919061
lw x19, 2(x12)
fcvt.d.w f16, x18
csrrs x16, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 1(x8)
csrrs x17, fflags, x0
mulhsu x20, x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x19
flt.s x13, f18, f13
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x13, x13, x18
li x10, 2415919067
amomin.d x18, x20, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x14, fflags, x0
fmadd.s f17, f16, f17, f17, rup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x17, x17
fsub.d f14, f16, f14, rne
csrrs x13, fflags, x0
c.addi x14, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x16
fmv.x.w x17, f19
csrrs x20, fflags, x0
sext.b x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x15, -438
fmul.d f19, f13, f13, rdn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, dyn
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x15, x17, x13
fence.tso
fadd.d f13, f17, f18, rtz
csrrs x20, fflags, x0
remu x19, x15, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x14
sraiw x16, x20, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x20, x18
c.xor x13, x14
cpop x15, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x17, x14, x17
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x20
csrrwi x16, time, 25
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
sraw x15, x17, x16
fmax.s f13, f15, f20
csrrs x20, fflags, x0
li x9, 2415919062
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x15, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x15, (x11)
lui x14, 479232
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.l.d x20, f14, rup
csrrs x15, fflags, x0
c.sub x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2905088203 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1203236900 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f14, x16, rdn
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x15, x14, x20
fmv.w.x f14, x19
csrrs x15, fflags, x0
c.sub x14, x13
c.addi x20, 30
li x8, 2415919033
sw x17, 15(x8)
fmax.s f16, f15, f20
csrrs x16, fflags, x0
li x12, 2415919054
amoxor.w.aqrl x15, x17, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 25
fltq.d x15, f19, f19
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x16, -948
fence.i
fclass.s x14, f17
csrrs x20, fflags, x0
srai x16, x15, 31
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x13
fcvt.s.wu f18, x17, rup
csrrs x18, fflags, x0
fmax.d f19, f16, f14
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x20
li x8, 2415919067
amomin.w.rl x13, x16, (x8)
c.srli x14, 5
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x14, (x8)
fnmadd.d f13, f13, f17, f14, rtz
csrrs x20, fflags, x0
cpopw x18, x20
bexti x14, x20, 5
c.xor x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x16
bseti x14, x14, 39
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x15, cycle, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x14, x16, 336
c.addiw x14, -26
li x12, 2415919042
c.sd x14, 16(x12)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 6(x12)
addiw x18, x13, -172
fmadd.s f18, f14, f14, f19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 16
li x9, 2415919059
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x9)
clzw x20, x20
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 4(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x18, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x15, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x16, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x20, x14
c.lui x18, 0x11
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 11(x9)
flt.s x14, f13, f14
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x19, fflags, x0
fcvt.l.d x19, f16, dyn
csrrs x15, fflags, x0
lui x20, 921600
fcvt.wu.s x15, f16, rtz
csrrs x18, fflags, x0
li x12, 2415919035
lb x17, 4(x12)
fround.s f18, f17, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x19, 1052
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -1875
c.mv x14, x15
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 14(x9)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 1(x11)
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x20, x13, 34
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6527861969797873945 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f13, x19, rup
csrrs x16, fflags, x0
binvi x14, x19, 61
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7822230651767164564 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3443569393948283906 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 0(x8)
fcvt.s.l f19, x20, rup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 10(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x19, x17
fmv.d.x f13, x17
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 16(x12)
fmul.d f17, f20, f19, rne
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
remuw x16, x18, x16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x8)
remuw x14, x19, x15
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x8)
froundnx.s f20, f17, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x14, x15
fle.s x15, f18, f17
csrrs x16, fflags, x0
fleq.s x15, f17, f19
csrrs x19, fflags, x0
c.addw x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919069
fsw f16, 3(x10)
csrrs x18, fflags, x0
divu x15, x18, x20
sext.b x19, x19
csrrsi x17, mtval2, 24
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x18, (x11)
fmaxm.d f17, f13, f13
csrrs x20, fflags, x0
fsgnjn.d f14, f14, f18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x19, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x15, (x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x18, x16
slli.uw x14, x17, 1
ori x15, x15, 1181
subw x16, x13, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f15, f14, f15, f20, rup
csrrs x15, fflags, x0
li x10, 2415919033
amominu.d.rl x19, x14, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x16, x13, (x12)
fence.i
fence.i
feq.d x14, f19, f19
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x20, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x15
clz x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
minu x20, x19, x17
fnmadd.d f19, f15, f16, f13, rup
csrrs x17, fflags, x0
fleq.s x19, f13, f13
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x16
orc.b x20, x15
fleq.d x15, f17, f13
csrrs x18, fflags, x0
li x12, 2415919039
amoxor.w.aqrl x18, x19, (x12)
li x11, 2415919055
ld x19, 2(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x20
sraiw x15, x16, 17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x19, (x12)
li x8, 2415919067
amoor.w.rl x19, x19, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fli.d f14, 1.25
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
clzw x18, x19
fltq.s x19, f18, f19
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x17, x13, (x10)
fcvt.s.wu f17, x16, rdn
csrrs x15, fflags, x0
li x14, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 33
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x15, x18, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 33
li x9, 2415919037
flw f13, 15(x9)
csrrs x15, fflags, x0
li x19, 29
csrrc x16, fflags, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 8(x12)
csrrs x19, fflags, x0
fminm.d f16, f13, f19
csrrs x14, fflags, x0
c.xor x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 55
and x14, x13, x20
fence.i
fsqrt.d f19, f20, rtz
csrrs x19, fflags, x0
li x9, 2415919058
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x13, (x9)
srl x13, x18, x20
slli.uw x17, x15, 0
bext x20, x14, x18
li x8, 2415919052
amomaxu.d.aq x15, x19, (x8)
ctzw x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x18
sh3add x15, x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -5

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