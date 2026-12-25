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
li x13, 0x5f56461dde5f543a
li x14, 0x6edca290a4b3192b
li x15, 0x5c14ba3e3e67281c
li x16, 0x6f32cb0631b8cdee
li x17, 0xc8da3e074daad898
li x18, 0x4163b60677cfcc2
li x19, 0x3f6401262c074cd4
li x20, 0x8c86da95264c2ddd
li x8, 0x418b9ea4c5564c56
fmv.d.x f13, x8
li x8, 0xe55f12130c6fe680
fmv.d.x f14, x8
li x8, 0x965e1c49ddc38cac
fmv.d.x f15, x8
li x8, 0xe49006ad8ddad616
fmv.d.x f16, x8
li x8, 0x71d96f244e692230
fmv.d.x f17, x8
li x8, 0xfc5e11a93e2640f3
fmv.d.x f18, x8
li x8, 0x311067476c7fd6af
fmv.d.x f19, x8
li x8, 0x62c81d2939442e6e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3df748e36ed70127
sd x10, 0(x9)
li x10, 0xdc6bf2e1d299c3a3
sd x10, 8(x9)
li x10, 0x31d828bf4b8a86dc
sd x10, 16(x9)
li x10, 0x8ad909b6915a75b
sd x10, 24(x9)
li x10, 0xf29b2fd063e383e3
sd x10, 32(x9)
li x10, 0x631b16116d7fbfbb
sd x10, 40(x9)
li x10, 0x34b4ed8c1971689c
sd x10, 48(x9)
li x10, 0xc44594611bf4058f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x11, 2415919069
amoadd.d.aq x17, x14, (x11)
li x12, 2415919049
amoxor.w.rl x13, x14, (x12)
lui x19, 827392
li x11, 2415919068
amoand.w.rl x17, x14, (x11)
sh2add.uw x16, x13, x19
fmsub.s f20, f19, f19, f14, dyn
csrrs x13, fflags, x0
li x9, 2415919047
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x19, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
min x18, x19, x13
divuw x18, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 136
bext x19, x18, x17
flt.d x20, f16, f13
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x15, fflags, x0
li x11, 2415919052
amomax.w.aq x15, x17, (x11)
li x19, 3
csrrw x18, frm, x19
feq.s x14, f18, f18
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f18, 32768.0
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 854
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x20
feq.d x16, f18, f13
csrrs x13, fflags, x0
andi x16, x15, 56
c.xor x13, x15
li x2, 2415919058
c.lwsp x17, 12(sp)
fle.s x20, f15, f20
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919042
sd x16, 6(x11)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 16(x8)
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 7(x12)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 12(x11)
fle.d x18, f19, f15
csrrs x15, fflags, x0
slliw x20, x18, 3
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 8(x9)
fcvt.w.d x14, f15, rmm
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x16
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 2(x12)
fmax.d f20, f17, f16
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x11)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
bclri x17, x14, 42
fleq.s x18, f19, f16
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x17
sltiu x13, x16, -227
sh1add x15, x19, x16
fmin.s f19, f15, f15
csrrs x15, fflags, x0
fcvt.wu.s x14, f20, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0x7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5980844090604539102 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2811509752143614028 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x17, mscratch, 0
fmv.w.x f19, x16
csrrs x17, fflags, x0
sra x18, x15, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
or x15, x13, x19
fmaxm.s f17, f17, f19
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x15, x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x18
li x9, 2415919063
li x14, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x14, (x9)
fnmsub.s f16, f20, f20, f18, dyn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 1724
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x15
fmul.d f19, f19, f19, dyn
csrrs x17, fflags, x0
fnmsub.s f19, f14, f17, f19, dyn
csrrs x20, fflags, x0
c.xor x13, x13
sll x16, x15, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x15, (x8)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x19
sub x19, x13, x14
li x11, 2415919066
fsd f13, 1(x11)
csrrs x19, fflags, x0
fmadd.d f14, f18, f20, f17, rdn
csrrs x13, fflags, x0
c.subw x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rne
csrrs x20, fflags, x0
flt.d x19, f20, f18
csrrs x13, fflags, x0
fnmsub.d f17, f14, f19, f13, rmm
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919038
sd x16, 9(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x12, 2415919054
amoadd.w.aq x18, x13, (x12)
fround.s f13, f14, rdn
csrrs x16, fflags, x0
sext.b x19, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x18, (x8)
fsqrt.s f18, f17, rup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x17, x17
li x9, 2415919054
lw x19, 2(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919061
amoadd.d x19, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x16, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f18, f19, f17
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x13, (x9)
binvi x19, x20, 9
fclass.d x13, f18
csrrs x16, fflags, x0
li x10, 2415919059
sd x16, 7(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulw x20, x19, x18
li x12, 2415919042
amoadd.d.aqrl x17, x16, (x12)
fmin.s f16, f18, f18
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919058
amomin.w.aq x20, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x16, x19, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x12, 2415919048
c.sw x13, 12(x12)
fmul.d f19, f15, f14, rne
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x20
fli.d f14, min
csrrs x14, fflags, x0
fle.s x15, f13, f13
csrrs x20, fflags, x0
froundnx.d f14, f17, dyn
csrrs x18, fflags, x0
c.srai x13, 51
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 12(x12)
fcvt.s.lu f18, x16, rup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x20, x15, (x8)
fcvt.d.lu f17, x14, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
or x14, x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x15, (x11)
li x9, 2415919040
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x13, (x9)
sext.h x13, x13
li x9, 2415919036
fld f13, 5(x9)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919039
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x20, (x11)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 9(x11)
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x15, x15, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, rtz
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x13, (x10)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 8(x10)
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x15, (x11)
fence.i
li x17, 60
csrrw x17, fcsr, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x16, x17, 53
fmin.d f19, f15, f17
csrrs x18, fflags, x0
li x12, 2415919063
lb x14, 11(x12)
c.add x18, x16
fmsub.d f19, f18, f20, f20, rup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x15, (x9)
fdiv.s f15, f20, f19, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919047
c.sw x14, 12(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x16, (x8)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 4(x11)
c.li x18, 5
li x8, 2415919061
amoxor.w.aq x13, x13, (x8)
fcvt.w.s x18, f18, rtz
csrrs x18, fflags, x0
sltu x18, x15, x17
fmv.d.x f13, x19
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x13, x19, x18
flt.d x16, f13, f19
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x18
li x8, 2415919067
c.sd x14, 16(x8)
fdiv.s f17, f19, f19, rne
csrrs x20, fflags, x0
li x8, 2415919034
lb x20, 2(x8)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x17, 35
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 49
mulhsu x14, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x17
li x10, 2415919045
amoor.d x17, x13, (x10)
fdiv.s f20, f17, f17, rdn
csrrs x17, fflags, x0
flt.d x15, f16, f15
csrrs x16, fflags, x0
c.addi x14, 11
fmax.s f14, f14, f14
csrrs x16, fflags, x0
srliw x14, x18, 27
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x10)
csrrsi x13, frm, 2
li x8, 2415919032
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x14, (x8)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fnmadd.s f14, f14, f19, f17, rdn
csrrs x16, fflags, x0
max x19, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
c.li x13, 10
c.addiw x18, -25
bclr x15, x13, x19
mulh x20, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x17, x20, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x19, x17
mulh x18, x17, x20
li x11, 2415919066
lhu x18, 16(x11)
bext x20, x13, x14
feq.d x14, f14, f17
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x13, (x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x20, x16
fence o, r
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 34
sext.h x19, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x15, fflags, x0
li x11, 2415919059
amoadd.d.aqrl x16, x15, (x11)
orc.b x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x13, 32
divu x15, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x20, f16, dyn
csrrs x15, fflags, x0
c.sub x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 50
fsub.s f13, f17, f16, rtz
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 29
fmul.d f15, f18, f18, dyn
csrrs x17, fflags, x0
fcvt.lu.d x13, f16, dyn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x14
slti x20, x18, -186
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x18, (x9)
binvi x17, x17, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
divuw x13, x19, x17
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 13(x12)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fnmsub.d f15, f15, f16, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
sra x15, x18, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x20, (x8)
fcvt.lu.s x19, f14, rmm
csrrs x14, fflags, x0
bset x13, x14, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 16(x9)
csrrs x18, fflags, x0
fence.i
fence ow, rw
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f16, x17
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 9(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
li x9, 2415919055
fsw f15, 1(x9)
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
li x12, 2415919038
flw f13, 0(x12)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x17, x16, x13
li x12, 2415919034
amoadd.w x18, x16, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x14, fflags, x0
sllw x20, x13, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x14, f13, f13
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x18, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add x19, x14, x15
c.subw x15, x14
li x11, 2415919054
amoor.w.rl x13, x18, (x11)
fsgnjn.d f16, f19, f16
csrrs x18, fflags, x0
fclass.d x20, f17
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x17
slti x13, x16, 1830
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f15, 1.25
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x19, x20, -1667
sh2add x20, x15, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f19, f15, f15
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 8(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919037
fsw f20, 12(x11)
csrrs x19, fflags, x0
li x11, 2415919034
amoadd.d x16, x14, (x11)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x20
fmadd.d f18, f14, f19, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919050
amoand.w.rl x17, x18, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x20
fsgnjn.s f20, f18, f16
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x17, 410
srli x16, x15, 15
fmv.x.w x18, f18
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x20, (x8)
li x8, 2415919032
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x16, (x8)
c.mv x13, x13
xor x18, x20, x15
zext.h x18, x17
addi x13, x18, 537
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
sh3add.uw x16, x20, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x14, 9
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x18, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
or x15, x13, x15
andi x14, x14, 1857
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x18, x18
fmaxm.d f14, f13, f18
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x19, x20, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
ctz x14, x19
fltq.d x20, f19, f17
csrrs x13, fflags, x0
c.ebreak
fltq.s x15, f18, f15
csrrs x15, fflags, x0
li x10, 2415919036
amoadd.d.aqrl x15, x16, (x10)
c.srli x15, 58
fcvt.s.l f19, x19, dyn
csrrs x17, fflags, x0
slli.uw x20, x13, 5
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919063
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x17, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.add x19, x17
c.li x20, -25
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
feq.s x18, f18, f18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x13, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x16, f16, f16
csrrs x15, fflags, x0
c.ebreak
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x17, fflags, x0
li x12, 2415919035
c.lw x15, 16(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 58
fcvt.s.w f13, x17, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fcvt.l.s x18, f18, dyn
csrrs x15, fflags, x0
slliw x13, x19, 6
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x17, x15
c.li x20, -8
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, 1823
fence.i
mulhu x20, x19, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x18, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
slt x20, x16, x19
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3096813227 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1597044660 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
binvi x16, x19, 38
slli.uw x15, x14, 15
lui x17, 520192
fcvt.s.d f19, f17, rtz
csrrs x19, fflags, x0
fcvtmod.w.d x17, f17, rtz
csrrs x13, fflags, x0
sltiu x18, x20, 1051
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x13, x17, 60
mulw x13, x19, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x20, f14, rtz
csrrs x19, fflags, x0
bexti x15, x16, 47
mulh x13, x19, x16
fcvt.d.lu f16, x18, dyn
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, rup
csrrs x14, fflags, x0
li x14, 1
csrrs x19, frm, x14
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x13
li x11, 2415919072
lwu x20, 12(x11)
froundnx.d f19, f15, rtz
csrrs x15, fflags, x0
fclass.d x20, f15
csrrs x13, fflags, x0
fli.d f13, 128.0
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919063
sw x17, 4(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f20, 0.5
csrrs x20, fflags, x0
fadd.s f18, f19, f18, rmm
csrrs x17, fflags, x0
xor x16, x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x20, x15
fltq.d x15, f19, f13
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x18
fclass.d x13, f17
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f16, f19, f14
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x16, (x11)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 4(x12)
xor x16, x16, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1481
fmax.d f19, f16, f14
csrrs x14, fflags, x0
clzw x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 53
li x9, 2415919066
fsd f14, 8(x9)
csrrs x19, fflags, x0
fcvt.l.d x17, f15, dyn
csrrs x16, fflags, x0
fcvt.wu.d x18, f19, rdn
csrrs x17, fflags, x0
li x12, 2415919032
c.sd x15, 0(x12)
c.lui x14, 0xfffe1
li x11, 2415919070
c.sw x15, 8(x11)
bexti x14, x15, 21
bclri x20, x16, 22
fsgnjn.d f16, f18, f14
csrrs x16, fflags, x0
sub x20, x14, x19
rem x15, x14, x13
feq.s x14, f19, f16
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x18
fsqrt.d f19, f14, rup
csrrs x13, fflags, x0
bext x17, x17, x19
li x11, 2415919040
lh x16, 2(x11)
fle.d x13, f14, f16
csrrs x16, fflags, x0
mulh x19, x15, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
li x9, 2415919032
flw f14, 7(x9)
csrrs x15, fflags, x0
li x2, 2415919036
c.swsp x20, 12(sp)
bseti x13, x18, 56
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x17, (x10)
c.add x20, x13
fence r, rw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
sh3add x14, x14, x13
flt.s x13, f19, f16
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x15, x16
fli.s f14, 32768.0
csrrs x19, fflags, x0
fcvt.d.l f14, x13, rne
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x14
li x11, 2415919061
fsw f19, 2(x11)
csrrs x15, fflags, x0
fsqrt.s f15, f15, rup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x14, fflags, x0
fmaxm.s f19, f13, f18
csrrs x17, fflags, x0
li x10, 2415919068
lbu x14, 10(x10)
min x17, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x19, (x9)
c.lui x15, 0xffff8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x20, x15, x13
sh1add x13, x13, x17
slti x20, x16, 1739
lui x19, 344064
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f13, x16, rtz
csrrs x15, fflags, x0
c.and x13, x13
sh2add.uw x16, x13, x15
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919064
amoand.d.aq x20, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x14, f15, rtz
csrrs x19, fflags, x0
fsgnjx.s f19, f13, f13
csrrs x13, fflags, x0
li x10, 2415919067
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x15, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x14, 52
divu x17, x20, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x20, x18, x13
clz x13, x14
mulhu x17, x15, x13
fmaxm.s f17, f17, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fminm.s f16, f18, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 28
srlw x20, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x15, x18
fcvt.s.w f15, x20, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x15, x19, x15
fmv.x.w x13, f15
csrrs x13, fflags, x0
c.ebreak
li x12, 2415919038
amomin.w x13, x16, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rmm
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 4(x10)
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 5
li x9, 2415919072
lw x16, 10(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x18
sltiu x13, x13, -616
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x17, x15, x16
li x9, 2415919053
ld x13, 4(x9)
flt.d x18, f15, f17
csrrs x20, fflags, x0
lui x19, 1040384
sh1add x17, x19, x18
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 15(x12)
fmaxm.s f17, f16, f15
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x20, x14
fadd.d f16, f18, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919069
amomin.d x16, x19, (x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 16(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x20, (x12)
li x9, 2415919046
sh x19, 4(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 47
c.sub x15, x14
fle.s x13, f17, f19
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x14, 60
c.add x14, x15
c.nop
c.subw x15, x14
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 2(x11)
fcvtmod.w.d x13, f17, rtz
csrrs x16, fflags, x0
slli.uw x18, x16, 52
sext.h x15, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 47
lui x16, 540672
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
li x12, 2415919054
lhu x15, 6(x12)
li x8, 2415919070
fsw f13, 14(x8)
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x13, (x11)
c.sub x15, x15
fclass.d x15, f20
csrrs x16, fflags, x0
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x18, x18
fmin.s f15, f13, f13
csrrs x17, fflags, x0
li x8, 2415919036
amoswap.w x15, x19, (x8)
minu x20, x17, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x20, x15, (x11)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f13, f20, f15
csrrs x17, fflags, x0
fleq.s x20, f16, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -3
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x18
fsub.d f14, f14, f18, dyn
csrrs x13, fflags, x0
or x13, x19, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x18, x15, 43
fcvt.wu.s x20, f18, rtz
csrrs x17, fflags, x0
fmax.s f13, f20, f16
csrrs x20, fflags, x0
sh2add x18, x18, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x16
fle.d x20, f16, f13
csrrs x19, fflags, x0
mulhu x16, x14, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x17, x17
li x9, 2415919049
fsd f17, 16(x9)
csrrs x15, fflags, x0
fmadd.s f17, f17, f18, f13, rup
csrrs x14, fflags, x0
fsgnj.d f20, f19, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.s f17, f19, dyn
csrrs x17, fflags, x0
cpop x16, x15
sh2add.uw x13, x19, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 28
div x15, x14, x16
flt.d x13, f19, f18
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x17, 27
sh1add x13, x16, x18
fcvt.s.w f18, x15, dyn
csrrs x17, fflags, x0
sraiw x14, x18, 15
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x16, x17, -1764
fmul.s f18, f18, f14, dyn
csrrs x14, fflags, x0
slti x18, x14, 1004
c.srli x13, 21
fsqrt.s f15, f17, dyn
csrrs x16, fflags, x0
li x11, 2415919040
fsw f13, 7(x11)
csrrs x13, fflags, x0
c.addw x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3846782112 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4279946956 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x13, (x9)
li x8, 2415919058
c.ld x13, 16(x8)
sub x13, x20, x16
li x8, 2415919036
lh x17, 4(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.s x17, f14
csrrs x14, fflags, x0
li x11, 2415919042
lw x18, 1(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 2(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x14
fminm.s f16, f18, f18
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rne
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x10, 2415919041
sh x16, 16(x10)
c.and x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
c.addi x14, 18
cpopw x20, x20
fence.i
fence.i
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x20
fmaxm.s f17, f16, f14
csrrs x18, fflags, x0
sra x15, x17, x15
li x12, 2415919058
amomaxu.d.aq x19, x13, (x12)
divuw x19, x19, x14
min x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
bclri x18, x17, 17
srai x20, x16, 34
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 29
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x19, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x14, x16
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 7(x9)
fcvt.w.d x13, f14, rdn
csrrs x18, fflags, x0
srl x14, x16, x13
fadd.d f14, f14, f18, rne
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 17
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 3(x10)
csrrs x19, fflags, x0
li x12, 2415919033
lhu x20, 16(x12)
fminm.d f15, f16, f17
csrrs x19, fflags, x0
fcvt.wu.d x19, f17, rup
csrrs x18, fflags, x0
li x12, 2415919065
amomin.w.rl x14, x18, (x12)
fmaxm.s f14, f14, f16
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 1368
li x14, 1 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
c.li x18, -31
fsgnjn.d f20, f17, f13
csrrs x19, fflags, x0
c.srai x13, 54
sh2add x17, x18, x13
fsub.d f13, f14, f13, rne
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 4(x10)
remuw x16, x14, x18
li x10, 2415919051
amoxor.d.aq x18, x20, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x13
fsgnjx.d f15, f19, f19
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x13, fflags, x0
fmaxm.s f20, f19, f18
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1117266245546454348 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2715073319630031822 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f19, f14, f18, f19, dyn
csrrs x13, fflags, x0
andi x20, x18, 305
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0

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