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
li x13, 0x4bfeea4b13175c0a
li x14, 0x7da2a7805e4a6d73
li x15, 0xef790445f8f758eb
li x16, 0xb6774e4cbda0ea75
li x17, 0x415e9282b65f304a
li x18, 0x2059919fe6489676
li x19, 0xadca8f156b4b5ef6
li x20, 0x7ae92fbf3689f04c
li x8, 0xb2fb894e043f20f0
fmv.d.x f13, x8
li x8, 0x6427ffd6e2049ab9
fmv.d.x f14, x8
li x8, 0x695fac97269bae61
fmv.d.x f15, x8
li x8, 0xff74cb44cbbc338f
fmv.d.x f16, x8
li x8, 0x7e895f4f77274e61
fmv.d.x f17, x8
li x8, 0x92d022af82613896
fmv.d.x f18, x8
li x8, 0xf75c6987ac04d9d8
fmv.d.x f19, x8
li x8, 0x14de6b4b620fbb63
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ce2aa74b267e262
sd x10, 0(x9)
li x10, 0x1078c412f6d56ee7
sd x10, 8(x9)
li x10, 0x5c3bc4a163bbb0af
sd x10, 16(x9)
li x10, 0xf90b854882641fe4
sd x10, 24(x9)
li x10, 0x772183bf45f7711a
sd x10, 32(x9)
li x10, 0x6cee02e8df023d8d
sd x10, 40(x9)
li x10, 0xc2440f98ec73a07d
sd x10, 48(x9)
li x10, 0x59adfc7fbd429f2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x20, -1523
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x13, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x10, 2415919060
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x18, (x10)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x19, x20, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 11
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 7(x8)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919034
li x19, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x17, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rne
csrrs x18, fflags, x0
fli.s f19, 0x1.0p-7
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x17, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x19
fleq.s x14, f19, f16
csrrs x13, fflags, x0
csrrci x20, mscratch, 7
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
fmadd.s f13, f17, f17, f20, dyn
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 2(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x17, x14, 30
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x20, -863
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 15(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x14
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 5(x11)
fminm.d f13, f17, f18
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 10(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, dyn
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x15
fli.d f13, 256.0
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x12, 2415919055
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x17, f17, f17
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 46
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1127108014 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2575601046 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 7
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x18, 299
li x12, 2415919034
li x20, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x16, 868352
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x18, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x19
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 14(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x9)
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, -479
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x13, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x14, x17
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 16(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 0x1.0p-3
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x9)
li x10, 2415919054
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x14, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 18
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 1(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x17, x18
fltq.s x18, f13, f18
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
fli.s f16, 1.0
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 33
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 24
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x14, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
or x18, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x20, fflags, x0
feq.d x20, f18, f18
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x20
fli.d f20, 0.25
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 276460098 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3319758991 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f20, f17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x14, -1113
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f13, f19
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fsgnjn.d f14, f19, f19
csrrs x19, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x9)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 13(x10)
fence.i
fnmsub.d f17, f20, f13, f13, rne
csrrs x18, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fmaxm.d f20, f15, f17
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x19, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x20, x19, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f16, f20, f16
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -1860
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x17, x16, -370
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, rup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
max x17, x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x17, x18, x14
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1956
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
or x15, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919042
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x19, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x9)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 3(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 15
fltq.s x19, f15, f20
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x17
fnmsub.s f19, f14, f14, f18, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x17, x16, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x20, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 8(x8)
csrrs x16, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 10(x11)
fltq.d x18, f14, f15
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 2(x9)
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 10(x12)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x14
li x9, 2415919050
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x13, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x15, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x17, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x16, 394
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rdn
csrrs x20, fflags, x0
fnmsub.s f20, f18, f18, f13, rdn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x13, x13, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 33
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 5(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fminm.s f17, f17, f18
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 8
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 7(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x18, (x10)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 13(x8)
csrrs x16, fflags, x0
csrrsi x15, mtval2, 28
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x20, x20, (x9)
fence.i
li x10, 2415919045
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x17, (x10)
c.nop
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x13, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x18, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x17, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x15, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x17, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x13, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 14(x11)
fleq.d x19, f18, f17
csrrs x18, fflags, x0
fence.i
fleq.d x13, f17, f13
csrrs x15, fflags, x0
csrrwi x19, frm, 14
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x14
fmul.d f14, f13, f13, rne
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x20, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 25
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x14
fence.tso
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 14(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x19
fence.i
flt.s x13, f14, f14
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x18, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 14(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1338
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x15, x14, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 14(x9)
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x17, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x14, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 24
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x14
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x10)
li x19, 0
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x19
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 3(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x20, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5783172222313522695 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 642325063994114481 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f19, f16
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 3
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 12(x10)
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 8(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 26
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x10)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x18, (x9)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x13
fltq.s x13, f16, f15
csrrs x17, fflags, x0
fminm.d f20, f14, f14
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x13, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, rne
csrrs x16, fflags, x0
fltq.d x20, f20, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 28
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 35
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x19, -186
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x18, 872448
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x19, (x11)
fltq.s x15, f14, f15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x17, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x16, x18, (x9)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
feq.s x15, f18, f18
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rup
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 4(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 58
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x13, x20, x15
fence o, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x20, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x16, 26
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x19, (x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x19, x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, -976
fltq.d x14, f13, f16
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f17, f20, f20, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x11)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 9(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x15, 6
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x17, (x8)
fsgnjn.s f17, f16, f16
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x19, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919051
li x13, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x15, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x20, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x19, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x16, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x15, x13
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x18, 0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x17, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x18, x15, -739
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, rne
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x13
c.ebreak
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x20, 8
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x15, (x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -22
li x16, 1 # SDModel boundary_value: integer boundary operand
bset x19, x16, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 38
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x13, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x15
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 12(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x16, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x19, fflags, x0
fleq.d x14, f13, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x15, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fmsub.s f14, f16, f15, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x20, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x16, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x16, x13
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x15, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 22
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 15
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x20, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, dyn
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x17, x20, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rtz
csrrs x17, fflags, x0
li x8, 2415919056
li x14, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x17, (x8)
fli.d f14, 0x1.0p-8
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -19
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 4(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x13, 136
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 14(x10)
fli.d f17, 0x1.0p-16
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 4(x12)
li x18, 4075310720783377628
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x20
fli.s f14, 0x1.0p-7
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 1(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x19, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x16
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 8(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x15
fminm.s f13, f16, f17
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 5
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x14, 797
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fli.s f15, 0x1.0p-8
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x20, 40
fdiv.d f15, f19, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x15
feq.d x16, f13, f13
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x15
fmaxm.d f16, f16, f19
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x18, fflags, x0
c.lui x18, 0xffff7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x16, x17
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 6(x9)
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -207
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2910371537 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 23
fence r, orw
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x14, 42
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 11
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x18, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x18, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 49
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 5(x12)
fminm.s f13, f13, f19
csrrs x19, fflags, x0
feq.d x16, f18, f18
csrrs x15, fflags, x0
li x19, 107
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, fcsr, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -3167422114061713604 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8223381736506760155 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x10)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
min x13, x19, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 11
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x17
fltq.d x15, f16, f13
csrrs x17, fflags, x0
li x10, 2415919050
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
add x20, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x16, f17, f18
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rmm
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x19, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
and x16, x17, x13
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x20, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, 1348
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x15, x18
fnmsub.d f17, f13, f18, f18, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x13, (x12)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 5(x11)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 33
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 59
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x14, x17
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 1(x12)
fence.tso
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x19, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
fence ior, w
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1858
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x17, x20, x13
li x11, 2415919042
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x14, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x18, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x17, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 931
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 16(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 19
li x8, 2415919045
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x8)
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x16, x14, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x17, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x19, (x10)
c.li x19, -3
c.lui x17, 0xfffee
fmaxm.d f17, f14, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x20, x18
fence irw, or
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x16, -1076
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919047
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x18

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