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
li x13, 0xcee02f09d3ad3251
li x14, 0x4eeaf4ceb0c885d
li x15, 0x7bd03c2029b84bad
li x16, 0xbbe4172acd15d512
li x17, 0x656850b0d15a4a5c
li x18, 0xee05d31422ef3fb2
li x19, 0xeb113f6199fa1e5e
li x20, 0xe12d70d0398e2a23
li x8, 0x425a36f23dde5ece
fmv.d.x f13, x8
li x8, 0x2171338a7973989a
fmv.d.x f14, x8
li x8, 0x7d99dafa3ad6f477
fmv.d.x f15, x8
li x8, 0xa6edc9f63d4ea810
fmv.d.x f16, x8
li x8, 0xfd107215dbf87d80
fmv.d.x f17, x8
li x8, 0xb8769470c137ab6f
fmv.d.x f18, x8
li x8, 0xff16b5d538ae84d0
fmv.d.x f19, x8
li x8, 0xa3368bde8f64f1b0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x31a87f303bc11004
sd x10, 0(x9)
li x10, 0x4672dd15256b4c32
sd x10, 8(x9)
li x10, 0x12e0742669bff953
sd x10, 16(x9)
li x10, 0x34105739c7013239
sd x10, 24(x9)
li x10, 0x764b5d823dbede43
sd x10, 32(x9)
li x10, 0x94aa6cf5b6354d80
sd x10, 40(x9)
li x10, 0x8f54e0ebd35f18ea
sd x10, 48(x9)
li x10, 0xc8d4a44cc7889bf4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 1331
fmaxm.d f19, f18, f19
csrrs x20, fflags, x0
fnmsub.s f14, f20, f20, f16, rmm
csrrs x20, fflags, x0
fsgnj.d f20, f18, f18
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 29
fcvt.s.wu f15, x14, rdn
csrrs x17, fflags, x0
c.lui x16, 0xf
fmv.x.d x13, f19
csrrs x19, fflags, x0
div x15, x14, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
fli.d f20, 0.75
csrrs x17, fflags, x0
c.lui x20, 0xd
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x17, (x11)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x16
c.add x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x16, x15, -1994
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x13, f20, f15
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 10(x10)
mulh x14, x20, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fcvt.w.s x18, f14, dyn
csrrs x20, fflags, x0
andi x15, x18, 29
csrrwi x15, dpc, 15
mulhsu x16, x15, x18
fence.i
c.andi x15, 18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
sh3add.uw x19, x18, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
max x17, x14, x18
fclass.d x16, f16
csrrs x14, fflags, x0
fsgnjn.s f15, f20, f16
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x10)
sll x20, x13, x15
fnmsub.d f20, f20, f17, f15, rup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x19
fence.i
sext.h x16, x19
xori x15, x19, 1496
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
fence.i
li x12, 2415919067
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x17, (x12)
sh2add.uw x16, x16, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 37
li x10, 2415919046
amoand.d x17, x19, (x10)
li x2, 2415919060
c.lwsp x19, 8(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 2(x10)
c.mv x17, x13
addiw x13, x16, 1615
orc.b x17, x16
li x12, 2415919045
amoxor.w.aqrl x17, x13, (x12)
c.ebreak
fleq.d x16, f18, f18
csrrs x14, fflags, x0
binv x20, x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 13
fmaxm.s f18, f16, f15
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x15, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x18
c.addw x15, x13
fli.d f19, 2.5
csrrs x14, fflags, x0
srai x16, x14, 9
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x13, x15, x19
li x11, 2415919062
amoand.d.aqrl x20, x16, (x11)
fcvt.s.lu f15, x17, rne
csrrs x14, fflags, x0
fminm.s f17, f16, f14
csrrs x17, fflags, x0
bext x20, x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 0(x8)
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x13
li x12, 2415919062
c.ld x13, 0(x12)
feq.s x16, f20, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x15, x17, 10
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x13, (x11)
fltq.s x20, f14, f14
csrrs x17, fflags, x0
fltq.s x19, f16, f17
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x11)
csrrs x19, fflags, x0
fli.d f18, 8.0
csrrs x16, fflags, x0
fminm.d f17, f14, f14
csrrs x13, fflags, x0
c.sub x13, x13
c.li x13, -12
li x9, 2415919064
lhu x20, 2(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x15, (x8)
c.addi16sp sp, 16
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919056
amoxor.d.aqrl x16, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3665188269 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2878615223 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence ior, w
c.ebreak
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 16(x9)
add.uw x14, x16, x16
fclass.d x13, f18
csrrs x13, fflags, x0
fmin.d f16, f17, f19
csrrs x16, fflags, x0
li x9, 2415919039
sb x16, 4(x9)
fclass.s x15, f16
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x14, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -218
fcvt.w.s x15, f18, rdn
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x13, x19, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x18, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x13
feq.s x18, f14, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919063
c.ldsp x19, 16(sp)
bext x13, x20, x15
li x11, 2415919046
lh x20, 10(x11)
fmax.d f20, f19, f19
csrrs x16, fflags, x0
and x18, x14, x18
c.sub x14, x14
fnmadd.d f14, f16, f20, f20, dyn
csrrs x20, fflags, x0
bseti x13, x19, 36
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x15
fence r, or
li x11, 2415919035
amoadd.d.aq x16, x20, (x11)
fli.s f20, 1.25
csrrs x18, fflags, x0
fli.d f14, -1.0
csrrs x17, fflags, x0
fsgnjn.s f15, f20, f19
csrrs x15, fflags, x0
froundnx.s f20, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919069
lhu x15, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x17, x20, 18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x18, x18, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919042
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x10)
fmadd.d f13, f16, f13, f16, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 8
fleq.d x14, f15, f20
csrrs x14, fflags, x0
li x2, 2415919067
c.swsp x15, 0(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 0(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x14
bexti x17, x17, 14
c.slli x18, 53
li x10, 2415919037
amominu.d x17, x18, (x10)
c.srai x13, 34
fcvt.d.lu f20, x15, dyn
csrrs x18, fflags, x0
li x10, 2415919058
amomaxu.w x13, x13, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x18
zext.h x16, x18
fnmsub.s f19, f14, f15, f15, rup
csrrs x20, fflags, x0
fclass.d x19, f13
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fsub.d f16, f19, f13, rtz
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x19, x18, x17
sraw x16, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x17, fflags, x0
fmax.s f17, f15, f16
csrrs x19, fflags, x0
li x10, 2415919042
amoadd.d.rl x14, x17, (x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x18, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
maxu x15, x15, x19
c.li x14, 6
sh1add x17, x16, x15
max x13, x15, x13
sraw x20, x13, x13
sra x15, x20, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 23
li x10, 2415919072
lh x15, 14(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919045
lh x15, 5(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x14, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
fmsub.s f18, f19, f20, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x12)
divw x15, x16, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x15
fmsub.d f17, f18, f19, f13, rtz
csrrs x15, fflags, x0
fcvt.s.wu f17, x15, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3096476277745879526 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7004380643647284153 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x18, 14
fcvt.d.wu f14, x14
csrrs x14, fflags, x0
fle.d x15, f17, f15
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, rtz
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x19
bseti x19, x16, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fltq.s x17, f15, f13
csrrs x16, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x18, x13
fadd.d f16, f18, f19, rtz
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
or x13, x18, x16
cpop x17, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
fmaxm.s f13, f19, f15
csrrs x16, fflags, x0
li x8, 2415919049
amomin.d.aqrl x17, x20, (x8)
li x20, -1057023156021985217
csrrs x20, mtval2, x20
fsgnj.d f13, f14, f16
csrrs x14, fflags, x0
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x17, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3369239457 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919063
sh x14, 15(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919072
flw f20, 12(x12)
csrrs x20, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 12
li x12, 2415919055
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x16, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x17, fflags, x0
fadd.d f20, f13, f17, rup
csrrs x16, fflags, x0
fmaxm.s f14, f18, f14
csrrs x13, fflags, x0
add x15, x17, x15
sext.b x13, x15
fcvt.s.lu f15, x19, dyn
csrrs x17, fflags, x0
li x11, 2415919059
sb x18, 10(x11)
fcvt.w.d x20, f13, rup
csrrs x14, fflags, x0
li x10, 2415919069
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x13, (x10)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x10)
fnmadd.s f20, f13, f14, f13, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x20, x16
sh1add x19, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x19, x17, x20
flt.s x13, f17, f19
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 16(x9)
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fsgnj.s f18, f17, f13
csrrs x13, fflags, x0
fli.s f14, 0.25
csrrs x18, fflags, x0
li x10, 2415919045
amominu.d.rl x15, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f15, x17
csrrs x13, fflags, x0
fence.i
li x2, 2415919037
c.lwsp x13, 0(sp)
fcvt.d.wu f15, x14
csrrs x16, fflags, x0
rem x18, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x17, fflags, x0
csrrwi x15, mtval, 25
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
bset x18, x19, x16
zext.h x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
min x15, x16, x19
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 9(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 325
li x11, 2415919071
lw x19, 3(x11)
sh1add x14, x13, x20
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rtz
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x17
bseti x19, x20, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 18
srai x15, x14, 7
bclr x17, x14, x13
fcvt.d.lu f16, x13, rup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x15, x18, x18
li x8, 2415919054
amoadd.d.rl x20, x19, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x13, x15
li x10, 2415919050
fsd f18, 1(x10)
csrrs x14, fflags, x0
addw x15, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
max x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919070
c.sdsp x19, 0(sp)
li x12, 2415919042
amomaxu.w.rl x17, x17, (x12)
fsqrt.d f15, f15, rne
csrrs x19, fflags, x0
srlw x15, x15, x15
fmaxm.d f17, f16, f19
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x19
sh3add x15, x15, x13
froundnx.s f19, f14, dyn
csrrs x17, fflags, x0
fmul.d f16, f14, f19, rmm
csrrs x18, fflags, x0
slt x19, x13, x19
feq.s x20, f13, f16
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x13, fflags, x0
li x16, 79
csrrs x15, fcsr, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x13, (x10)
fmv.x.d x18, f19
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x18, fflags, x0
li x12, 2415919064
fld f19, 5(x12)
csrrs x18, fflags, x0
c.li x18, -24
fcvt.d.lu f20, x20, rmm
csrrs x19, fflags, x0
c.lui x17, 0xfffe3
sraw x18, x18, x18
fcvt.d.l f16, x18, dyn
csrrs x16, fflags, x0
fmaxm.s f14, f19, f19
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1540
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x9, 2415919040
c.sd x13, 16(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
c.sub x14, x13
fnmadd.s f16, f20, f14, f18, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 25
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f16, x14
csrrs x19, fflags, x0
fminm.d f17, f13, f19
csrrs x17, fflags, x0
cpop x16, x14
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x15
sltiu x14, x17, -1442
sext.b x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x13, 458
remu x17, x19, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x20
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 6(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x20, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rdn
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x16
sraw x15, x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x20, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x19, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmax.d f20, f14, f20
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x16
fclass.s x18, f20
csrrs x15, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x20, 20
fle.d x18, f20, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x14
li x10, 2415919051
flw f17, 13(x10)
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x15, x19
fsgnjx.s f20, f14, f19
csrrs x17, fflags, x0
fmsub.d f18, f19, f19, f13, rmm
csrrs x13, fflags, x0
fdiv.s f18, f16, f20, rne
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x19, fflags, x0
bclr x18, x19, x13
fadd.s f15, f17, f13, rup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
addiw x20, x18, -1536
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x19, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rmm
csrrs x17, fflags, x0
sll x18, x17, x17
c.li x18, -13
li x8, 2415919044
amomaxu.w.rl x18, x17, (x8)
srli x18, x19, 10
li x11, 2415919035
amoswap.w.aq x18, x14, (x11)
mulhu x14, x15, x18
c.sub x14, x15
fle.d x18, f15, f15
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x13
li x10, 2415919032
c.lw x14, 12(x10)
li x12, 2415919037
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x17, (x12)
c.ebreak
bseti x15, x19, 23
mulhsu x13, x17, x18
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x10)
clz x17, x17
add.uw x17, x15, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x16
feq.s x16, f15, f14
csrrs x17, fflags, x0
fnmadd.d f20, f20, f15, f20, dyn
csrrs x14, fflags, x0
cpopw x14, x17
fround.s f16, f13, rup
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x20
fence.i
sltiu x15, x17, 56
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 8
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 10(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x14, x18
c.sub x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x13, -6966172503778963295
csrrw x13, mtval, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x15, (x9)
fsgnj.s f20, f20, f19
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x19
fence.i
li x11, 2415919053
amoxor.w x20, x17, (x11)
li x8, 2415919066
amomaxu.d.aq x14, x16, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x14
fltq.s x16, f20, f13
csrrs x17, fflags, x0
fli.s f14, 0x1.0p-7
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x19, x13, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x16, x14, 1284
li x9, 2415919035
amoswap.d x14, x18, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
slt x16, x15, x17
binvi x13, x15, 27
li x2, 2415919067
c.swsp x18, 16(sp)
fsub.d f18, f15, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x8)
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 25
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x15, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, 15
c.addi16sp sp, 16
c.subw x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x13, f14, f15
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x19, fflags, x0
li x8, 2415919052
sd x17, 2(x8)
fcvt.d.lu f15, x15, rtz
csrrs x19, fflags, x0
addi x19, x19, -235
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x14, (x8)
li x13, -105508760081710010
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srli x15, x13, 51
ori x16, x14, 39
c.lui x19, 0xffff2
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 6(x9)
csrrs x20, fflags, x0
lui x17, 802816
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rmm
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
csrrsi x13, frm, 20
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x13, x18, 22
fminm.s f16, f16, f16
csrrs x19, fflags, x0
fleq.d x17, f13, f19
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x16, (x12)
fmaxm.d f17, f18, f16
csrrs x19, fflags, x0
lui x14, 0
remu x14, x20, x19
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 5(x11)
csrrs x19, fflags, x0
fminm.d f20, f14, f20
csrrs x16, fflags, x0
li x9, 2415919062
c.sd x14, 0(x9)
fmaxm.s f17, f15, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x13, (x11)
c.addi16sp sp, 16
fmin.s f14, f14, f14
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x16
li x10, 2415919049
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x16, (x10)
sh2add x15, x17, x14
fmadd.s f17, f15, f16, f14, rup
csrrs x16, fflags, x0
c.addw x15, x14
fnmsub.s f17, f20, f14, f14, dyn
csrrs x16, fflags, x0
c.lui x15, 0xfffe1
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x13, fflags, x0
li x9, 2415919063
ld x19, 14(x9)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
c.addi16sp sp, 16
sh1add x20, x15, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x14, (x8)
addiw x15, x20, 966
c.nop
fleq.d x15, f19, f17
csrrs x14, fflags, x0
fleq.d x13, f19, f17
csrrs x14, fflags, x0
divw x14, x13, x19
csrrwi x13, mtval2, 2
li x9, 2415919049
amoor.d.aqrl x20, x19, (x9)
li x12, 2415919063
fsw f20, 3(x12)
csrrs x17, fflags, x0
fmaxm.s f19, f17, f19
csrrs x19, fflags, x0
remuw x20, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f19, f15, f14
csrrs x19, fflags, x0
li x11, 2415919059
amoxor.d.rl x17, x20, (x11)
li x8, 2415919069
amomin.d.aqrl x18, x13, (x8)
li x10, 2415919059
fsw f17, 1(x10)
csrrs x15, fflags, x0
fcvt.s.d f16, f14, rne
csrrs x16, fflags, x0
sllw x17, x17, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x19
lui x13, 626688
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f14, x20, rtz
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x20, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srli x18, x18, 56
addiw x17, x13, 690
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x14, x14
clz x15, x19
fminm.d f14, f17, f20
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
fltq.s x13, f16, f18
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919068
c.sdsp x20, 8(sp)
or x18, x13, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 16(x11)
li x8, 2415919040
amoxor.w.aq x16, x14, (x8)
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 34
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x14, fflags, x0
fcvt.d.lu f13, x17, dyn
csrrs x16, fflags, x0
cpopw x20, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x13, x19, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x20, x20, -1453
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x17, x17, 29
sh2add x13, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x14, 3
remuw x19, x13, x13
fcvt.wu.d x14, f16, rup
csrrs x15, fflags, x0
fence.i
srlw x13, x19, x14
fsqrt.d f15, f20, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1506967703176770200 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 574
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x8)
li x11, 2415919063
amoadd.d x14, x19, (x11)
fcvt.d.lu f17, x19, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919035
sw x18, 8(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x19, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f13, f19, f19
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x15, x18
li x11, 2415919067
flw f19, 4(x11)
csrrs x19, fflags, x0
fcvt.d.wu f19, x17
csrrs x14, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
add x14, x20, x13
fcvt.w.d x19, f16, dyn
csrrs x17, fflags, x0
li x11, 2415919047
lh x18, 14(x11)
fdiv.d f15, f18, f19, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x19, x13, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x19, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x13, (x12)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 4(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2979471956302558399 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6716008598316460852 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919036
lbu x13, 13(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f16, f14
csrrs x15, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 6(x9)
divu x16, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x18, x17, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x20, (x9)
c.addi16sp sp, 16
fcvt.s.l f14, x20, dyn
csrrs x14, fflags, x0
li x8, 2415919066
fld f20, 15(x8)
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x19
fli.d f14, -1.0
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x15
li x10, 2415919057
sb x15, 13(x10)
fmv.x.d x13, f14
csrrs x16, fflags, x0
fmaxm.s f18, f20, f18
csrrs x20, fflags, x0
sext.b x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x13, x19, x14
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x13
c.add x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x16, f16, f19
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x14
sltiu x17, x15, 161
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919054
amoxor.w x15, x13, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 11(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 30
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -15
fmv.x.w x17, f19
csrrs x14, fflags, x0
add.uw x17, x20, x16
li x10, 2415919049
lw x15, 13(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x19, 1543
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 13(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f18, f16
csrrs x20, fflags, x0
c.and x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x18, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x20, 989
fence.i
fence io, ow
li x8, 2415919067
lb x17, 10(x8)
li x12, 2415919063
c.ld x14, 16(x12)
fence.i
fence.i
min x20, x13, x20
li x8, 2415919061
fsd f20, 11(x8)
csrrs x19, fflags, x0
fmaxm.d f19, f15, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x14, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x18, x16, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x12)
sh2add.uw x19, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x13, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x17, x14
c.addi16sp sp, 16
li x11, 2415919061
amoxor.w.aq x18, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
clz x19, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rmm
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x19, x19
bclri x19, x18, 51
fcvt.l.s x15, f15, rup
csrrs x15, fflags, x0
fcvt.wu.d x13, f20, rup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x20, 36
fadd.d f19, f16, f13, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 9(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x20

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