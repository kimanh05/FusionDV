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
li x13, 0xbb6255a616e3f4f6
li x14, 0x725a5537e4d34fd0
li x15, 0xf77824f512806988
li x16, 0xc883b604d8bd5f6
li x17, 0x6af7a7edefc0a45b
li x18, 0x1b8f228930edf66c
li x19, 0x3f3174df95068421
li x20, 0xef773dd55c5809e9
li x8, 0xaa69d625bf586fd2
fmv.d.x f13, x8
li x8, 0xce7426457741d5fa
fmv.d.x f14, x8
li x8, 0x3ff8d98e624652d
fmv.d.x f15, x8
li x8, 0x5034f9e0900f19e8
fmv.d.x f16, x8
li x8, 0xff74631d2c85aea6
fmv.d.x f17, x8
li x8, 0x36dec930a365b42a
fmv.d.x f18, x8
li x8, 0xfe85d9c3cd8a4788
fmv.d.x f19, x8
li x8, 0x2bd113cad7ccce09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x32c4c834facf49ca
sd x10, 0(x9)
li x10, 0x86dc508ae4aa2795
sd x10, 8(x9)
li x10, 0x5aea8683cb100416
sd x10, 16(x9)
li x10, 0x9331f6e3e545cfc8
sd x10, 24(x9)
li x10, 0x487e94130e67f7b8
sd x10, 32(x9)
li x10, 0x226d93298bbd392d
sd x10, 40(x9)
li x10, 0xffc5470a1e1940a2
sd x10, 48(x9)
li x10, 0xe42afba689589d21
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fmadd.d f17, f18, f18, f19, dyn
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x18
fence.i
c.srai x13, 38
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x14
fmax.d f17, f15, f19
csrrs x17, fflags, x0
sllw x17, x14, x17
fcvt.lu.s x13, f18, dyn
csrrs x16, fflags, x0
li x8, 2415919048
lwu x19, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919064
amomaxu.w.rl x19, x13, (x9)
add x17, x19, x14
fltq.s x17, f16, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x17
or x20, x13, x15
fleq.s x17, f17, f19
csrrs x20, fflags, x0
fsub.s f17, f19, f19, rmm
csrrs x16, fflags, x0
li x9, 2415919063
amomin.w.rl x16, x20, (x9)
li x2, 2415919033
c.sdsp x15, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
minu x15, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f13, f16, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x17, x19
fcvt.d.w f15, x18
csrrs x15, fflags, x0
li x12, 2415919055
amomaxu.w.rl x20, x14, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 59
binv x18, x14, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 21
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
add.uw x19, x16, x17
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 16(x10)
mulhsu x18, x14, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence ow, o
fence.i
li x2, 2415919058
c.sdsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3238092357 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x13, f19, f14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919047
amoand.w.rl x16, x17, (x12)
feq.d x14, f20, f18
csrrs x20, fflags, x0
fence.i
sltiu x17, x19, -1351
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x19, (x9)
li x10, 2415919049
amomaxu.w.aqrl x15, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
min x19, x16, x15
li x9, 2415919055
lw x15, 16(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
c.nop
bext x20, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 7848269982761505494
csrrs x17, cycle, x13
fcvt.l.s x19, f17, dyn
csrrs x14, fflags, x0
sltiu x17, x17, 1293
fmsub.d f19, f15, f16, f20, rne
csrrs x19, fflags, x0
li x8, 2415919054
li x19, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919059
amoand.d.aq x19, x13, (x12)
add.uw x19, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x17, f17
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x2, 2415919046
c.swsp x20, 16(sp)
fmul.d f17, f15, f16, rtz
csrrs x16, fflags, x0
fmin.d f13, f14, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f15, f17, f18
csrrs x14, fflags, x0
fcvt.wu.d x14, f16, rdn
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 4
xor x14, x13, x15
slti x13, x17, 355
fltq.d x14, f18, f13
csrrs x17, fflags, x0
lui x20, 528384
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x8)
c.nop
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x15, x16, 579
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
lui x19, 503808
min x13, x18, x13
fmaxm.d f14, f13, f18
csrrs x15, fflags, x0
li x10, 2415919065
amoxor.d.aqrl x14, x16, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x19, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x8)
li x12, 2415919058
c.sd x15, 8(x12)
fli.s f14, 8.0
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x18, fflags, x0
fsgnj.d f13, f17, f19
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x19
addw x19, x17, x14
li x9, 2415919058
c.ld x14, 0(x9)
c.li x14, -16
fsub.d f13, f20, f18, rdn
csrrs x15, fflags, x0
c.mv x18, x17
sltiu x14, x13, 948
li x11, 2415919052
amomin.w.aqrl x15, x15, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
min x18, x16, x15
feq.s x18, f13, f19
csrrs x20, fflags, x0
minu x14, x13, x20
binv x18, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x20
fmadd.s f14, f13, f20, f16, rdn
csrrs x16, fflags, x0
fcvt.d.lu f19, x13, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x17, (x10)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rne
csrrs x20, fflags, x0
fclass.s x18, f14
csrrs x15, fflags, x0
bseti x20, x13, 54
fcvt.d.l f18, x16, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x14, x17, x20
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x15
fmaxm.d f16, f19, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f18, f15
csrrs x19, fflags, x0
bext x13, x19, x17
srl x19, x19, x14
li x8, 2415919051
fld f16, 4(x8)
csrrs x16, fflags, x0
fnmsub.d f15, f17, f15, f13, dyn
csrrs x18, fflags, x0
bclri x20, x13, 27
fmin.d f14, f18, f19
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x19, fflags, x0
flt.s x19, f14, f20
csrrs x19, fflags, x0
fence.i
rem x14, x14, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 4
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x17, (x8)
fround.d f13, f15, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
divu x14, x19, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x9)
srlw x18, x17, x15
li x11, 2415919040
amomaxu.w x13, x13, (x11)
feq.d x15, f20, f16
csrrs x17, fflags, x0
fsgnj.s f13, f18, f18
csrrs x14, fflags, x0
bext x18, x13, x15
fcvt.d.w f18, x16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f14, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f20, f17, f13
csrrs x17, fflags, x0
li x2, 2415919042
c.swsp x18, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x18
srliw x18, x18, 24
fleq.d x20, f16, f15
csrrs x19, fflags, x0
zext.h x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x15, 1
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 9(x8)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
fcvt.s.d f17, f14, rup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x13, x16, x19
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 10(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 2
li x9, 2415919045
amoor.d.aq x16, x13, (x9)
fcvt.s.w f19, x16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x20
fli.s f20, min
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x20
fmadd.s f16, f16, f16, f14, rdn
csrrs x20, fflags, x0
fltq.s x20, f17, f13
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x18, (x9)
li x8, 2415919072
lw x16, 12(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x13, f19, f15
csrrs x19, fflags, x0
and x18, x17, x15
srai x19, x14, 18
min x14, x20, x13
fmaxm.d f15, f14, f20
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 6(x10)
fround.d f14, f13, rtz
csrrs x17, fflags, x0
li x12, 2415919070
sb x18, 6(x12)
flt.s x18, f13, f14
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x14, x17
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x20
li x12, 2415919043
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x18, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x15, 24
fnmsub.d f13, f16, f16, f16, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x13, f17, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 14(x11)
sh3add x16, x19, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x18, x19, 31
zext.h x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f17, f15, f15, f17, rdn
csrrs x20, fflags, x0
c.li x18, -12
fcvt.l.s x14, f18, dyn
csrrs x14, fflags, x0
fsgnj.s f16, f16, f14
csrrs x17, fflags, x0
sltu x17, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x14, (x10)
c.addiw x16, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x15, x16
srl x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919067
c.lwsp x13, 12(sp)
sltiu x19, x14, -440
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x14, (x9)
c.li x20, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
mulhsu x15, x14, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rmm
csrrs x20, fflags, x0
fltq.s x17, f19, f20
csrrs x20, fflags, x0
fmin.d f15, f14, f18
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 20
li x12, 2415919037
amoswap.d x16, x15, (x12)
fmaxm.s f19, f18, f20
csrrs x17, fflags, x0
fence.tso
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x19
rem x13, x19, x16
fli.s f14, 65536.0
csrrs x20, fflags, x0
clz x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7476834657893527082 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 814196089728264331 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 21
cpopw x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 582269303 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3932234516 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
orc.b x18, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x19
fle.d x19, f19, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 18
ctzw x16, x17
fsgnj.d f20, f19, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x10)
csrrs x16, fflags, x0
c.add x14, x15
fcvt.wu.s x16, f20, dyn
csrrs x19, fflags, x0
remu x18, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 37
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x16, x18, -854
flt.d x13, f19, f14
csrrs x18, fflags, x0
fence.i
fmul.d f20, f19, f13, dyn
csrrs x14, fflags, x0
fltq.s x15, f20, f14
csrrs x18, fflags, x0
c.srli x13, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 6
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 7
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x13
li x12, 2415919043
lhu x17, 8(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x16, fflags, x0
maxu x16, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x13, 59
lui x18, 315392
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 4(x9)
sltu x17, x19, x20
fltq.d x20, f16, f14
csrrs x17, fflags, x0
fleq.d x14, f20, f19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh2add x13, x20, x17
add.uw x17, x15, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rdn
csrrs x20, fflags, x0
fli.d f19, 0x1.0p-8
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, rmm
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x15, x15, x20
divu x16, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 11(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 3(x11)
csrrs x15, fflags, x0
fltq.d x20, f16, f13
csrrs x20, fflags, x0
sltiu x18, x20, 33
fcvt.w.d x19, f19, dyn
csrrs x15, fflags, x0
clzw x15, x18
li x12, 2415919032
amoxor.w x19, x15, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
bext x15, x15, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x20, -183
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x13, 461
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x19, 5
li x10, 2415919039
fsd f14, 1(x10)
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 0(x12)
csrrs x19, fflags, x0
addw x14, x14, x18
c.ebreak
fcvt.d.w f17, x14
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x20, x15, (x9)
fcvt.d.lu f17, x13, dyn
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -40
fmul.d f14, f20, f15, dyn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x14, (x9)
mulhu x14, x15, x14
bseti x20, x15, 39
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x19
fence.i
divu x19, x14, x19
flt.s x13, f15, f16
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
c.slli x13, 39
fcvt.lu.d x20, f17, rdn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.d.x f20, x20
csrrs x20, fflags, x0
li x11, 2415919064
amoand.d.aqrl x18, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
fnmadd.d f18, f15, f15, f15, dyn
csrrs x19, fflags, x0
li x2, 2415919038
c.sdsp x17, 16(sp)
fcvt.s.w f16, x13, rdn
csrrs x13, fflags, x0
fmaxm.d f13, f17, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
fli.d f13, 1.5
csrrs x20, fflags, x0
fltq.s x13, f19, f20
csrrs x16, fflags, x0
li x10, 2415919054
amoand.w.aqrl x18, x15, (x10)
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x9)
slti x17, x17, 1881
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x16, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x16, x16
c.srli x15, 56
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
flt.s x20, f18, f14
csrrs x18, fflags, x0
li x10, 2415919037
amominu.w x19, x13, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x14, (x8)
li x9, 2415919038
sd x18, 4(x9)
srliw x13, x18, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f18, f18, f16
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x19
fadd.s f13, f19, f15, rtz
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmsub.s f20, f18, f18, f17, dyn
csrrs x14, fflags, x0
li x9, 2415919056
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1758142630 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1009417661 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x20, 56
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
c.li x19, -25
mulw x15, x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x14, (x9)
fadd.s f17, f18, f18, rtz
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x19, (x8)
li x11, 2415919045
sh x20, 2(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x20
fsub.s f20, f19, f16, dyn
csrrs x17, fflags, x0
mulhu x16, x17, x19
lui x17, 585728
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 2(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x20, -1358
fcvt.wu.s x18, f15, rtz
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x20, 27
rem x20, x14, x15
fmadd.d f13, f16, f19, f19, dyn
csrrs x19, fflags, x0
c.addw x14, x13
li x12, 2415919052
c.sd x14, 8(x12)
fltq.d x14, f17, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f16, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919072
lbu x15, 15(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x19
c.lui x18, 0xffff7
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
fleq.s x18, f20, f14
csrrs x19, fflags, x0
li x8, 2415919048
amoxor.d.rl x18, x20, (x8)
fcvt.s.d f14, f16, dyn
csrrs x19, fflags, x0
fcvt.wu.d x15, f17, dyn
csrrs x17, fflags, x0
clz x20, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
ctz x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x17
li x9, 2415919066
sb x18, 1(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x20
fsqrt.d f20, f15, dyn
csrrs x15, fflags, x0
fmadd.d f18, f14, f16, f19, dyn
csrrs x14, fflags, x0
fnmadd.d f19, f13, f19, f13, rup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x14, fflags, x0
fmv.x.w x19, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x14, x18, 1181
li x9, 2415919033
c.sd x13, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.s x20, f20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x13, x17, x19
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x17, 41
c.li x17, -16
li x2, 2415919057
c.lwsp x18, 16(sp)
li x11, 2415919050
flw f20, 5(x11)
csrrs x13, fflags, x0
fence.i
li x10, 2415919062
fsw f20, 15(x10)
csrrs x14, fflags, x0
mul x17, x18, x16
fence iw, rw
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x12, 2415919070
amoand.d.aqrl x19, x13, (x12)
fmaxm.d f13, f20, f14
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x14, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
ctz x14, x18
fence.i
fsgnjx.s f18, f16, f13
csrrs x14, fflags, x0
c.addi x20, 23
bext x20, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 0(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
fminm.d f15, f16, f14
csrrs x18, fflags, x0
and x15, x13, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x13, (x11)
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
sext.h x13, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x15, x18, x13
slliw x13, x14, 23
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x16, x13, (x9)
fcvt.l.s x20, f13, dyn
csrrs x14, fflags, x0
clzw x16, x19
li x12, 2415919036
amoor.w x19, x16, (x12)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
or x15, x20, x19
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 10(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
fminm.d f20, f18, f19
csrrs x15, fflags, x0
bext x13, x19, x16
fence.tso
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 32
c.addiw x20, -23
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x13
sltiu x16, x15, -829
slti x14, x19, -729
sra x13, x19, x16
fmax.d f19, f18, f18
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x13, x16
li x11, 2415919039
amoxor.w.aq x13, x16, (x11)
slliw x17, x19, 19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x16
fleq.d x14, f18, f20
csrrs x14, fflags, x0
andi x20, x15, -1005
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x15, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x15, 1368
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x20, (x12)
li x2, 2415919071
c.lwsp x18, 4(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x13, (x9)
remu x14, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 4(x12)
csrrs x14, fflags, x0
li x8, 2415919039
amominu.w x14, x14, (x8)
fsqrt.d f17, f20, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x20, x20, x16
li x9, 2415919055
fsd f19, 10(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919065
amoxor.w.aq x19, x14, (x8)
fmul.s f16, f20, f15, rmm
csrrs x16, fflags, x0
fleq.s x18, f17, f18
csrrs x15, fflags, x0
li x12, 2415919065
sb x20, 3(x12)
zext.h x13, x13
li x8, 2415919068
lhu x16, 0(x8)
fmin.s f15, f13, f16
csrrs x18, fflags, x0
c.addw x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x18, x16, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
add x18, x16, x15
fminm.d f15, f16, f18
csrrs x13, fflags, x0
fence.i
li x8, 2415919066
lwu x19, 3(x8)
divw x14, x19, x15
feq.d x20, f20, f15
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x14, x20
li x10, 2415919067
amominu.d.aq x19, x16, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fleq.s x19, f16, f15
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x14
slliw x18, x13, 1
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 11
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x13, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x9)
li x11, 2415919057
amomin.d.aqrl x15, x14, (x11)
c.addw x15, x13
li x2, 2415919042
c.lwsp x19, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x11)
sltiu x14, x16, 146
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rdn
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1677
li x17, 1 # SDModel boundary_value: integer boundary operand
or x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add x19, x13, x17
lui x13, 831488
fli.d f19, 32768.0
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fcvt.s.l f17, x17, rtz
csrrs x15, fflags, x0
li x19, 1090561116
csrrc x15, dcsr, x19
fmsub.d f14, f17, f17, f16, rne
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x13, x13
li x12, 2415919054
amoand.w.aqrl x17, x15, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2415919062
sd x16, 12(x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 47
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 11(x10)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x19
fltq.d x15, f13, f19
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rne
csrrs x18, fflags, x0
remuw x14, x19, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919040
c.swsp x14, 8(sp)
fli.s f16, 2.0
csrrs x18, fflags, x0
bclri x18, x16, 51
sh2add x20, x20, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rdn
csrrs x17, fflags, x0
li x12, 2415919033
amoor.d.aqrl x20, x20, (x12)
li x2, 2415919051
c.lwsp x13, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x15, 10
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
ctz x16, x15
csrrsi x15, mtval, 30
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 1550
slli x13, x17, 41
c.mv x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x16, (x12)
bclr x13, x15, x17
sh2add.uw x13, x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x16
remuw x13, x15, x20
ctzw x17, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fsgnjx.s f20, f16, f16
csrrs x18, fflags, x0
csrrwi x20, fcsr, 16
fsgnj.s f13, f17, f13
csrrs x19, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x15, x19, 59
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
min x16, x17, x16
c.ebreak
c.nop
c.add x14, x19
fsub.s f16, f15, f20, dyn
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.l f17, x14, rne
csrrs x16, fflags, x0
li x10, 2415919035
lwu x17, 10(x10)
fmv.x.d x18, f14
csrrs x13, fflags, x0
fle.s x13, f20, f16
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x19, -1191
subw x13, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x13, x16
fcvt.lu.d x15, f18, dyn
csrrs x14, fflags, x0
fcvt.d.lu f17, x17, rup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x16, 0
fcvt.s.d f17, f14, dyn
csrrs x18, fflags, x0
li x8, 2415919060
fld f14, 0(x8)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f19, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919057
amominu.w.aq x15, x18, (x10)
fclass.s x20, f13
csrrs x13, fflags, x0
li x11, 2415919057
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x11)
li x10, 2415919062
lh x20, 6(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rne
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
fmin.d f13, f16, f13
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x17, x16
binvi x18, x19, 5
zext.h x14, x20
divw x18, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x16, x20, 13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x18, (x9)
fmin.s f13, f16, f16
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, dyn
csrrs x13, fflags, x0
addiw x16, x14, -306
bext x19, x15, x17
fli.d f13, 2.5
csrrs x19, fflags, x0
addiw x16, x13, -314
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, 24
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x15, fflags, x0
slliw x16, x19, 18
mulw x15, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x16
sh2add x16, x17, x13
ctzw x19, x13
fdiv.s f13, f17, f19, dyn
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x19
li x8, 2415919068
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x16, (x8)
fence.i
maxu x19, x19, x20
slli x13, x13, 18
fadd.d f17, f17, f17, rup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x17, (x11)
fli.s f15, 1.25
csrrs x14, fflags, x0
li x9, 2415919061
lh x17, 3(x9)
slli.uw x18, x20, 47
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919035
c.sw x15, 0(x11)
sh1add.uw x20, x18, x14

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