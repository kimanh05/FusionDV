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
li x13, 0x1092495b8007a555
li x14, 0x5a835ecb4c4fd559
li x15, 0xb99cf9c43142981f
li x16, 0x3647d69db7606fa2
li x17, 0xa6cc03a3f71d9cbf
li x18, 0x37cbce0449b07eb1
li x19, 0xb13bd583f2f7d929
li x20, 0xe3bb288c335b6d8
li x8, 0xc124ebb0a38dbeb7
fmv.d.x f13, x8
li x8, 0x4a4052b07abe6340
fmv.d.x f14, x8
li x8, 0xcfc45e3e36e3a00
fmv.d.x f15, x8
li x8, 0x53deb5c074fcd46c
fmv.d.x f16, x8
li x8, 0xbb4ae48151d2db4e
fmv.d.x f17, x8
li x8, 0xe0fbd1e4eac393a
fmv.d.x f18, x8
li x8, 0x6b6329048d6b8a69
fmv.d.x f19, x8
li x8, 0x7088f3d44cff0663
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xce913a3b32648f1d
sd x10, 0(x9)
li x10, 0x7a14e7c0f3652963
sd x10, 8(x9)
li x10, 0x5876f30aeffe0e53
sd x10, 16(x9)
li x10, 0x839ece06ca393bc3
sd x10, 24(x9)
li x10, 0x15d3212891eb8468
sd x10, 32(x9)
li x10, 0x75e94e07436f42b7
sd x10, 40(x9)
li x10, 0xeefd17b946f896ec
sd x10, 48(x9)
li x10, 0xc9a6f0616e80e4e5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 15
fminm.s f15, f14, f13
csrrs x15, fflags, x0
feq.d x19, f13, f13
csrrs x18, fflags, x0
fence.i
li x8, 2415919046
c.sd x15, 16(x8)
li x11, 2415919061
amoxor.d x20, x13, (x11)
bext x15, x20, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x19, x13
li x9, 2415919070
lh x15, 6(x9)
fmv.d.x f18, x14
csrrs x20, fflags, x0
c.xor x13, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919067
ld x17, 1(x8)
rem x17, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x18, x18, (x10)
bclri x15, x20, 4
subw x15, x16, x18
flt.s x13, f19, f17
csrrs x16, fflags, x0
li x11, 2415919033
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x17, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3746348000 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2627447186 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f15, f19, f15, f15, rmm
csrrs x14, fflags, x0
li x2, 2415919070
c.ldsp x16, 0(sp)
fmax.s f18, f16, f13
csrrs x14, fflags, x0
fminm.d f16, f15, f14
csrrs x15, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x15, x16, 293
add x20, x16, x16
li x12, 2415919050
c.lw x15, 4(x12)
li x10, 2415919042
amomax.d x17, x19, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x17
fleq.d x13, f13, f18
csrrs x17, fflags, x0
fdiv.s f14, f17, f16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f20, f20, f18
csrrs x19, fflags, x0
li x10, 2415919032
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x13, (x10)
fcvt.s.d f14, f17, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x15
c.sub x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f17, 1.75
csrrs x20, fflags, x0
li x2, 2415919032
c.swsp x18, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x18, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x2, 2415919065
c.sdsp x16, 16(sp)
li x12, 2415919035
sb x18, 7(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f14, f15, f17
csrrs x20, fflags, x0
li x9, 2415919033
lh x14, 13(x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
c.nop
fsqrt.d f15, f13, dyn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x14
fltq.s x19, f17, f16
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x20
c.ebreak
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x18, x17, 8
fcvt.w.d x14, f15, dyn
csrrs x20, fflags, x0
c.nop
sll x14, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f13, x14, rtz
csrrs x20, fflags, x0
srai x16, x19, 54
li x8, 2415919063
amoand.d.aq x17, x20, (x8)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x16
lui x15, 1032192
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x20, fflags, x0
li x11, 2415919059
amoand.d.rl x16, x15, (x11)
fmadd.d f19, f16, f20, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 6(x11)
csrrs x16, fflags, x0
srl x16, x19, x13
fclass.s x16, f15
csrrs x20, fflags, x0
fleq.d x18, f19, f18
csrrs x13, fflags, x0
fcvt.lu.s x15, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919042
amomin.w.aq x19, x13, (x9)
slliw x16, x20, 24
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f18, f20, f20
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 47
li x12, 2415919061
amoand.d x20, x17, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x17, x16, -141
fence iw, orw
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
and x20, x20, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 27
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x18, x19
srli x16, x13, 11
sllw x17, x14, x16
fdiv.d f15, f16, f14, rmm
csrrs x16, fflags, x0
bclri x16, x13, 20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 10
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slt x18, x15, x14
fmin.d f14, f15, f16
csrrs x16, fflags, x0
andi x18, x13, -449
bexti x19, x20, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x17, f16, f18
csrrs x15, fflags, x0
li x2, 2415919066
c.ldsp x14, 16(sp)
li x8, 2415919058
amoswap.d.rl x18, x15, (x8)
srl x18, x14, x17
c.ebreak
li x10, 2415919059
flw f18, 16(x10)
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919064
ld x16, 12(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rtz
csrrs x18, fflags, x0
fclass.d x16, f17
csrrs x18, fflags, x0
li x12, 2415919066
ld x16, 6(x12)
fminm.d f19, f13, f20
csrrs x16, fflags, x0
li x9, 2415919065
amomin.d.aqrl x20, x13, (x9)
li x10, 2415919040
amominu.d.aqrl x20, x18, (x10)
fmv.x.d x19, f18
csrrs x13, fflags, x0
mulhu x14, x14, x17
fcvt.l.d x18, f18, rtz
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 1(x9)
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x15, x14
fence i, iorw
feq.d x18, f16, f20
csrrs x17, fflags, x0
fence.tso
sh1add.uw x16, x19, x20
li x11, 2415919039
amominu.d x16, x19, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x20, f16, rne
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x18
fcvt.w.s x14, f17, rup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 21
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x17, 56
fmadd.s f17, f13, f15, f17, dyn
csrrs x18, fflags, x0
c.xor x15, x15
fli.d f13, 0.75
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x15, (x11)
sext.h x16, x13
fmax.s f16, f18, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f20, x17, rtz
csrrs x19, fflags, x0
addiw x15, x19, -574
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x19
fence iow, rw
sext.h x13, x16
binvi x17, x17, 35
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x17
li x8, 2415919041
amoswap.d.rl x20, x13, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x18, -1109
li x12, 2415919039
lw x17, 7(x12)
fsgnjx.s f14, f19, f19
csrrs x18, fflags, x0
fround.s f20, f13, dyn
csrrs x13, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x20, x19, x16
slli.uw x17, x18, 17
fence.i
fence.tso
fnmadd.s f13, f14, f15, f19, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
fmsub.s f18, f14, f14, f18, rmm
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x10, 2415919068
amomax.d x20, x16, (x10)
fli.s f15, 4.0
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x15, x19, x20
binv x19, x17, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x20, fflags, x0
fli.d f14, -1.0
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x15
li x8, 2415919033
c.sw x15, 8(x8)
fsgnjx.s f18, f18, f18
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x13
csrrci x18, dscratch0, 18
li x2, 2415919067
c.swsp x15, 8(sp)
c.srai x13, 12
li x9, 2415919046
amomax.d.rl x13, x19, (x9)
c.nop
li x9, 2415919048
amomax.d.rl x17, x18, (x9)
c.ebreak
fence.tso
li x9, 2415919058
fsw f13, 11(x9)
csrrs x18, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fsgnjx.d f14, f17, f15
csrrs x14, fflags, x0
slti x19, x17, 933
mulw x16, x18, x14
c.xor x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 844226616 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 500199829 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x13, 30
fround.d f15, f18, rmm
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x20
fleq.s x16, f17, f15
csrrs x20, fflags, x0
li x10, 2415919049
amoadd.d x16, x15, (x10)
li x8, 2415919051
amoadd.w.aq x16, x20, (x8)
fcvt.d.w f17, x18
csrrs x18, fflags, x0
sub x20, x20, x19
li x10, 2415919058
fsd f16, 16(x10)
csrrs x16, fflags, x0
or x18, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x14, x20, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x17, (x10)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x15
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x20
fltq.d x18, f13, f19
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x15, 3
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x14, x13, x15
li x14, 0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x14
fcvt.d.wu f18, x20
csrrs x20, fflags, x0
li x11, 2415919054
amoadd.w.rl x18, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x19, x17
li x10, 2415919061
amoor.d x15, x20, (x10)
fsub.s f20, f18, f19, rdn
csrrs x18, fflags, x0
add.uw x18, x19, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x19
fmaxm.s f17, f13, f15
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 35
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 26
c.ebreak
remuw x18, x15, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x20, 25
li x9, 2415919064
c.lw x14, 8(x9)
sllw x18, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x19, f14, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f13, x20, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x19, x20, x17
fli.s f19, min
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
bseti x16, x18, 8
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x13
fadd.s f17, f19, f14, dyn
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x17, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x16
fmaxm.d f14, f19, f14
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 15(x11)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x13
fcvt.w.d x16, f19, rne
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x18, (x8)
fmaxm.s f14, f13, f13
csrrs x15, fflags, x0
fminm.d f20, f16, f18
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f20, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sext.h x15, x20
c.and x15, x13
fmv.d.x f15, x16
csrrs x18, fflags, x0
fmadd.d f15, f14, f14, f16, rdn
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x20
fltq.d x14, f14, f14
csrrs x16, fflags, x0
cpop x18, x15
li x2, 2415919042
c.lwsp x14, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x13, x18
fence.i
sll x15, x17, x20
ctz x14, x19
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, dyn
csrrs x13, fflags, x0
fcvt.wu.d x14, f20, dyn
csrrs x13, fflags, x0
fround.d f15, f16, rne
csrrs x14, fflags, x0
li x19, 2
csrrc x18, frm, x19
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 3(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x14
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 2(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x18, f15, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
fcvt.w.s x19, f16, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919038
amoand.w.aq x20, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
orc.b x13, x14
divw x13, x14, x14
fence.i
fltq.s x17, f18, f15
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x16
li x9, 2415919033
amomaxu.d.rl x16, x17, (x9)
li x2, 2415919054
c.swsp x20, 4(sp)
sraiw x16, x16, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srli x14, 32
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x20, x20
or x20, x16, x15
fsgnjx.d f13, f17, f15
csrrs x14, fflags, x0
fence.tso
c.slli x15, 21
fmax.s f13, f19, f16
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x18
fcvt.wu.s x19, f20, rup
csrrs x18, fflags, x0
li x2, 2415919043
c.sdsp x20, 16(sp)
fclass.d x15, f14
csrrs x20, fflags, x0
and x15, x20, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x18, x18
feq.d x18, f19, f15
csrrs x19, fflags, x0
subw x17, x19, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x18, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x19, x20, -959
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x8)
csrrs x16, fflags, x0
fltq.s x16, f18, f14
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x13
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6007869263669164063 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6510466964361994086 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
fnmsub.d f20, f15, f13, f20, rup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x14, x15
fclass.s x18, f20
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x12, 2415919058
sb x16, 2(x12)
fcvt.wu.s x15, f19, rup
csrrs x19, fflags, x0
li x11, 2415919035
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x20, (x11)
slli.uw x14, x14, 14
li x11, 2415919051
lb x14, 8(x11)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x9, 2415919057
amominu.w.aq x16, x18, (x9)
sra x20, x17, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x14, (x8)
fmaxm.d f15, f16, f14
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x16, fflags, x0
c.and x13, x13
feq.s x17, f14, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sra x15, x17, x16
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, rmm
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x13, x19, x16
mulh x19, x20, x20
fnmadd.s f16, f14, f14, f17, rup
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x19, fflags, x0
c.addi16sp sp, 16
sltiu x17, x18, 860
fsgnj.s f20, f17, f16
csrrs x16, fflags, x0
li x8, 2415919034
amomin.d x13, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x16, fflags, x0
li x2, 2415919056
c.lwsp x17, 12(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x17, x13
fli.s f20, 65536.0
csrrs x16, fflags, x0
fnmadd.s f16, f18, f16, f19, rtz
csrrs x18, fflags, x0
li x10, 2415919055
lb x19, 10(x10)
mulh x16, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x12, 2415919069
sd x15, 13(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x12, 2415919048
amoadd.d.aqrl x14, x20, (x12)
li x12, 2415919061
c.ld x14, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x13, x19, x13
binv x14, x17, x16
sh2add x14, x16, x17
slli x17, x20, 8
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x16, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, dyn
csrrs x15, fflags, x0
fltq.s x18, f16, f17
csrrs x13, fflags, x0
fence.i
subw x20, x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x17, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x19, x19
li x11, 2415919059
amoxor.d.rl x13, x14, (x11)
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.d.wu f15, x16
csrrs x13, fflags, x0
fmadd.d f19, f14, f15, f13, rne
csrrs x13, fflags, x0
zext.h x17, x16
fmv.x.w x15, f15
csrrs x16, fflags, x0
c.li x15, 9
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 9(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x14, -680
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x13, (x8)
xori x19, x13, 465
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x13, fflags, x0
c.srli x14, 56
fcvt.d.w f16, x15
csrrs x18, fflags, x0
fmin.s f18, f17, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x19, 1369
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x20
li x12, 2415919041
amoor.w.aqrl x15, x18, (x12)
fle.d x19, f14, f17
csrrs x15, fflags, x0
fnmsub.d f20, f20, f15, f20, dyn
csrrs x16, fflags, x0
feq.s x18, f13, f16
csrrs x18, fflags, x0
li x10, 2415919070
sh x19, 14(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x20
li x9, 2415919033
sw x17, 13(x9)
binvi x19, x20, 44
fsub.d f16, f14, f15, rup
csrrs x16, fflags, x0
fmaxm.s f15, f16, f13
csrrs x13, fflags, x0
fleq.s x20, f16, f19
csrrs x15, fflags, x0
fmsub.d f14, f16, f19, f19, rtz
csrrs x14, fflags, x0
fleq.s x14, f18, f19
csrrs x15, fflags, x0
sext.b x13, x16
slli x17, x19, 2
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919048
c.ld x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f15, f18, f14
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x16
fmaxm.s f13, f15, f18
csrrs x15, fflags, x0
li x12, 2415919053
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f16, x13, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4585445781814152340 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x14, (x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 737
fmv.x.w x17, f20
csrrs x17, fflags, x0
fsgnj.s f19, f20, f20
csrrs x13, fflags, x0
c.lui x18, 0xffffd
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
fnmsub.s f13, f13, f13, f20, dyn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fltq.s x19, f15, f14
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
c.nop
feq.d x16, f20, f16
csrrs x15, fflags, x0
srl x16, x15, x14
bclr x15, x14, x15
bclr x15, x13, x19
li x8, 2415919069
amoor.d.rl x16, x14, (x8)
li x11, 2415919070
amoand.w.aq x15, x14, (x11)
fminm.d f18, f17, f14
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x16, (x8)
ori x17, x13, -464
sllw x15, x18, x19
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 4(x8)
mul x18, x16, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x17
fence.i
fcvt.s.l f18, x14, dyn
csrrs x16, fflags, x0
fminm.s f16, f20, f20
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x15, -1794
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x18
sext.b x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x20, -1433
fmadd.d f20, f17, f20, f18, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x20, (x9)
c.ebreak
fltq.d x13, f19, f18
csrrs x19, fflags, x0
fence.i
remuw x13, x14, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x19, 36
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
ctz x20, x17
fmul.s f19, f14, f19, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.d x17, f15
csrrs x16, fflags, x0
flt.d x15, f13, f13
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x14
zext.h x16, x16
remw x17, x18, x16
fle.s x19, f20, f16
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x14, x17
fmv.d.x f15, x17
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x14, x18, 58
li x10, 2415919049
fld f13, 9(x10)
csrrs x15, fflags, x0
li x9, 2415919061
amoand.w.aqrl x18, x14, (x9)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
max x20, x20, x15
bclri x20, x18, 42
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x13, x18, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x20
c.nop
sraw x15, x13, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rup
csrrs x17, fflags, x0
sh3add.uw x19, x14, x18
remuw x18, x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x13, x16
srl x19, x15, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x16, (x12)
fmax.d f14, f18, f13
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
fleq.s x19, f17, f18
csrrs x18, fflags, x0
fmv.x.w x18, f20
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
binvi x18, x16, 1
fmul.s f18, f20, f20, rtz
csrrs x19, fflags, x0
fnmadd.s f13, f13, f13, f14, dyn
csrrs x18, fflags, x0
fsgnj.d f13, f16, f16
csrrs x20, fflags, x0
fsub.s f19, f14, f15, rmm
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x14, x17, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
max x20, x20, x15
fadd.s f14, f16, f16, rmm
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x20, x16
fsgnjn.s f19, f14, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919070
lb x19, 15(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2885231412 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x20
csrrwi x20, fcsr, 6
addi x17, x17, -261
fsgnjx.d f15, f15, f18
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x15
li x8, 2415919070
amoand.d.rl x19, x13, (x8)
zext.h x13, x20
bext x16, x20, x14
sub x19, x20, x16
fcvt.s.l f20, x19, rne
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x12, 2415919043
sd x14, 0(x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 16(x11)
fadd.d f14, f16, f18, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x15, f18, f16
csrrs x14, fflags, x0
feq.s x17, f20, f14
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x20
slli.uw x20, x14, 43
fmv.x.d x14, f15
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x19
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 13(x9)
or x18, x17, x20
slliw x14, x16, 26
feq.s x17, f15, f15
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 15
srai x14, x18, 9
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919044
amoand.w x14, x15, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x11, 2415919041
fld f18, 15(x11)
csrrs x18, fflags, x0
froundnx.d f19, f20, dyn
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8754923311704559134 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3751869679682650459 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f13, f15, f14, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f14, f15, f20, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x19, x15, x19
li x8, 2415919032
amomaxu.d.aqrl x14, x20, (x8)
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x13, 24
fence.tso
li x12, 2415919039
flw f13, 8(x12)
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 6
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x13, x14, x18
li x2, 2415919056
c.lwsp x13, 0(sp)
or x15, x18, x14
binv x18, x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x8)
slti x19, x20, -59
binvi x13, x20, 4
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
c.addi x20, -2
fmax.d f15, f13, f15
csrrs x16, fflags, x0
fdiv.s f16, f17, f17, rdn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 8(x8)
ori x19, x15, -249
fence.i
c.srli x13, 57
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x20, (x12)
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x9, 2415919043
sh x20, 7(x9)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x8)
fence.i
mulh x18, x16, x13
slliw x20, x17, 15
c.srli x15, 38
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 12(x9)
li x10, 2415919071
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x13, (x10)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 11(x9)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 4(x10)
csrrs x13, fflags, x0
li x12, 2415919044
amominu.d.rl x18, x19, (x12)
fmv.w.x f19, x13
csrrs x17, fflags, x0
li x10, 2415919051
amominu.w.rl x18, x17, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -88
fcvt.d.lu f14, x19, dyn
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x18, 22
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rmm
csrrs x14, fflags, x0
c.subw x14, x13
sh3add x13, x16, x16
sraw x20, x13, x17
li x9, 2415919064
c.lw x14, 12(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 22
fleq.s x16, f14, f20
csrrs x14, fflags, x0
fminm.s f15, f18, f19
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x14
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 10(x12)
fleq.d x14, f20, f19
csrrs x19, fflags, x0
xori x18, x17, 565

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