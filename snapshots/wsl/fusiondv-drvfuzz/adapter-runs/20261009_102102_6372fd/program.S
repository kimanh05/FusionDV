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
li x13, 0x71602346319b0467
li x14, 0xe3eeb40db774dc84
li x15, 0xccc7794ba7453c8b
li x16, 0x73dbc91c5c991e3c
li x17, 0xbc750795b6a216bf
li x18, 0xd8aeb5286cf46756
li x19, 0x5a5ddd4fe10f0e9b
li x20, 0xed332dd323c03abb
li x8, 0xe63556e120e0c88c
fmv.d.x f13, x8
li x8, 0x31f0774237ed14a6
fmv.d.x f14, x8
li x8, 0x5db84e971783323d
fmv.d.x f15, x8
li x8, 0xc065b78d03dc2ea1
fmv.d.x f16, x8
li x8, 0x350f395dbb4c1e89
fmv.d.x f17, x8
li x8, 0x3b330ba2b2326174
fmv.d.x f18, x8
li x8, 0x607b084e8337036f
fmv.d.x f19, x8
li x8, 0x38a4d1807cad06fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x512599957ce61457
sd x10, 0(x9)
li x10, 0x4b61aeee1ac24e8d
sd x10, 8(x9)
li x10, 0x305aefd6ef753242
sd x10, 16(x9)
li x10, 0x83d412b424bb2088
sd x10, 24(x9)
li x10, 0x4d156fa5a2f37553
sd x10, 32(x9)
li x10, 0xb9338efbb408eeae
sd x10, 40(x9)
li x10, 0xcc374c7e6d5e0217
sd x10, 48(x9)
li x10, 0x986ff95287511b2c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.tso
c.ebreak
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x13, (x11)
bexti x19, x15, 7
lui x13, 729088
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 0(x8)
fmv.x.w x18, f17
csrrs x18, fflags, x0
fence.tso
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x16
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 10(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x2, 2415919069
c.swsp x16, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
fnmadd.d f15, f14, f14, f20, rdn
csrrs x20, fflags, x0
fsgnjn.s f20, f18, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x16
li x8, 2415919063
li x19, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x13, (x8)
c.li x14, 8
mulhsu x15, x19, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
c.slli x13, 59
sraiw x15, x18, 1
fmsub.s f13, f20, f14, f20, rne
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x13
sh2add x15, x16, x15
fsgnj.s f15, f20, f18
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x11)
li x9, 2415919037
amomax.d.aq x17, x16, (x9)
fmaxm.s f13, f18, f18
csrrs x16, fflags, x0
c.xor x13, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 29
slliw x14, x16, 19
fence.i
c.li x20, -5
bext x20, x17, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x18, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 7
fli.d f17, 0.25
csrrs x16, fflags, x0
mulw x13, x17, x16
fli.s f20, 0x1.0p-8
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 13(x10)
mulh x14, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919065
amoand.w x18, x17, (x11)
fnmsub.s f15, f18, f14, f13, rdn
csrrs x20, fflags, x0
sh1add.uw x19, x14, x16
fmadd.s f17, f18, f14, f18, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919043
amoor.w.aq x19, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x16, f19, f16
csrrs x14, fflags, x0
sltu x15, x14, x16
fence.i
bexti x18, x13, 56
fmaxm.d f18, f16, f15
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x15
fleq.d x15, f20, f13
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x19
li x9, 2415919044
c.ld x14, 8(x9)
orc.b x15, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x17, x20, x13
li x9, 2415919042
amoand.w.aqrl x17, x18, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
fcvtmod.w.d x18, f19, rtz
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x14, x20
sh2add x14, x19, x20
li x18, 5537843828370114404
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x18
feq.d x19, f18, f19
csrrs x14, fflags, x0
c.addw x14, x13
add x16, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x16, x20, x14
fence.i
mul x17, x17, x20
fcvt.w.d x15, f17, dyn
csrrs x20, fflags, x0
addiw x16, x16, -1517
fmv.x.d x13, f13
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x15
fmax.d f15, f19, f19
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x18
fminm.d f19, f18, f16
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 1(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3672482582899762605 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1328289964312022244 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x19
fence.i
li x11, 2415919057
lh x16, 2(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919057
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x14, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x15
fle.s x14, f14, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f14, f19
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 14(x8)
csrrs x13, fflags, x0
fleq.s x18, f19, f16
csrrs x20, fflags, x0
slliw x13, x16, 13
fleq.s x14, f15, f16
csrrs x15, fflags, x0
clz x19, x14
srai x20, x15, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x14, 1938
binv x15, x17, x19
fmaxm.d f19, f19, f18
csrrs x20, fflags, x0
fli.d f20, nan
csrrs x15, fflags, x0
c.addw x14, x13
fsub.d f15, f14, f14, dyn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
fnmadd.s f18, f15, f15, f16, rup
csrrs x19, fflags, x0
fsub.d f15, f20, f14, rmm
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 6
fcvt.d.w f19, x17
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919038
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x14, (x8)
fence.i
sraw x19, x16, x14
c.li x15, -31
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x18, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x16, f20, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f14, f16, f15
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x16, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x18
fmv.d.x f14, x19
csrrs x13, fflags, x0
li x9, 2415919070
lwu x16, 16(x9)
sraw x18, x18, x17
sh1add.uw x18, x13, x20
li x11, 2415919050
amoadd.w.rl x17, x18, (x11)
li x9, 2415919063
amoxor.d.aqrl x16, x17, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f18, x15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x19, (x10)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 6(x11)
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x16
fcvt.d.l f18, x17, rup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x18, (x8)
froundnx.d f17, f13, dyn
csrrs x16, fflags, x0
sext.h x16, x16
fcvt.s.l f15, x14, rne
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x19, (x11)
c.li x19, 12
sltiu x20, x14, -479
sh3add.uw x15, x19, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x20, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x18, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 37
fcvt.d.l f19, x18, rtz
csrrs x18, fflags, x0
li x9, 2415919040
amoswap.w.aqrl x16, x17, (x9)
fcvt.d.w f15, x20
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x20
addiw x18, x15, 1921
li x8, 2415919054
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x20, (x8)
ctzw x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 16
mulhsu x18, x16, x15
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x9)
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x15, x13, 410
fmadd.d f19, f15, f19, f18, dyn
csrrs x14, fflags, x0
fround.d f20, f17, rup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x15
lui x15, 1028096
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
li x10, 2415919032
sh x20, 16(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x16
c.lui x15, 0xfffe5
c.addiw x17, -5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f18, 0.75
csrrs x16, fflags, x0
fle.d x16, f14, f14
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, rmm
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 12
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x13, (x11)
li x9, 2415919053
amomaxu.d.rl x15, x15, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x20, (x12)
xor x13, x18, x17
fsgnj.d f14, f17, f16
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x16
fmul.d f19, f17, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919068
c.sdsp x16, 8(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x13, fflags, x0
fmv.x.w x20, f16
csrrs x19, fflags, x0
li x9, 2415919064
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x20, (x9)
li x8, 2415919032
lhu x16, 12(x8)
fcvt.s.lu f19, x13, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919059
amoadd.d x18, x20, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 7
sh3add x13, x16, x13
fence o, ior
fmv.w.x f14, x20
csrrs x20, fflags, x0
fmax.d f17, f19, f19
csrrs x20, fflags, x0
c.addi16sp sp, 16
fnmadd.s f18, f20, f19, f15, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 8
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x19
zext.h x18, x19
bexti x15, x16, 24
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x15
max x18, x13, x13
fltq.d x20, f13, f14
csrrs x14, fflags, x0
li x9, 2415919049
amoswap.d.aq x17, x20, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x17, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x19, fflags, x0
fmv.x.w x18, f17
csrrs x19, fflags, x0
li x11, 2415919041
c.lw x15, 8(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x19, 724
li x10, 2415919054
amomax.d.rl x17, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
binvi x20, x13, 2
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
binvi x17, x19, 43
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x13, -1472
xori x18, x20, 1247
li x11, 2415919039
c.lw x14, 8(x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x10)
fmaxm.s f20, f16, f15
csrrs x19, fflags, x0
c.li x14, -1
li x10, 2415919049
amominu.d.aqrl x17, x14, (x10)
clz x16, x18
srl x20, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x8)
csrrs x14, fflags, x0
fmaxm.d f14, f17, f13
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 2(x11)
c.or x15, x15
fcvt.s.w f18, x15, dyn
csrrs x13, fflags, x0
c.addiw x16, 30
fcvt.d.lu f18, x16, dyn
csrrs x14, fflags, x0
fminm.s f19, f20, f19
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919053
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x19, (x12)
fmax.d f13, f15, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f20, f20, f18, rup
csrrs x20, fflags, x0
fround.s f17, f20, rdn
csrrs x18, fflags, x0
li x12, 2415919059
amoxor.w x13, x20, (x12)
li x10, 2415919032
amoxor.w.aq x18, x13, (x10)
fsub.d f13, f15, f20, rdn
csrrs x13, fflags, x0
c.andi x13, -30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x18, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x13, x13, -627
sllw x19, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 22
c.addi16sp sp, 16
li x20, 8
csrrc x14, fflags, x20
li x12, 2415919066
amoswap.w x14, x17, (x12)
fcvt.d.lu f15, x19, rmm
csrrs x20, fflags, x0
li x9, 2415919050
lbu x14, 0(x9)
sh3add.uw x20, x17, x18
li x10, 2415919045
sw x13, 14(x10)
c.li x16, 0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
sext.h x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.w.x f16, x19
csrrs x18, fflags, x0
li x12, 2415919045
amominu.w.aqrl x17, x15, (x12)
fence.i
li x8, 2415919037
amoxor.d.rl x14, x13, (x8)
fmadd.s f17, f18, f14, f14, dyn
csrrs x17, fflags, x0
li x8, 2415919072
amomaxu.w.aqrl x15, x19, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bseti x19, x14, 38
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919055
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x9)
srliw x13, x17, 18
fcvt.wu.s x17, f15, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f14, f17, f18
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x15
fle.d x15, f16, f16
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919056
lwu x18, 5(x8)
fmul.d f14, f15, f19, dyn
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x13, fflags, x0
add.uw x17, x14, x18
fence iorw, io
fsgnjn.s f16, f16, f18
csrrs x17, fflags, x0
fle.s x17, f17, f20
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x9)
csrrs x18, fflags, x0
srl x17, x14, x15
li x10, 2415919043
amominu.w x17, x14, (x10)
li x11, 2415919063
lb x13, 15(x11)
mulhsu x13, x18, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x14
clzw x15, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -1
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5959149392834172437 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
slti x16, x15, 327
li x11, 2415919056
lh x16, 7(x11)
li x11, 2415919048
fsd f16, 12(x11)
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x17
sh2add.uw x14, x20, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x15, x16
fdiv.d f15, f14, f14, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x13
li x16, -7525989110919374886
csrrw x18, time, x16
fnmadd.s f13, f18, f13, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919063
amomax.d x19, x14, (x8)
ctzw x14, x19
li x12, 2415919035
lbu x19, 2(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 552232393 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2941074107 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x15, x13
fence.i
remuw x13, x19, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x17, x13, -974
fltq.s x14, f19, f17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
binvi x15, x16, 11
c.ebreak
max x20, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, dyn
csrrs x16, fflags, x0
xori x18, x19, -778
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sub x14, x20, x16
c.add x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x13
clz x20, x20
clz x16, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x18, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919055
amoand.w x14, x15, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x14, x18, x19
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 6(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
remu x17, x19, x20
srli x13, x20, 24
fminm.s f13, f13, f15
csrrs x15, fflags, x0
c.slli x16, 57
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x11)
remuw x20, x20, x20
fround.s f13, f17, rtz
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 12
fmaxm.s f18, f18, f15
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x20, (x10)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 2(x10)
fence io, i
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x20, x13, 19
fmaxm.s f16, f13, f13
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x17, x20
sh2add.uw x17, x20, x13
fcvtmod.w.d x19, f20, rtz
csrrs x17, fflags, x0
fminm.d f18, f16, f13
csrrs x19, fflags, x0
li x2, 2415919060
c.ldsp x13, 0(sp)
fltq.s x13, f19, f18
csrrs x14, fflags, x0
xori x17, x13, 1000
remu x17, x17, x15
divuw x17, x13, x18
binv x14, x16, x19
li x12, 2415919054
ld x18, 5(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rne
csrrs x14, fflags, x0
c.nop
c.subw x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x16, x13, 952
minu x16, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x15, 18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x19, -119
fli.s f14, 0x1.0p-7
csrrs x18, fflags, x0
fminm.d f20, f19, f17
csrrs x15, fflags, x0
fcvt.wu.d x14, f14, rmm
csrrs x14, fflags, x0
flt.s x18, f18, f15
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rmm
csrrs x13, fflags, x0
fle.d x19, f13, f19
csrrs x14, fflags, x0
c.lui x18, 0x19
srl x15, x13, x19
or x14, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x18, x19, 1559
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x17
fmaxm.d f19, f17, f17
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x20, (x8)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x9)
fmsub.d f19, f17, f18, f18, rtz
csrrs x18, fflags, x0
fcvt.l.s x20, f16, rtz
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x17, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f13, x15, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x13, f13, dyn
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 4(x9)
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
add x15, x18, x14
li x9, 2415919069
amoand.w x16, x17, (x9)
fclass.d x16, f13
csrrs x17, fflags, x0
fence.i
fcvt.d.lu f15, x15, rdn
csrrs x16, fflags, x0
fsgnjn.s f16, f18, f18
csrrs x17, fflags, x0
bclri x14, x19, 30
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x17
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, -19
li x11, 2415919033
lbu x15, 4(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f16, f13, f13, dyn
csrrs x15, fflags, x0
li x12, 2415919048
c.ld x13, 16(x12)
divuw x16, x15, x15
li x12, 2415919057
sd x17, 10(x12)
xori x14, x17, 1115
fmsub.d f19, f17, f14, f16, rtz
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, -774
sub x20, x15, x19
flt.s x15, f18, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f13, f20, dyn
csrrs x15, fflags, x0
fcvt.s.l f18, x15, rdn
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
srai x18, x20, 60
li x2, 2415919059
c.lwsp x18, 8(sp)
fcvt.d.w f16, x18
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x13
ctzw x19, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
rem x19, x15, x19
fence or, ior
fsgnjx.d f14, f17, f14
csrrs x20, fflags, x0
sext.b x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x15
li x10, 2415919056
amoadd.w x15, x18, (x10)
fsgnjx.s f19, f20, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x13, x14, x14
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 7(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x14, (x12)
fround.s f15, f17, dyn
csrrs x13, fflags, x0
fmaxm.s f15, f19, f19
csrrs x15, fflags, x0
lui x14, 446464
slti x15, x16, 912
sltiu x19, x16, -603
fcvt.d.l f14, x14, rtz
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x13, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3375293897095293128 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8550766911051338990 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f15, f18
csrrs x15, fflags, x0
fsgnjx.s f16, f18, f17
csrrs x15, fflags, x0
li x8, 2415919039
sh x15, 10(x8)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x17
c.xor x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f20, f15, f17, f20, dyn
csrrs x20, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmax.s f13, f16, f17
csrrs x13, fflags, x0
fmv.w.x f16, x13
csrrs x18, fflags, x0
c.lui x15, 0x1e
fmul.s f18, f18, f15, dyn
csrrs x15, fflags, x0
c.ebreak
sext.b x18, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
slt x17, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1524001488 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3888726414 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f13, 0.4375
csrrs x20, fflags, x0
fsgnjn.d f14, f16, f18
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x17
flt.s x17, f14, f14
csrrs x17, fflags, x0
sub x14, x16, x16
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 33
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x13, (x8)
li x12, 2415919053
fsd f13, 14(x12)
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 2(x10)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x19, f16, rtz
csrrs x20, fflags, x0
sh1add x13, x18, x20
fence.i
sraw x14, x18, x15
c.andi x15, -28
sraw x19, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x17, 19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 20
addi x16, x13, 768
div x20, x15, x19
fcvt.l.d x20, f15, rne
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 18
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x19, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x20, x16, -1222
fmax.s f15, f13, f15
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x16, x20, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x14, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1108916934469730708
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x17
c.li x19, 21
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x16, x18
subw x18, x16, x16
fle.s x15, f18, f14
csrrs x16, fflags, x0
li x8, 2415919038
c.sw x14, 8(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x17, (x9)
mulhu x20, x18, x19
ctzw x15, x13
fltq.s x14, f15, f13
csrrs x14, fflags, x0
c.xor x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x13, x20, x20
fdiv.d f16, f19, f19, dyn
csrrs x16, fflags, x0
div x17, x17, x13
fence.i
fsgnj.s f19, f15, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x20, x18
li x8, 2415919065
amomin.w.aq x20, x17, (x8)
orc.b x19, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 37
slti x14, x18, 1460
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x17, x20, 1010
slli.uw x14, x17, 47
c.slli x17, 15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 28
fcvt.s.d f13, f17, dyn
csrrs x17, fflags, x0
fli.s f14, 0.25
csrrs x14, fflags, x0
fcvt.lu.s x20, f13, rmm
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x16, x17
li x8, 2415919058
c.lw x13, 0(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x13
sh1add x18, x19, x15
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 7(x10)
sll x20, x19, x18
fcvt.s.d f14, f14, rtz
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
li x12, 2415919049
sh x20, 2(x12)
li x9, 2415919069
lb x20, 13(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x17, (x11)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x19
fence.i
min x19, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
slti x18, x17, 397
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 12(x12)
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rne
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x17, (x11)
li x9, 2415919055
c.sw x14, 0(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
fnmsub.d f14, f18, f17, f18, rdn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x10, 2415919068
flw f18, 7(x10)
csrrs x18, fflags, x0
add.uw x13, x19, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x13, (x9)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x18
fminm.d f18, f20, f17
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x18, -175
c.mv x13, x17
fltq.s x19, f17, f13
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 12
li x8, 2415919035
sh x18, 3(x8)
csrrwi x13, mscratch, 6
li x15, 1074369616
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, dcsr, x15
sllw x18, x14, x19
fround.s f14, f13, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x20, x19, x14
sraiw x19, x13, 3
li x12, 2415919054
lbu x18, 9(x12)
fadd.d f13, f20, f20, rdn
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x11, 2415919068
lhu x13, 16(x11)
fence.tso
min x19, x14, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 47
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 3
minu x13, x13, x14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x12)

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