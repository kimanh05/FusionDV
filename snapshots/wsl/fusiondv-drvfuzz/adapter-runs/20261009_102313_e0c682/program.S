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
li x13, 0x763b911f11c6e1f6
li x14, 0x9bb603ed1e9d712f
li x15, 0x241581c6a6d0b085
li x16, 0xa91a1f991a4ff42f
li x17, 0x32ac89931a07a926
li x18, 0xe75ab083efd60a83
li x19, 0x93ca58da8c826d16
li x20, 0xa976f08056cc0c9f
li x8, 0xa1e10148c74df47e
fmv.d.x f13, x8
li x8, 0x4db54449b53f5fb5
fmv.d.x f14, x8
li x8, 0xd47b5791b9960a2b
fmv.d.x f15, x8
li x8, 0x40fe1e2b7cb0ba3b
fmv.d.x f16, x8
li x8, 0x4c27c673fe37cb81
fmv.d.x f17, x8
li x8, 0x681eb9bc281b1224
fmv.d.x f18, x8
li x8, 0xe930ede4aa3b7fae
fmv.d.x f19, x8
li x8, 0xbd9eee851b18ef59
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7cac22073a8505ca
sd x10, 0(x9)
li x10, 0x4079cd5c3617f9a0
sd x10, 8(x9)
li x10, 0x43051a04a0335819
sd x10, 16(x9)
li x10, 0xf24e785684d9ec5d
sd x10, 24(x9)
li x10, 0xaa3b9b1cb9b862ce
sd x10, 32(x9)
li x10, 0x2cb4befcd77692ca
sd x10, 40(x9)
li x10, 0x6f8a540e63d0e670
sd x10, 48(x9)
li x10, 0x57e28a64d6b477c9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
feq.s x15, f16, f19
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x14, fflags, x0
fmin.d f13, f13, f20
csrrs x20, fflags, x0
srli x17, x17, 28
xor x14, x19, x15
fminm.s f13, f15, f13
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
sll x16, x19, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x15, x16
fcvt.s.wu f14, x14, rup
csrrs x16, fflags, x0
divu x17, x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fmaxm.s f19, f14, f19
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x14, (x10)
li x8, 2415919043
c.ld x14, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x14, x13
fmv.x.w x19, f14
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x13, fflags, x0
fle.s x19, f19, f20
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x13
fcvt.s.d f13, f16, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x13, x16, x14
fence ir, or
srlw x19, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
and x16, x15, x13
fmul.d f19, f17, f13, rne
csrrs x19, fflags, x0
rem x17, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f18, f18, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f15, f14, f13, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x14, 50
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add x20, x13, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x14, (x11)
sub x19, x14, x19
fnmadd.d f15, f13, f13, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919060
amoswap.d.aqrl x20, x15, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x14
fminm.s f15, f16, f18
csrrs x20, fflags, x0
fsgnjn.s f14, f14, f20
csrrs x14, fflags, x0
li x2, 2415919060
c.lwsp x17, 0(sp)
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 6(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x17, x13, (x9)
fmul.s f15, f19, f17, dyn
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 8
slli.uw x18, x19, 63
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x12)
div x18, x18, x20
min x15, x19, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x20, x13, x20
sh3add.uw x19, x15, x18
fmadd.s f16, f19, f19, f20, rne
csrrs x17, fflags, x0
fence.i
li x9, 2415919035
c.sw x14, 8(x9)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 13(x11)
fence.i
binvi x14, x13, 50
fence.i
li x12, 2415919070
amoxor.w.aqrl x19, x14, (x12)
fround.s f18, f19, dyn
csrrs x16, fflags, x0
fround.d f19, f15, dyn
csrrs x20, fflags, x0
fltq.s x18, f19, f18
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x14, (x10)
divu x20, x16, x15
and x13, x18, x17
fmv.x.d x19, f14
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 3(x10)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 7(x8)
fsqrt.d f17, f15, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1619728447 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2463780521 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rtz
csrrs x18, fflags, x0
fadd.s f20, f16, f13, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2580626854 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x13, f20, rup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x14, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x17, (x10)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x15
c.li x16, 0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 5(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919059
amomax.w.rl x17, x14, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x17
fmadd.d f15, f14, f17, f19, rne
csrrs x13, fflags, x0
li x14, 20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x13
fadd.d f15, f18, f14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919064
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x14, (x10)
mul x15, x18, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1167
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x17, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x19, fflags, x0
sra x14, x15, x20
fmaxm.s f15, f20, f18
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
addi x13, x16, 1185
li x11, 2415919055
c.sd x15, 0(x11)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 12(x10)
fleq.d x14, f19, f16
csrrs x16, fflags, x0
li x2, 2415919056
c.swsp x20, 8(sp)
srai x16, x15, 43
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -1528
sh1add x15, x13, x17
li x11, 2415919048
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x20, (x11)
sh3add.uw x13, x17, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x15, x20
li x11, 2415919057
c.sw x15, 16(x11)
sh1add x15, x15, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fminm.d f19, f13, f19
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x13, fflags, x0
li x8, 2415919050
c.sd x13, 16(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x13, (x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, dyn
csrrs x17, fflags, x0
fcvt.lu.d x13, f17, rmm
csrrs x15, fflags, x0
fence.i
fcvt.lu.s x18, f19, dyn
csrrs x14, fflags, x0
fcvt.s.lu f15, x20, rup
csrrs x15, fflags, x0
div x16, x14, x16
fclass.s x15, f13
csrrs x15, fflags, x0
li x9, 2415919039
li x17, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x17, (x9)
fmaxm.s f17, f18, f16
csrrs x20, fflags, x0
fmax.s f18, f16, f19
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x15, (x8)
add x17, x14, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919041
amoxor.d x18, x16, (x8)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x13, x13
cpop x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x16
fadd.d f20, f17, f13, dyn
csrrs x14, fflags, x0
zext.h x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
fle.d x17, f16, f20
csrrs x13, fflags, x0
bset x18, x20, x16
c.lui x17, 0xe
li x10, 2415919035
sd x16, 12(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 19
ori x14, x17, -54
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x14, x14
fadd.d f13, f18, f17, rmm
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x15, x13
fence.tso
li x8, 2415919055
amoxor.w.aq x13, x17, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
fmv.w.x f13, x15
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x16, 35
li x11, 2415919043
amoand.w.aq x18, x19, (x11)
fminm.s f13, f14, f13
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x17, x15, x20
c.xor x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x20, 54
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
sraw x16, x13, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x19, x16
fnmsub.s f16, f15, f20, f16, rup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x15, (x8)
fmaxm.s f17, f17, f15
csrrs x16, fflags, x0
fleq.s x15, f16, f20
csrrs x13, fflags, x0
c.nop
fsgnjn.d f17, f17, f20
csrrs x14, fflags, x0
c.slli x20, 47
fmul.s f15, f14, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919038
amoadd.w.aq x15, x19, (x12)
fcvt.s.lu f19, x20, rmm
csrrs x14, fflags, x0
fmsub.s f13, f19, f17, f19, rup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 0
fcvt.lu.d x20, f15, rtz
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x14, (x10)
c.srli x14, 11
remu x19, x13, x14
csrrwi x18, dpc, 25
fdiv.s f14, f19, f13, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
li x12, 2415919051
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x20, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x19, (x8)
li x12, 2415919033
amoand.d x20, x18, (x12)
fsub.s f13, f17, f20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence or, o
remw x20, x17, x18
divu x15, x15, x13
fence.i
divu x20, x18, x18
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
lui x14, 20480
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x15, x15, x14
fadd.s f16, f16, f16, rtz
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x13, 1577
fleq.d x19, f13, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x16
li x12, 2415919069
li x14, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x19, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
slti x16, x16, 149
fround.s f14, f20, dyn
csrrs x13, fflags, x0
xor x17, x19, x17
feq.s x15, f20, f17
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 55
csrrwi x14, dpc, 29
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 39
li x12, 2415919065
amoor.d x20, x15, (x12)
fmsub.d f13, f18, f15, f19, rdn
csrrs x13, fflags, x0
li x18, -7529521847129594979
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x18
fence orw, r
fcvt.d.w f20, x14
csrrs x14, fflags, x0
fcvt.s.l f13, x13, rtz
csrrs x13, fflags, x0
clz x16, x15
fltq.s x13, f13, f16
csrrs x14, fflags, x0
fsgnj.d f18, f13, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3472461275612870691 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x16, (x8)
c.nop
sltiu x18, x17, 1734
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 0(x8)
srl x17, x20, x17
li x13, 1141018376
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x13
fround.s f13, f18, rne
csrrs x15, fflags, x0
divuw x20, x16, x20
fcvt.lu.d x13, f17, rup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x19, (x10)
or x14, x19, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x20, x18
sext.b x18, x18
fence.tso
maxu x14, x14, x14
li x10, 2415919060
flw f19, 7(x10)
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7510132375887388681 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3441807881824655096 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f17, f13
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
fence.i
fdiv.s f15, f19, f15, rdn
csrrs x14, fflags, x0
fadd.s f15, f13, f17, rdn
csrrs x18, fflags, x0
fcvt.lu.d x13, f19, rmm
csrrs x18, fflags, x0
c.lui x19, 0xa
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f18, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rdn
csrrs x19, fflags, x0
sraw x13, x19, x15
fmin.d f16, f20, f17
csrrs x16, fflags, x0
srliw x19, x18, 5
mulhsu x13, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x20
li x10, 2415919044
fld f18, 2(x10)
csrrs x18, fflags, x0
li x2, 2415919034
c.ldsp x16, 0(sp)
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x19, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f14, f16, rdn
csrrs x19, fflags, x0
fmaxm.d f16, f17, f20
csrrs x14, fflags, x0
li x8, 2415919066
lb x15, 9(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
li x9, 2415919033
lhu x13, 9(x9)
or x20, x16, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x16
li x19, 57
csrrc x19, fcsr, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
srai x20, x15, 26
fmax.s f14, f13, f16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x15, x19, x14
fcvt.d.s f16, f17
csrrs x14, fflags, x0
fclass.d x15, f13
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x15, x14
sltu x19, x15, x16
fence.i
fmv.w.x f15, x15
csrrs x17, fflags, x0
li x12, 2415919043
ld x14, 7(x12)
fence.tso
addiw x17, x20, -1281
sll x19, x16, x20
fcvt.d.s f15, f18
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x13, x14
feq.s x19, f19, f19
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x19, (x8)
c.sub x14, x13
fmaxm.s f13, f20, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x15, x18, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x9, 2415919042
amoand.w.aqrl x20, x16, (x9)
max x13, x20, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x20, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919057
c.sdsp x16, 0(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
fsgnjn.s f18, f17, f20
csrrs x16, fflags, x0
li x11, 2415919051
sh x16, 2(x11)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x19, fflags, x0
fclass.d x13, f18
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f20, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f20, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f20, f18, f20, rmm
csrrs x19, fflags, x0
li x11, 2415919050
c.lw x15, 4(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x16, (x11)
fcvt.d.s f16, f19
csrrs x14, fflags, x0
maxu x19, x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x13
fdiv.d f20, f17, f17, rmm
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 11(x8)
zext.h x19, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 5(x8)
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 1
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x17, x20, x13
c.ebreak
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x17
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x15, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1908316485 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919053
amoswap.w x20, x20, (x11)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x20
fsgnj.d f13, f13, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x20, x17, x20
fnmsub.s f16, f20, f19, f15, rmm
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x9)
fli.s f17, 8.0
csrrs x16, fflags, x0
lui x18, 983040
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x20
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x14, x18, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 41
c.addi x20, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x18, x15, -1350
addw x20, x15, x16
slt x17, x20, x20
fclass.d x18, f16
csrrs x16, fflags, x0
li x9, 2415919054
amoxor.d.aq x13, x15, (x9)
fltq.d x19, f15, f18
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x17
xori x14, x18, -1557
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x18, 307
fmadd.s f17, f14, f16, f20, rdn
csrrs x19, fflags, x0
sll x13, x17, x15
fsgnjn.d f15, f17, f13
csrrs x18, fflags, x0
li x10, 2415919064
amoswap.w x13, x17, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x17
fmul.d f14, f17, f19, rdn
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 3(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x19, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x19, x20, 41
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 10(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x20, x19, -1378
fcvt.w.s x14, f14, rdn
csrrs x18, fflags, x0
zext.h x14, x14
fsub.d f15, f14, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x17, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 139681264 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2997742350 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x14, x16
slliw x17, x20, 27
csrrwi x16, dcsr, 7
addiw x17, x15, -1127
fsgnj.d f14, f14, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x16, x16, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 574
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -228
sext.h x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
bclri x16, x18, 60
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919061
sb x13, 9(x8)
feq.d x16, f14, f20
csrrs x16, fflags, x0
addw x15, x14, x19
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 3(x9)
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x13, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rne
csrrs x15, fflags, x0
c.sub x14, x14
fnmadd.s f20, f20, f19, f15, rtz
csrrs x13, fflags, x0
li x9, 2415919057
fsd f20, 15(x9)
csrrs x16, fflags, x0
fence.i
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x15, fflags, x0
li x2, 2415919041
c.ldsp x19, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fcvt.s.w f16, x16, dyn
csrrs x15, fflags, x0
csrrsi x18, dcsr, 4
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 56
sh1add.uw x19, x17, x17
cpopw x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x19, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x12, 2415919061
amoxor.d.aqrl x14, x16, (x12)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x16
cpopw x14, x18
fmsub.s f20, f17, f19, f18, rup
csrrs x15, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x18, (x9)
fltq.s x17, f18, f17
csrrs x18, fflags, x0
mulw x16, x20, x13
xori x15, x16, 230
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 9(x12)
csrrs x20, fflags, x0
fsgnjx.d f14, f16, f13
csrrs x19, fflags, x0
srl x17, x19, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x16, 24
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 11(x12)
sh3add.uw x19, x17, x14
fcvt.lu.d x17, f20, rne
csrrs x13, fflags, x0
c.slli x15, 53
li x12, 2415919071
lh x15, 2(x12)
fsgnj.d f19, f17, f18
csrrs x15, fflags, x0
li x9, 2415919070
lhu x15, 0(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
sh3add.uw x17, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
cpop x19, x13
li x12, 2415919051
amoor.w.aq x20, x20, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 45
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x9, 2415919066
sd x20, 1(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f14, f20, f16, f18, rmm
csrrs x15, fflags, x0
sub x17, x20, x14
fleq.d x20, f19, f15
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 5(x9)
csrrs x18, fflags, x0
sraw x19, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x20
fli.d f17, 0.875
csrrs x19, fflags, x0
fmul.s f16, f13, f13, rne
csrrs x15, fflags, x0
div x19, x14, x13
li x10, 2415919038
amominu.d.rl x16, x17, (x10)
fence.tso
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 18
fence.i
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 8(x9)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x18, 18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 15
fmin.d f17, f17, f14
csrrs x13, fflags, x0
fsgnj.d f16, f13, f16
csrrs x14, fflags, x0
fsgnj.d f19, f14, f18
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fcvt.l.d x17, f18, rtz
csrrs x14, fflags, x0
li x2, 2415919042
c.swsp x16, 0(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x14, x13, 926
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x15, x20
fnmsub.d f20, f16, f16, f13, dyn
csrrs x20, fflags, x0
slli.uw x13, x14, 25
fli.d f13, 256.0
csrrs x15, fflags, x0
slliw x13, x13, 7
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x20, (x12)
fence.tso
li x10, 2415919068
lhu x19, 10(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x15
fsgnjn.d f15, f17, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x17, x20, x14
ctz x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8230297096823686227 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8431195458594487454 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x12, 2415919059
lwu x17, 7(x12)
fence.i
bset x19, x15, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x14, x13, -884
fsgnjn.s f18, f13, f13
csrrs x19, fflags, x0
c.andi x13, 23
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x17
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 49
fclass.d x13, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
bext x17, x13, x16
slli x13, x20, 37
bexti x18, x18, 33
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1534
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x15, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
or x18, x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x13, x20, x18
fadd.d f15, f17, f15, rtz
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 3
fmadd.d f16, f16, f15, f16, rmm
csrrs x20, fflags, x0
maxu x16, x15, x20
fnmadd.s f14, f18, f20, f20, rdn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rup
csrrs x14, fflags, x0
bset x14, x20, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x20, x17
ori x19, x13, 19
li x12, 2415919033
amoor.d.aq x15, x18, (x12)
mulhsu x15, x13, x14
fence.i
li x8, 2415919036
amominu.w.aq x20, x18, (x8)
c.or x13, x13
li x10, 2415919038
lb x20, 3(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x16
fsgnjx.d f13, f14, f13
csrrs x13, fflags, x0
li x12, 2415919070
lhu x18, 11(x12)
li x8, 2415919067
lh x13, 11(x8)
fcvtmod.w.d x17, f20, rtz
csrrs x13, fflags, x0
c.andi x13, 29
fdiv.s f13, f14, f14, dyn
csrrs x19, fflags, x0
xori x20, x19, 1015
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f20, f14, f19, f14, rup
csrrs x16, fflags, x0
li x10, 2415919039
lwu x15, 2(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 1683
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 29
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 4
fence.i
li x8, 2415919064
amomaxu.d.rl x20, x18, (x8)
fcvtmod.w.d x14, f20, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f17, f16, f16
csrrs x14, fflags, x0
fcvt.d.w f16, x19
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x9)
ctz x17, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x18
fmadd.s f14, f20, f20, f18, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f18, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
ctzw x15, x16
fli.s f14, 0x1.0p-7
csrrs x15, fflags, x0
cpopw x14, x20
fltq.s x18, f20, f18
csrrs x17, fflags, x0
fcvt.w.d x19, f13, rtz
csrrs x14, fflags, x0
li x9, 2415919040
c.ld x15, 16(x9)
fence.i
li x9, 2415919047
amoor.d x18, x19, (x9)
fle.d x20, f14, f14
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x13
maxu x13, x18, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rdn
csrrs x19, fflags, x0
li x8, 2415919040
amoxor.w.aqrl x13, x18, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 41
c.addiw x15, -24
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x11)
sext.b x16, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x14, 48
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x18
fmv.w.x f13, x18
csrrs x13, fflags, x0
fnmsub.s f15, f15, f17, f13, rne
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -2
cpop x14, x13
binv x20, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919061
c.sdsp x15, 8(sp)
lui x14, 958464
fcvt.d.l f18, x17, dyn
csrrs x17, fflags, x0
li x10, 2415919054
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x14, (x10)
orc.b x13, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x18
sh1add.uw x20, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -23
ctzw x16, x13
fsgnjx.d f20, f19, f14
csrrs x20, fflags, x0
fcvt.d.w f17, x16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f18, f14
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x18, (x11)
subw x13, x14, x16
fmaxm.s f18, f14, f13
csrrs x19, fflags, x0
c.and x15, x14
fminm.s f20, f20, f16
csrrs x19, fflags, x0
minu x20, x20, x20
li x8, 2415919044
amoadd.w.aq x15, x20, (x8)
fmax.d f17, f19, f13
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x20
fsgnjn.d f18, f19, f19
csrrs x20, fflags, x0
fle.s x18, f13, f16
csrrs x20, fflags, x0
ori x20, x13, -928
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x9)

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