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
li x13, 0x3b7b78579a9db331
li x14, 0xe35d97b890dafba8
li x15, 0xb681fb384a9ee156
li x16, 0xb056acb74a4920b4
li x17, 0x71579b1935ed2dc7
li x18, 0xe18218cf5cea712b
li x19, 0xafc48e8e5ad23536
li x20, 0xcfc2f42cd92bf0a
li x8, 0xc4dec4b850ebf4b8
fmv.d.x f13, x8
li x8, 0x7af8d6ebf22e9471
fmv.d.x f14, x8
li x8, 0x9db7b86bd1ad5ef1
fmv.d.x f15, x8
li x8, 0xe3c1a30eae2e98cd
fmv.d.x f16, x8
li x8, 0x47d8f8ea4b980908
fmv.d.x f17, x8
li x8, 0xf9ba80c251ac9d8c
fmv.d.x f18, x8
li x8, 0x38622f896f22f7f3
fmv.d.x f19, x8
li x8, 0x5b1de3b0355cb78b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9315674b51cde1ea
sd x10, 0(x9)
li x10, 0x6019bad9a20ccad4
sd x10, 8(x9)
li x10, 0xbbf4983021fc7a81
sd x10, 16(x9)
li x10, 0xb745be87d3f8d92d
sd x10, 24(x9)
li x10, 0x388a7dcc2eb6bd09
sd x10, 32(x9)
li x10, 0x1f3b95316c87c745
sd x10, 40(x9)
li x10, 0x8f14646d424821b5
sd x10, 48(x9)
li x10, 0x386d52b249265212
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fnmadd.s f18, f16, f13, f17, rdn
csrrs x19, fflags, x0
fadd.d f16, f18, f18, dyn
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x20, fflags, x0
or x16, x17, x14
srai x19, x16, 37
fmul.s f17, f14, f14, rup
csrrs x15, fflags, x0
fence.i
fli.s f15, 65536.0
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x14, x13, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, 60
csrrsi x15, time, 19
sext.h x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -4
fcvt.d.w f18, x16
csrrs x17, fflags, x0
fle.s x16, f20, f16
csrrs x15, fflags, x0
froundnx.s f20, f20, rmm
csrrs x18, fflags, x0
li x8, 2415919032
amoadd.d.aqrl x18, x19, (x8)
fnmadd.s f15, f18, f16, f19, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x15, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x13, x13
div x16, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x14, -970
li x8, 2415919040
amomin.w x13, x14, (x8)
csrrci x13, cycle, 25
li x12, 2415919071
ld x19, 13(x12)
fence.i
li x8, 2415919045
amoswap.w.rl x18, x19, (x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 23
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x8)
csrrs x13, fflags, x0
fsgnj.s f17, f15, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919061
lh x18, 5(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919057
amomin.w.aq x14, x13, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x14, x15, 1793
fsub.s f15, f20, f18, dyn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x15
li x8, 2415919067
lbu x13, 7(x8)
binv x16, x20, x20
bext x13, x17, x17
li x10, 2415919044
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x19, (x10)
li x11, 2415919058
fsd f18, 0(x11)
csrrs x13, fflags, x0
fmin.s f16, f17, f18
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x18
fnmsub.s f15, f20, f18, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 7(x8)
fcvt.d.s f18, f13
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 33
li x15, 6300698862571470081
csrrs x13, time, x15
bext x18, x16, x14
min x17, x18, x18
fli.s f13, 0.75
csrrs x17, fflags, x0
mulhsu x19, x13, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
srli x14, x20, 47
fmaxm.d f16, f17, f18
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8178645520309261802 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7509938591350353030 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f14, f16
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x17, x13
li x11, 2415919055
amomax.d.rl x19, x13, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x13, x16
srliw x16, x18, 31
li x9, 2415919047
lw x20, 8(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x15, x16, 589
c.andi x15, 1
fcvt.lu.d x18, f18, rtz
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 2(x11)
fmv.x.d x15, f14
csrrs x17, fflags, x0
c.li x15, -5
fmv.x.d x17, f16
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x17, -1061
fsub.d f18, f13, f20, dyn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x20, fflags, x0
li x11, 2415919032
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x16, (x11)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x19, 323584
fcvt.l.s x14, f16, dyn
csrrs x17, fflags, x0
li x9, 2415919070
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x14, (x9)
subw x19, x17, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 37
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x20, (x10)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x10, 2415919044
lbu x13, 11(x10)
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
mulh x18, x17, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x16, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x8)
li x10, 2415919061
amominu.d x17, x16, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x15, (x11)
fminm.d f13, f19, f14
csrrs x14, fflags, x0
fcvt.d.s f19, f20
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x15, x18, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x16
c.ebreak
fence.i
fcvt.s.l f17, x13, rup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x15, x14, (x9)
sh2add x14, x15, x20
binv x16, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, 18
fli.s f16, 0.625
csrrs x15, fflags, x0
li x9, 2415919057
amomin.d.aq x13, x13, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f16, f17, f17, f19, rmm
csrrs x18, fflags, x0
fleq.d x16, f14, f17
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x19, x15
sraiw x13, x13, 15
fli.d f15, 0x1.0p-16
csrrs x14, fflags, x0
sltu x14, x18, x19
fcvt.w.d x16, f13, dyn
csrrs x15, fflags, x0
fmv.x.d x15, f14
csrrs x15, fflags, x0
c.andi x13, -16
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
or x16, x15, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x17, (x11)
fltq.s x19, f20, f15
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
fence.i
c.li x14, -13
bext x14, x19, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x2, 2415919062
c.swsp x20, 16(sp)
fence.i
li x10, 2415919046
amoxor.d.aqrl x19, x14, (x10)
li x10, 2415919069
amoor.d.rl x15, x17, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x14, (x8)
fli.d f15, 0.25
csrrs x19, fflags, x0
sh1add x18, x14, x17
binvi x14, x14, 3
zext.h x13, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 48
li x19, 0 # SDModel boundary_value: integer boundary operand
and x16, x19, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x14
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x10)
lui x13, 667648
fcvt.d.wu f18, x13
csrrs x19, fflags, x0
li x9, 2415919039
ld x20, 5(x9)
li x10, 2415919034
amomax.w.rl x16, x16, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x9, 2415919069
li x20, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x14, (x9)
li x11, 2415919063
lw x16, 0(x11)
fence.i
c.or x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x16
slliw x16, x20, 1
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 4(x12)
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x10)
li x12, 2415919040
amoor.d.aq x18, x20, (x12)
c.li x15, -27
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x17, 52
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 48
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x13
sraiw x17, x19, 20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x18, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
c.add x18, x17
li x10, 2415919040
lbu x18, 4(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 16(x11)
mulh x15, x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
sh3add x15, x17, x14
c.mv x14, x19
fcvt.wu.s x19, f17, rdn
csrrs x18, fflags, x0
c.addiw x13, -29
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
minu x18, x20, x13
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x16
fmin.s f17, f13, f13
csrrs x19, fflags, x0
fmin.d f18, f15, f14
csrrs x13, fflags, x0
fmul.s f19, f16, f13, rdn
csrrs x20, fflags, x0
ctzw x17, x13
remuw x18, x14, x16
fcvt.s.lu f15, x15, dyn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 6(x11)
fcvt.d.l f17, x17, rdn
csrrs x17, fflags, x0
sext.b x13, x13
fsgnjn.d f20, f16, f19
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
rem x14, x16, x17
remw x16, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ir, r
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x11, 2415919035
sh x18, 12(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x16, x17, 1418
ctz x13, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19
li x9, 2415919055
sb x15, 2(x9)
add.uw x13, x20, x16
remw x13, x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rtz
csrrs x17, fflags, x0
li x10, 2415919033
fsd f20, 6(x10)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x16, (x12)
li x11, 2415919033
amominu.w.rl x13, x20, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fminm.d f20, f14, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -41307491753008214 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6946917656031614172 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpop x17, x14
bset x20, x16, x16
bclri x17, x19, 22
ori x20, x17, 451
fcvt.lu.d x19, f16, rtz
csrrs x20, fflags, x0
sll x19, x16, x15
fmadd.s f13, f17, f17, f13, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x20, x14, 1194
fround.s f14, f20, rup
csrrs x13, fflags, x0
remw x17, x17, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x15, (x11)
fence.tso
fcvt.wu.s x13, f15, dyn
csrrs x13, fflags, x0
fcvt.s.lu f18, x15, rtz
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f18, f19, f16, rne
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x19, fflags, x0
li x9, 2415919049
c.lw x14, 12(x9)
cpop x14, x15
fence iw, iow
fcvt.d.lu f15, x18, dyn
csrrs x15, fflags, x0
c.srli x13, 47
fcvt.wu.s x16, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 16(x11)
csrrs x13, fflags, x0
fclass.s x19, f19
csrrs x16, fflags, x0
li x11, 2415919035
amomin.d x20, x20, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x18
li x12, 2415919032
sw x14, 9(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
c.add x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f17, x15, rdn
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 1
fcvt.s.wu f17, x16, rmm
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x17
fsgnjx.d f19, f16, f19
csrrs x14, fflags, x0
li x8, 2415919060
amoxor.d x18, x14, (x8)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 6(x9)
fmsub.d f14, f13, f16, f20, dyn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x17, (x12)
li x11, 2415919045
c.ld x13, 16(x11)
li x9, 2415919069
fld f20, 8(x9)
csrrs x14, fflags, x0
c.xor x14, x14
fli.s f18, 0x1.0p-16
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
fcvt.d.l f13, x20, dyn
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x14
fence.i
c.srli x15, 59
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x13, 186
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fnmsub.s f17, f13, f14, f13, rtz
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 7(x8)
divuw x20, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919038
amoand.w.rl x14, x13, (x8)
fmin.d f18, f16, f20
csrrs x19, fflags, x0
srl x16, x20, x13
remuw x17, x15, x18
mul x16, x13, x15
clz x18, x16
and x17, x17, x18
c.andi x14, 10
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 13(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 8(x12)
ori x18, x19, -1387
fsqrt.d f16, f16, rmm
csrrs x20, fflags, x0
fnmadd.s f13, f17, f17, f19, rmm
csrrs x14, fflags, x0
fmaxm.d f18, f16, f18
csrrs x16, fflags, x0
li x11, 2415919063
lw x15, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x13, x20, x16
fltq.d x19, f14, f16
csrrs x15, fflags, x0
li x8, 2415919066
lwu x14, 4(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x16, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x20, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x20, x15, 31
fli.s f14, 1.25
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x13, x14, x18
fle.s x18, f14, f16
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x20, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x17, x14
li x12, 2415919051
c.sd x13, 8(x12)
fcvt.s.w f17, x20, dyn
csrrs x17, fflags, x0
fmadd.d f18, f19, f16, f20, dyn
csrrs x19, fflags, x0
xori x15, x14, -1041
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x19, x15
fcvt.l.d x17, f15, rtz
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x15, x20, x15
fmv.w.x f14, x17
csrrs x20, fflags, x0
sraiw x18, x16, 16
add x13, x18, x17
mul x15, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f19, f17, f14, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.d f15, f19, rne
csrrs x16, fflags, x0
fleq.d x16, f18, f18
csrrs x13, fflags, x0
fcvt.s.d f13, f15, rmm
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x16
li x10, 2415919044
sb x15, 6(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x19
and x20, x13, x16
srai x13, x13, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x13
froundnx.d f15, f18, dyn
csrrs x14, fflags, x0
minu x14, x17, x15
c.ebreak
li x9, 2415919056
c.sd x14, 0(x9)
fmaxm.d f15, f17, f15
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x18, x17
csrrwi x13, frm, 10
clzw x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 3(x9)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x15
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x17, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x16
fmadd.s f13, f18, f14, f17, dyn
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
li x11, 2415919061
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x17, fflags, x0
clz x20, x15
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 13(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x13
fround.d f18, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x17
or x14, x17, x20
zext.h x19, x19
c.ebreak
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 7(x10)
li x10, 2415919037
amomin.d x17, x20, (x10)
fcvt.d.w f13, x14
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x17, 1006
c.slli x17, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919069
c.sdsp x19, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x18, fflags, x0
fcvt.lu.s x18, f20, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -823
fence.tso
fdiv.s f19, f20, f19, rne
csrrs x16, fflags, x0
fadd.s f15, f18, f16, dyn
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x16, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1307381269173236580
csrrw x14, time, x17
fadd.d f14, f16, f17, dyn
csrrs x18, fflags, x0
fcvt.d.lu f18, x18, dyn
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 1446
fround.d f20, f19, rne
csrrs x19, fflags, x0
mulw x20, x14, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x20
li x10, 2415919055
amoor.d x15, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x20
bclri x20, x18, 25
fcvt.w.s x13, f15, dyn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x15
srl x16, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, dyn
csrrs x14, fflags, x0
fminm.s f14, f20, f18
csrrs x14, fflags, x0
fcvt.s.wu f16, x14, rdn
csrrs x18, fflags, x0
li x10, 2415919046
li x20, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x14, (x10)
c.slli x18, 62
c.nop
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x15
li x8, 2415919039
amoxor.d.aq x13, x17, (x8)
srliw x18, x13, 16
froundnx.s f17, f16, rmm
csrrs x18, fflags, x0
fmv.x.d x13, f16
csrrs x20, fflags, x0
c.ebreak
li x15, -669318870072948452
csrrw x17, dscratch0, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x17
fltq.d x13, f17, f17
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
fle.s x20, f15, f15
csrrs x14, fflags, x0
li x9, 2415919065
lb x20, 11(x9)
div x17, x15, x13
sext.h x20, x14
sltu x18, x13, x13
sh2add x15, x19, x19
fmadd.s f20, f14, f19, f18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rne
csrrs x18, fflags, x0
fsgnjx.s f17, f17, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x15, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x15
srai x17, x19, 54
slti x14, x13, 781
li x9, 2415919068
lh x19, 13(x9)
fli.s f20, 32768.0
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 24
c.lui x18, 0xffff3
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
clz x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x18, 13
li x8, 2415919061
lbu x13, 1(x8)
mulh x15, x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctzw x17, x15
bexti x17, x13, 30
fleq.s x18, f15, f13
csrrs x14, fflags, x0
fdiv.s f16, f14, f20, rne
csrrs x17, fflags, x0
fcvt.l.d x15, f17, dyn
csrrs x18, fflags, x0
c.srli x14, 59
fsgnjn.s f18, f13, f13
csrrs x20, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x11)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x13
fence.i
and x19, x17, x13
li x11, 2415919035
amomin.w.aq x20, x18, (x11)
c.slli x16, 52
c.xor x13, x13
li x8, 2415919038
lwu x13, 16(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.s.wu f14, x17, rdn
csrrs x17, fflags, x0
cpopw x18, x20
li x12, 2415919043
lh x19, 9(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x20, (x8)
add x19, x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x13, fflags, x0
c.addiw x17, -29
ctz x15, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fcvt.wu.s x14, f15, rne
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x20
fence.i
c.mv x15, x19
subw x14, x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x17, x13
fnmsub.d f19, f20, f18, f19, rdn
csrrs x16, fflags, x0
fclass.s x17, f15
csrrs x16, fflags, x0
li x10, 2415919038
amoxor.w.rl x16, x20, (x10)
li x8, 2415919049
amomin.d.rl x14, x19, (x8)
c.srli x14, 37
xor x20, x19, x13
binv x18, x19, x16
subw x16, x13, x19
fcvt.d.l f18, x13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f16, f16
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 15(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
add x17, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x9)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 2(x10)
maxu x16, x15, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
max x20, x16, x17
fmax.s f14, f20, f16
csrrs x20, fflags, x0
flt.s x14, f14, f15
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fle.d x18, f14, f17
csrrs x20, fflags, x0
fnmsub.d f16, f16, f19, f19, rdn
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x17, x18
fcvt.s.l f13, x20, rup
csrrs x20, fflags, x0
li x11, 2415919072
c.sw x15, 12(x11)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f14, f16
csrrs x19, fflags, x0
li x12, 2415919052
ld x19, 14(x12)
c.addw x14, x13
fcvt.wu.d x14, f19, rtz
csrrs x20, fflags, x0
cpop x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fnmsub.s f18, f20, f13, f16, rdn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x19, x18, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x15, (x12)
fsgnj.s f15, f13, f18
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x13
fence.i
sraw x17, x20, x19
fsgnj.s f15, f17, f17
csrrs x20, fflags, x0
fmv.w.x f14, x18
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x18, (x9)
li x2, 2415919063
c.lwsp x13, 4(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x15
fnmsub.s f17, f19, f13, f16, dyn
csrrs x15, fflags, x0
fleq.d x19, f13, f13
csrrs x15, fflags, x0
c.or x15, x14
fdiv.d f18, f16, f17, rup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
fcvt.d.w f19, x13
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x15, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x15, 1602
fdiv.s f16, f14, f13, dyn
csrrs x13, fflags, x0
fence.i
fence.i
fcvt.wu.d x18, f19, dyn
csrrs x14, fflags, x0
fsqrt.d f17, f20, dyn
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 14(x12)
csrrs x13, fflags, x0
fleq.d x14, f14, f16
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x14
fcvt.l.d x18, f20, rtz
csrrs x15, fflags, x0
fdiv.d f15, f14, f15, rne
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 968944463 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2969006539 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f17, f13, f16, rne
csrrs x16, fflags, x0
fli.d f19, 0.25
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x13, x13, x15
fdiv.d f13, f13, f18, rne
csrrs x15, fflags, x0
li x9, 2415919034
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x16, (x9)
c.lui x19, 0x1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919041
lbu x19, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rmm
csrrs x16, fflags, x0
fnmadd.d f20, f13, f14, f16, rne
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 2(x12)
csrrs x15, fflags, x0
fsgnjx.d f20, f16, f13
csrrs x19, fflags, x0
li x10, 2415919053
lb x20, 12(x10)
sll x14, x13, x15
ori x13, x16, 639
li x8, 2415919072
amoor.d.aqrl x19, x18, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x15, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x19, 32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x19, (x11)
fminm.d f19, f13, f13
csrrs x15, fflags, x0
fmaxm.d f17, f14, f16
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 26
fsgnj.d f16, f17, f18
csrrs x18, fflags, x0
li x11, 2415919058
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x17, (x11)
sh3add x20, x17, x18
slli x15, x14, 33
sltiu x19, x20, 559
fcvt.lu.s x15, f20, dyn
csrrs x18, fflags, x0
li x2, 2415919064
c.sdsp x18, 8(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 1
fleq.s x14, f14, f19
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x20, x15, -1251
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 4(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919034
lh x17, 5(x11)
fltq.s x14, f19, f14
csrrs x16, fflags, x0
fclass.s x17, f13
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x15, x15
sub x14, x19, x14
remuw x15, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x20, f15, f13
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x15, (x8)
bclr x15, x16, x14
minu x20, x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x15, fflags, x0
li x10, 2415919055
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x20, (x10)
sra x18, x13, x19
c.ebreak
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x18, (x9)
fclass.s x17, f17
csrrs x18, fflags, x0
froundnx.s f19, f14, rne
csrrs x20, fflags, x0
li x9, 2415919054
amoand.d.aqrl x15, x19, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x15, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x17, x18
c.addi x20, 11
srai x17, x18, 36
fmax.s f14, f19, f13
csrrs x18, fflags, x0
fence.i
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x12)
csrrs x19, fflags, x0
csrrsi x20, time, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 17
c.nop
max x18, x13, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f16, x15, dyn
csrrs x18, fflags, x0
srli x16, x20, 14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x19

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