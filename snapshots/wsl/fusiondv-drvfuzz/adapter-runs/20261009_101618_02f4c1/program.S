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
li x13, 0x5b3de1ba3dcfc8d3
li x14, 0x6c901a16a0871a2b
li x15, 0x2433f3c56b70e9ff
li x16, 0xd030915434589f80
li x17, 0x2a1841102430e576
li x18, 0xd4ab20db2e3fc536
li x19, 0x413870cdf01550f1
li x20, 0x81143f54dadaf11e
li x8, 0xd63133b2087b9449
fmv.d.x f13, x8
li x8, 0x6f82ac925dfd8c98
fmv.d.x f14, x8
li x8, 0x7cc9371b4d7df62e
fmv.d.x f15, x8
li x8, 0x1ce40dfaf2c9a8ff
fmv.d.x f16, x8
li x8, 0x44ddb105380a9a47
fmv.d.x f17, x8
li x8, 0x21bcf00a15b8b8b7
fmv.d.x f18, x8
li x8, 0x417fb61a9398a7f9
fmv.d.x f19, x8
li x8, 0xd263950985512b1e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c34ad50163ffe63
sd x10, 0(x9)
li x10, 0x51d6cedf9244c20c
sd x10, 8(x9)
li x10, 0x4b2f3e1e667708fe
sd x10, 16(x9)
li x10, 0xb79d91309779d020
sd x10, 24(x9)
li x10, 0xf4f07866d976cbcb
sd x10, 32(x9)
li x10, 0x341b1934e5e9a051
sd x10, 40(x9)
li x10, 0x776f86d3e6a97dfc
sd x10, 48(x9)
li x10, 0x73b5fcb40b6c3fcd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.li x14, 13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x13, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 37
max x13, x15, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x15, x13
feq.d x19, f18, f19
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f19, f16
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 18
fmaxm.d f19, f16, f18
csrrs x13, fflags, x0
fmsub.d f20, f15, f13, f17, rtz
csrrs x14, fflags, x0
clz x19, x17
li x11, 2415919068
amoand.d x18, x20, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 12
andi x15, x13, 1086
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 5(x11)
csrrs x19, fflags, x0
li x2, 2415919064
c.ldsp x17, 0(sp)
fcvt.s.d f15, f17, rdn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x12)
li x10, 2415919054
c.sw x13, 16(x10)
xori x13, x15, 1145
add.uw x19, x20, x20
li x10, 2415919038
amominu.w x17, x17, (x10)
c.lui x18, 0xfffef
clzw x14, x13
fnmsub.s f20, f16, f13, f13, dyn
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x14, fflags, x0
fle.d x13, f14, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x14, x15, x18
sh3add x17, x16, x15
min x17, x16, x18
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x16
fleq.d x14, f15, f14
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x17, 1711
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x13
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x8)
fsgnj.s f18, f18, f13
csrrs x18, fflags, x0
fle.d x14, f16, f17
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x15, (x8)
c.sub x15, x15
fence.i
sraiw x17, x17, 11
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x14, (x8)
sh2add x20, x14, x13
c.slli x16, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f14, f15, rne
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x19, x17
li x11, 2415919037
lb x16, 2(x11)
fleq.d x14, f20, f14
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x16, 1784
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x14
fmin.s f20, f16, f13
csrrs x13, fflags, x0
fli.s f15, 0.25
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltu x14, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f20, f18, f14, rne
csrrs x19, fflags, x0
fmsub.s f15, f15, f19, f14, rne
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x19, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x18, (x10)
fnmsub.d f15, f15, f17, f13, rtz
csrrs x14, fflags, x0
fcvt.wu.s x13, f17, rmm
csrrs x19, fflags, x0
remu x13, x16, x14
sh2add x13, x18, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
sra x20, x17, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fcvt.l.s x20, f19, dyn
csrrs x16, fflags, x0
slt x14, x17, x13
li x12, 2415919047
amomin.w.aqrl x17, x16, (x12)
li x12, 2415919047
fsw f16, 16(x12)
csrrs x16, fflags, x0
c.slli x14, 37
or x13, x19, x18
fsgnjx.d f19, f17, f16
csrrs x13, fflags, x0
fmin.s f20, f15, f16
csrrs x18, fflags, x0
fmsub.s f18, f14, f16, f17, rne
csrrs x15, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sraiw x18, x17, 9
slt x17, x16, x18
fnmadd.s f15, f14, f19, f18, rmm
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x17, x15, x13
li x11, 2415919032
lwu x17, 9(x11)
fdiv.d f20, f17, f19, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x14, 57
froundnx.s f13, f15, dyn
csrrs x20, fflags, x0
c.addi x19, -12
bseti x13, x14, 16
li x11, 2415919034
amoor.d.rl x20, x20, (x11)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919039
amoor.d.aqrl x17, x14, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
fence.i
c.lui x14, 0x1d
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x17
fmin.d f18, f13, f15
csrrs x17, fflags, x0
mulhu x16, x17, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x13, x19, x20
fmin.d f19, f14, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 11(x10)
csrrs x19, fflags, x0
li x9, 2415919036
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x17, (x9)
fence.i
c.slli x18, 56
sllw x16, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x19, x19
c.andi x15, -11
fnmsub.s f15, f20, f18, f18, rne
csrrs x16, fflags, x0
li x19, 1073980116
csrrc x20, dcsr, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x15, x13, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 0(x10)
c.or x14, x13
fcvt.d.w f15, x20
csrrs x13, fflags, x0
li x12, 2415919047
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x13, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x14, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x15, x13
fle.s x18, f13, f13
csrrs x15, fflags, x0
fadd.d f19, f13, f18, rtz
csrrs x18, fflags, x0
sext.h x13, x14
fmv.x.d x19, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 21
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x19
fcvt.s.d f15, f14, rne
csrrs x16, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 14(x9)
csrrs x14, fflags, x0
fence.i
c.sub x14, x15
li x9, 2415919055
amomax.d x20, x13, (x9)
li x8, 2415919066
c.lw x15, 12(x8)
zext.h x19, x19
andi x15, x13, 1127
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x17, (x10)
cpop x14, x18
fcvt.w.s x19, f17, dyn
csrrs x14, fflags, x0
c.mv x16, x17
divu x17, x13, x19
sext.h x13, x19
fcvt.lu.d x18, f19, rtz
csrrs x20, fflags, x0
fsqrt.d f20, f14, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x15, 741376
fltq.d x15, f18, f20
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x17
addiw x18, x19, 1588
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sltu x19, x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 50
fsgnjn.s f19, f15, f18
csrrs x15, fflags, x0
fmv.x.d x13, f15
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x13, x18
addw x14, x19, x19
fleq.s x15, f20, f17
csrrs x14, fflags, x0
li x12, 2415919038
amoxor.w.aqrl x20, x13, (x12)
li x12, 2415919051
amominu.w.aq x16, x17, (x12)
fmadd.s f13, f14, f20, f15, dyn
csrrs x19, fflags, x0
remu x20, x14, x16
fcvt.s.wu f14, x18, rne
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x15, 55
clz x13, x16
li x12, 2415919040
amoswap.w.aq x16, x16, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 60
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x15, 897024
flt.s x13, f16, f15
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
and x20, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x20
li x9, 2415919057
c.sw x13, 0(x9)
li x8, 2415919055
amomax.d x18, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919040
sh x13, 15(x9)
bseti x18, x14, 17
fence.i
fcvt.wu.s x13, f17, rne
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x19
fdiv.s f18, f17, f16, rtz
csrrs x20, fflags, x0
li x11, 2415919052
li x14, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x19, (x11)
srliw x17, x18, 25
mulh x20, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x18, x14, 2
slliw x15, x15, 7
sllw x15, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f19, f15, f14
csrrs x13, fflags, x0
csrrsi x18, instret, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
and x17, x13, x15
andi x20, x18, 1614
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 2(x12)
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 52
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x14, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x14, x19, x14
li x12, 2415919038
lbu x18, 1(x12)
li x8, 2415919046
lw x18, 11(x8)
divuw x19, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 15
xori x15, x14, 327
zext.h x20, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x18, fflags, x0
csrrsi x17, mscratch, 1
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x13, fflags, x0
li x8, 2415919039
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x13, (x8)
fmin.d f17, f14, f17
csrrs x14, fflags, x0
li x9, 2415919054
lbu x20, 10(x9)
fence.i
fdiv.d f14, f15, f13, rdn
csrrs x14, fflags, x0
li x2, 2415919068
c.ldsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f17, f18, f14, f14, rdn
csrrs x20, fflags, x0
fltq.d x16, f20, f16
csrrs x14, fflags, x0
remuw x18, x17, x20
bset x18, x13, x19
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919044
amoswap.w.rl x18, x15, (x12)
fmsub.s f13, f17, f15, f16, dyn
csrrs x20, fflags, x0
sext.h x20, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x17
fmul.s f18, f14, f15, rne
csrrs x17, fflags, x0
li x11, 2415919049
amominu.w.rl x17, x20, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
c.xor x15, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x13, (x9)
divuw x17, x16, x13
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x15, x18, x18
li x2, 2415919035
c.sdsp x15, 0(sp)
li x20, 24
csrrw x17, mcause, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x17
add.uw x20, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x19, x20
li x12, 2415919061
ld x16, 11(x12)
fleq.d x19, f20, f19
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
addiw x15, x20, 252
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
fdiv.s f15, f17, f14, dyn
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x20, x15
fcvt.w.s x13, f14, rup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x15, x18, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
or x17, x17, x19
fsub.s f18, f15, f16, rup
csrrs x20, fflags, x0
binv x20, x14, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
divu x18, x16, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rmm
csrrs x13, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x14, x13
fcvt.d.lu f14, x17, rmm
csrrs x13, fflags, x0
fle.s x15, f16, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x14, x20, (x9)
li x10, 2415919064
c.lw x14, 12(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rup
csrrs x16, fflags, x0
fmv.x.w x14, f15
csrrs x19, fflags, x0
fmsub.d f16, f13, f20, f19, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f17, f19, f17, dyn
csrrs x18, fflags, x0
fle.d x20, f18, f18
csrrs x13, fflags, x0
li x8, 2415919068
amomax.w.rl x13, x17, (x8)
fcvt.lu.s x16, f15, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x15, x13, x17
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
addi x20, x20, -1035
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 9(x9)
cpop x16, x15
c.srli x13, 39
li x10, 2415919035
lh x18, 13(x10)
fmv.x.d x15, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x15, f19, f20
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x19, x17
fltq.d x13, f18, f15
csrrs x17, fflags, x0
subw x15, x17, x14
fcvt.d.w f19, x19
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x13, x15
fcvt.wu.s x14, f18, dyn
csrrs x13, fflags, x0
li x9, 2415919056
c.sw x15, 4(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919059
amomin.d x15, x16, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x17, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x18, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x20
fminm.s f14, f13, f13
csrrs x19, fflags, x0
fli.d f15, 256.0
csrrs x20, fflags, x0
mul x14, x15, x16
csrrwi x17, dscratch1, 10
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x16, f17, f15
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x13, (x9)
c.sub x13, x14
li x12, 2415919049
fld f13, 14(x12)
csrrs x15, fflags, x0
feq.d x16, f13, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919050
lhu x20, 16(x12)
max x17, x13, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x18
bset x15, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
bseti x19, x20, 36
li x9, 2415919049
amoadd.d.aqrl x14, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
addiw x18, x20, -280
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
fnmsub.s f15, f18, f14, f16, rup
csrrs x15, fflags, x0
lui x13, 102400
li x10, 2415919038
lh x17, 10(x10)
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
fcvt.s.l f18, x19, rup
csrrs x14, fflags, x0
zext.h x15, x18
fclass.s x19, f14
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x13
li x2, 2415919040
c.sdsp x17, 0(sp)
fence.i
fli.d f14, 1.5
csrrs x13, fflags, x0
li x8, 2415919049
amoxor.d.rl x16, x20, (x8)
fcvt.lu.s x19, f20, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x13, (x12)
li x8, 2415919040
sb x16, 4(x8)
srli x18, x13, 24
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x13, x15
li x8, 2415919062
amoadd.w.rl x16, x15, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x20, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 20
froundnx.s f15, f18, rtz
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 10(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 56
c.lui x15, 0xfffe6
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 4
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x14, x14
fli.s f17, 4.0
csrrs x17, fflags, x0
fence.i
fmv.d.x f18, x17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x20, x19, x13
c.addiw x14, 22
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x17, x19
clz x15, x16
bext x13, x19, x19
rem x16, x18, x17
li x11, 2415919046
sh x17, 0(x11)
rem x19, x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
divu x18, x18, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x20, x20
c.and x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3378394564 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 729078970 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x14, (x12)
fsgnj.d f17, f17, f20
csrrs x14, fflags, x0
fmv.d.x f13, x18
csrrs x13, fflags, x0
fcvt.d.l f17, x16, rdn
csrrs x17, fflags, x0
slli x20, x13, 51
li x11, 2415919047
c.ld x14, 16(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x20, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919042
fsd f17, 15(x8)
csrrs x14, fflags, x0
c.or x15, x14
fmin.d f18, f16, f14
csrrs x19, fflags, x0
li x10, 2415919052
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x18, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919034
amominu.w.aq x15, x14, (x8)
li x10, 2415919052
amoxor.d.rl x19, x19, (x10)
sh3add x20, x17, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x18, (x12)
fcvt.l.d x16, f15, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x15, 40
c.sub x15, x15
zext.h x20, x17
li x9, 2415919042
amomaxu.w.aqrl x17, x15, (x9)
fcvtmod.w.d x16, f17, rtz
csrrs x17, fflags, x0
xori x19, x16, 1844
addiw x20, x16, 760
fdiv.s f15, f20, f17, dyn
csrrs x13, fflags, x0
binvi x20, x17, 23
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
addi x13, x13, -589
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f14, x20
csrrs x17, fflags, x0
fli.s f13, 0.375
csrrs x19, fflags, x0
li x11, 2415919071
sh x18, 4(x11)
cpop x14, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x20
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x18
fadd.s f13, f17, f15, rne
csrrs x13, fflags, x0
c.addiw x20, 20
c.lui x19, 0x1f
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rmm
csrrs x18, fflags, x0
sext.b x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x17, 950272
fli.d f15, 4.0
csrrs x17, fflags, x0
clzw x13, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x10, 2415919049
amominu.d.rl x17, x15, (x10)
sltiu x20, x13, -258
c.nop
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x16, fflags, x0
fli.s f14, 0.375
csrrs x17, fflags, x0
cpopw x15, x14
fmax.d f17, f19, f13
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x12)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x13, x18
cpopw x15, x13
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f13, f17, f20, f20, dyn
csrrs x20, fflags, x0
min x18, x16, x15
xori x14, x19, 1032
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f20, x17, rmm
csrrs x14, fflags, x0
li x9, 2415919045
amoswap.d.rl x17, x20, (x9)
flt.d x18, f20, f20
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x20
slli x13, x16, 8
cpop x16, x16
li x12, 2415919062
sw x18, 3(x12)
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fminm.d f20, f19, f20
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x14, fflags, x0
fclass.d x17, f15
csrrs x15, fflags, x0
fmul.d f16, f13, f13, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x14, f20, dyn
csrrs x20, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f13, f14, f14, rne
csrrs x18, fflags, x0
fnmsub.d f16, f14, f14, f20, rup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x17, (x11)
fence ow, o
fleq.d x17, f14, f16
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
csrrci x15, cycle, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraw x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x14
binvi x19, x16, 21
fcvt.s.lu f19, x15, rup
csrrs x20, fflags, x0
fltq.s x15, f19, f18
csrrs x17, fflags, x0
li x8, 2415919035
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x13, (x8)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x10)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x20, 35
fence.tso
fcvt.d.l f20, x20, rup
csrrs x16, fflags, x0
fnmadd.d f18, f13, f13, f13, rtz
csrrs x17, fflags, x0
c.or x13, x15
li x12, 2415919050
amomaxu.w.rl x13, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 251928657 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3704424350 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919067
c.sdsp x13, 0(sp)
sh2add x13, x15, x20
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 6(x11)
fminm.s f17, f15, f13
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rne
csrrs x17, fflags, x0
c.srli x14, 57
mulh x19, x13, x13
li x9, 2415919060
lh x14, 12(x9)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 14(x11)
csrrs x18, fflags, x0
feq.d x14, f19, f17
csrrs x19, fflags, x0
clz x15, x16
fence.i
mulw x20, x15, x17
froundnx.s f18, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 12(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x16, x19, 55
c.nop
fmsub.s f19, f15, f15, f20, rtz
csrrs x20, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x16, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x13
sll x13, x19, x19
add.uw x18, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f19, f18, rmm
csrrs x14, fflags, x0
li x12, 2415919062
amoor.d.aqrl x20, x20, (x12)
sltu x18, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x17
fclass.d x13, f17
csrrs x13, fflags, x0
fence o, w
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x18, -1134
sh3add.uw x19, x19, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x20, 62
fcvt.wu.d x13, f18, rup
csrrs x13, fflags, x0
fmaxm.d f19, f13, f14
csrrs x19, fflags, x0
fminm.d f18, f16, f14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -1320897662385274034 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -551464584780931928 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 14(x11)
csrrs x18, fflags, x0
cpop x18, x20
sub x19, x20, x14
li x9, 2415919039
sb x20, 13(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x13, x19
csrrci x17, instret, 19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 22
fnmadd.d f14, f20, f20, f18, rne
csrrs x15, fflags, x0
sh2add x18, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 6
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x18
fmsub.s f19, f16, f16, f16, rup
csrrs x17, fflags, x0
mul x17, x16, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f15, f18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x13, (x8)
binv x15, x17, x17
c.srai x14, 33
fminm.s f16, f18, f14
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x18, x18, x17
li x8, 2415919046
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x14, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fsgnjx.s f15, f19, f19
csrrs x19, fflags, x0
sra x19, x18, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x14, x18, x19
li x12, 2415919055
amomaxu.w.aq x18, x19, (x12)
c.xor x13, x14
fclass.d x13, f15
csrrs x17, fflags, x0
ctzw x15, x18
sh2add.uw x18, x18, x19
fmin.s f14, f19, f19
csrrs x13, fflags, x0
divuw x19, x13, x16
fcvt.d.lu f14, x20, rdn
csrrs x18, fflags, x0
li x10, 2415919054
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x13, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
minu x19, x17, x14
fsgnj.d f16, f20, f13
csrrs x13, fflags, x0
fence.i
fcvt.l.s x14, f20, dyn
csrrs x15, fflags, x0
bexti x18, x20, 43
c.and x13, x14
fence ow, i
sh1add.uw x18, x17, x15
add.uw x17, x18, x17
rem x19, x17, x16
feq.s x19, f18, f16
csrrs x19, fflags, x0
sh1add.uw x15, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f18, f14, f16, f18, rdn
csrrs x17, fflags, x0
feq.d x15, f18, f20
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x17, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1840
li x9, 2415919052
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x13, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x17, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x20, -144
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 1577
li x8, 2415919064
amominu.w.aqrl x17, x13, (x8)
sub x20, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x13
fadd.d f16, f14, f15, dyn
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x19, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032
amominu.d.aqrl x18, x19, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x19
fli.s f14, 1.0
csrrs x15, fflags, x0
fcvt.d.wu f15, x16
csrrs x20, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.s f14, f14, rup
csrrs x14, fflags, x0
li x11, 2415919035
lwu x19, 7(x11)
fsgnj.d f19, f17, f17
csrrs x15, fflags, x0
fcvt.wu.d x16, f16, rtz
csrrs x19, fflags, x0
fmul.s f19, f20, f19, rup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x17, f19
csrrs x16, fflags, x0
fence.i
max x14, x17, x20
clzw x18, x20
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 6(x12)
srli x15, x17, 46
fence.i
div x19, x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, dyn
csrrs x20, fflags, x0
sext.b x19, x18
c.ebreak
fence.i
orc.b x19, x15
csrrci x18, dpc, 29
addiw x19, x17, -646
srli x14, x16, 22
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 55
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 9(x9)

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