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
li x13, 0xe3aa2551db06409
li x14, 0xbda062c1575a955f
li x15, 0x859d5bb7480b935c
li x16, 0x710a649698e5db0e
li x17, 0x9087ab0e2018292a
li x18, 0xbc21df124c4ce5d5
li x19, 0xa5728cb3d7172df6
li x20, 0x308c5edde387e788
li x8, 0x6672d560c9e354bb
fmv.d.x f13, x8
li x8, 0xba70f989bfdd3334
fmv.d.x f14, x8
li x8, 0x33e1a836703ead2b
fmv.d.x f15, x8
li x8, 0x28d71f812972350f
fmv.d.x f16, x8
li x8, 0x59e8560aee3e4cda
fmv.d.x f17, x8
li x8, 0x94e5b706457aa6d
fmv.d.x f18, x8
li x8, 0xa7065780be8f2973
fmv.d.x f19, x8
li x8, 0xa8cfd75bd22e65bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe56276246eb8fe4d
sd x10, 0(x9)
li x10, 0x6e8a28eeb7f7c2e8
sd x10, 8(x9)
li x10, 0x105ce5828468345c
sd x10, 16(x9)
li x10, 0x77f241a679ae82a6
sd x10, 24(x9)
li x10, 0x947653bf643d25c
sd x10, 32(x9)
li x10, 0x28c8e2514d11d675
sd x10, 40(x9)
li x10, 0x6cd5ca2253bc82d7
sd x10, 48(x9)
li x10, 0x290bbb7e4d7d48ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x15, x20
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 1(x8)
fleq.d x14, f20, f17
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x18
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 13
li x18, 1 # SDModel boundary_value: integer boundary operand
minu x19, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
lui x14, 610304
fmv.w.x f20, x15
csrrs x14, fflags, x0
add x16, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x17, f13, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f18, f16, f16, f20, dyn
csrrs x17, fflags, x0
fminm.d f15, f14, f20
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
sraw x18, x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x14, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f18, x20
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, dyn
csrrs x17, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919037
amoxor.w.aq x20, x14, (x10)
maxu x20, x16, x13
fleq.s x13, f18, f13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f18, f18, f17, f19, rmm
csrrs x14, fflags, x0
flt.s x13, f13, f15
csrrs x19, fflags, x0
fmv.x.d x16, f17
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x13
c.add x15, x14
subw x14, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x20, x16, x13
fmsub.s f14, f20, f15, f20, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
mulw x19, x20, x18
li x9, 2415919032
amoand.d x17, x20, (x9)
fli.s f18, 1.5
csrrs x14, fflags, x0
add.uw x20, x18, x13
fcvt.l.s x17, f17, rup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 20
li x11, 2415919064
lh x15, 6(x11)
max x15, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x19
c.mv x14, x16
c.addw x13, x15
zext.h x16, x17
li x9, 2415919068
c.ld x14, 8(x9)
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x10)
fsgnj.d f16, f14, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x18, f16, f19
csrrs x20, fflags, x0
li x9, 2415919054
fsd f14, 12(x9)
csrrs x20, fflags, x0
li x9, 2415919061
amomin.w.aq x15, x14, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919036
amomin.d x15, x17, (x11)
c.and x13, x15
fround.s f16, f17, rdn
csrrs x15, fflags, x0
fmsub.s f13, f20, f20, f20, rne
csrrs x20, fflags, x0
li x11, 2415919041
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x15, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x13
fmadd.s f15, f20, f18, f18, dyn
csrrs x17, fflags, x0
fsgnj.d f17, f19, f19
csrrs x13, fflags, x0
c.ebreak
binvi x15, x19, 1
li x19, -1 # SDModel boundary_value: integer boundary operand
bext x15, x19, x15
li x8, 2415919047
lbu x20, 11(x8)
fmv.x.d x16, f13
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x16, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
sra x14, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, rdn
csrrs x13, fflags, x0
c.sub x15, x14
fleq.s x15, f17, f13
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x18, (x12)
fcvt.s.lu f20, x15, dyn
csrrs x13, fflags, x0
li x11, 2415919047
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 16
zext.h x16, x17
flt.d x15, f14, f15
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x16, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x13, f16
csrrs x19, fflags, x0
ctzw x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x17, 33
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x13, f20, f13
csrrs x14, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 16(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x14
fmsub.s f18, f18, f20, f13, dyn
csrrs x15, fflags, x0
fleq.d x13, f19, f14
csrrs x18, fflags, x0
fcvt.d.w f16, x17
csrrs x16, fflags, x0
sh1add x18, x15, x19
li x9, 2415919040
c.ld x14, 0(x9)
slti x16, x15, -502
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 34
remu x18, x14, x17
sraw x19, x13, x16
fcvt.wu.s x19, f15, rtz
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x16, x15
fcvt.lu.d x16, f16, dyn
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x9)
csrrs x18, fflags, x0
feq.s x16, f17, f20
csrrs x13, fflags, x0
mulw x16, x19, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919035
flw f16, 4(x8)
csrrs x15, fflags, x0
bclr x14, x15, x18
fmaxm.s f17, f18, f19
csrrs x16, fflags, x0
sext.h x19, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x18, (x10)
feq.s x19, f14, f15
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x19, (x9)
fence.i
and x17, x13, x19
li x2, 2415919067
c.sdsp x17, 8(sp)
sext.h x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x19, (x12)
fltq.d x17, f16, f17
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x17, x18
fence.i
li x11, 2415919067
amoor.w.aqrl x17, x17, (x11)
fnmadd.d f16, f18, f15, f15, rne
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x15
fcvt.s.lu f19, x20, rdn
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 61
sh3add.uw x18, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f17, f18, f19
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
froundnx.d f16, f17, rup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x14, fflags, x0
xor x14, x20, x14
sh2add x16, x16, x19
fsub.s f16, f18, f18, rtz
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
clzw x19, x15
li x11, 2415919059
flw f19, 3(x11)
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x20, x14
li x8, 2415919062
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f17, f13, f20
csrrs x13, fflags, x0
fcvt.s.l f20, x19, rdn
csrrs x15, fflags, x0
fmv.d.x f19, x20
csrrs x13, fflags, x0
fcvt.lu.d x13, f14, rup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 8
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x10, 2415919060
c.ld x15, 8(x10)
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x20, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, 1835
fmaxm.d f13, f13, f16
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x14
fltq.s x16, f16, f13
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x17, x14
sra x20, x14, x17
c.li x16, 5
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x14
bexti x19, x19, 50
li x9, 2415919032
lw x13, 4(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 46
mulhu x14, x14, x17
clzw x18, x19
li x9, 2415919059
lh x13, 16(x9)
fnmsub.d f20, f20, f19, f17, dyn
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 19
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919058
li x19, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x17, (x12)
ctz x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f16, f19, f20, rdn
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 2(x10)
csrrs x15, fflags, x0
li x10, 2415919064
amomin.w x16, x16, (x10)
li x10, 2415919041
amoor.d.aqrl x15, x13, (x10)
rem x14, x15, x13
lui x14, 110592
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x17, x17, 24
fleq.d x19, f19, f13
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x13, x18
c.addi x20, -4
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x16, x14
sh3add x15, x15, x19
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x20
sh1add.uw x19, x15, x18
fence.i
and x20, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x13, fflags, x0
fadd.s f20, f16, f20, dyn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x13, x13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpopw x13, x19
fcvt.d.l f16, x14, rtz
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x20
fcvt.s.l f16, x17, dyn
csrrs x17, fflags, x0
fnmsub.d f17, f17, f20, f16, dyn
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x19
c.add x20, x18
fence.tso
fsqrt.d f18, f15, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fsub.d f14, f20, f20, rup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 628
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x17, 1921
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
fminm.s f17, f18, f13
csrrs x19, fflags, x0
mulh x16, x15, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1814
li x12, 2415919063
c.sd x13, 16(x12)
divuw x18, x17, x19
fmin.s f20, f19, f19
csrrs x16, fflags, x0
fence.i
sra x20, x14, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2566950438 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 959351723 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x19, x20
sraw x20, x16, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
max x13, x13, x20
fmax.s f19, f13, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
bexti x18, x15, 33
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x16, x20, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x19, -873
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x13
clz x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x15, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x14
fnmsub.s f16, f17, f17, f14, rtz
csrrs x18, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x20
fmax.d f18, f18, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x18, x15, 22
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 7(x8)
c.lui x20, 0x6
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 20
mul x13, x14, x16
srai x13, x17, 12
fmaxm.s f14, f16, f18
csrrs x20, fflags, x0
li x8, 2415919034
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x18, (x8)
li x2, 2415919041
c.sdsp x16, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x13, (x8)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 12(x9)
csrrs x17, fflags, x0
li x9, 2415919063
amomax.d.aq x20, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f14, 1.25
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
fence rw, r
cpop x15, x19
li x10, 2415919051
amoand.d.rl x19, x15, (x10)
feq.d x13, f17, f13
csrrs x17, fflags, x0
minu x14, x18, x16
fcvt.l.d x15, f13, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x15
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x8)
fdiv.d f13, f16, f19, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x13, dscratch0, 30
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x17, 4
and x17, x15, x20
fence.tso
li x10, 2415919049
fld f17, 11(x10)
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x15
slliw x19, x18, 22
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
fsgnjx.d f16, f20, f20
csrrs x16, fflags, x0
li x11, 2415919040
sd x20, 0(x11)
fleq.s x13, f14, f16
csrrs x18, fflags, x0
fence.tso
slliw x19, x16, 7
c.srai x15, 28
fcvt.lu.d x20, f14, rup
csrrs x13, fflags, x0
fmadd.d f19, f15, f15, f18, rne
csrrs x17, fflags, x0
li x11, 2415919039
amoxor.d.aqrl x19, x16, (x11)
li x9, 2415919057
amoand.d x19, x18, (x9)
fleq.s x16, f19, f14
csrrs x19, fflags, x0
c.li x17, 23
ctzw x16, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 16(x10)
srlw x16, x18, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x8)
li x10, 2415919061
amoand.d.aqrl x19, x15, (x10)
c.addiw x13, -31
li x12, 2415919071
c.ld x15, 0(x12)
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x17
fminm.s f20, f18, f17
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x20, x18, x17
fadd.d f17, f20, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x16, f13, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x15, x16, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x14, x16, 140
bseti x15, x13, 61
li x10, 2415919055
amoor.w.aqrl x20, x19, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x14
c.andi x13, 31
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x14, (x12)
fence.tso
fmv.x.w x16, f16
csrrs x16, fflags, x0
fdiv.d f17, f19, f16, rtz
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x12)
csrrs x20, fflags, x0
li x12, 2415919036
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x20, (x12)
addiw x14, x20, -766
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 0(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 11
fsgnj.s f20, f13, f15
csrrs x17, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x18, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x13, 1343
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x19, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
cpop x18, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x20, 0
li x10, 2415919034
fsd f17, 9(x10)
csrrs x18, fflags, x0
fcvt.l.d x14, f16, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f15, f18, f17
csrrs x18, fflags, x0
fmul.s f19, f14, f16, rdn
csrrs x15, fflags, x0
fence.i
li x8, 2415919045
amomax.w.rl x17, x14, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fcvt.d.lu f18, x16, dyn
csrrs x20, fflags, x0
lui x17, 544768
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
feq.s x16, f20, f18
csrrs x19, fflags, x0
fence ir, i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x20, x15
fdiv.d f14, f14, f15, rtz
csrrs x18, fflags, x0
sh1add.uw x16, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -4
mulhu x16, x18, x16
addw x17, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x18, x17, x19
sh3add.uw x13, x19, x16
fence iow, ir
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919048
amomaxu.w.aq x13, x17, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, 7
li x2, 2415919060
c.ldsp x15, 16(sp)
fsgnjx.s f14, f17, f15
csrrs x15, fflags, x0
fcvt.s.l f20, x14, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x13, x15, 1900
fdiv.d f20, f13, f13, dyn
csrrs x15, fflags, x0
ctzw x20, x17
remw x19, x15, x19
bset x15, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x14
srli x17, x15, 59
li x10, 2415919058
amomin.w.rl x16, x15, (x10)
fsub.d f18, f20, f19, rmm
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
fcvt.d.l f16, x15, dyn
csrrs x20, fflags, x0
li x12, 2415919032
amoswap.d.rl x13, x19, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x10, 2415919061
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x14, (x10)
li x10, 2415919036
li x16, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x16, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x20, (x8)
fence.i
feq.d x18, f15, f20
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x15
add x13, x16, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x16, x14
div x15, x13, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 12
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 30
li x11, 2415919038
lh x18, 1(x11)
li x2, 2415919051
c.lwsp x18, 0(sp)
c.add x20, x18
fmsub.d f18, f15, f13, f14, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919060
flw f20, 6(x12)
csrrs x18, fflags, x0
li x8, 2415919041
lh x14, 8(x8)
fnmsub.d f16, f13, f14, f13, rmm
csrrs x20, fflags, x0
fsub.s f18, f13, f16, rup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x11)
divu x17, x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
ctzw x18, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x14, x19
flt.d x18, f18, f13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x14, x18, 35
fmsub.d f19, f15, f17, f16, rmm
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x14, x14
flt.d x19, f15, f20
csrrs x16, fflags, x0
li x10, 2415919072
amomax.w x18, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f19, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x15, (x9)
srliw x13, x19, 20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x20, f17, f16
csrrs x17, fflags, x0
ctzw x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x14, 61
fcvt.l.d x13, f15, rup
csrrs x16, fflags, x0
feq.s x16, f16, f14
csrrs x17, fflags, x0
add.uw x14, x16, x17
mul x14, x20, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x17, (x8)
fcvt.d.s f14, f19
csrrs x14, fflags, x0
c.srli x13, 15
fence iorw, io
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x19
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x12)
fmul.s f19, f15, f14, dyn
csrrs x14, fflags, x0
li x12, 2415919062
amominu.d x17, x18, (x12)
fnmadd.d f19, f13, f15, f20, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f14, x13, dyn
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x18, x16, (x10)
fmsub.s f13, f14, f14, f16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x13
slt x17, x19, x16
froundnx.s f18, f14, dyn
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x14, x13
li x11, 2415919052
c.sd x15, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x13
fcvt.lu.d x16, f15, rup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x15, x16
li x9, 2415919046
lbu x17, 5(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x20
mulhsu x20, x17, x20
li x10, 2415919040
sw x20, 15(x10)
srliw x18, x19, 8
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x20, (x8)
binvi x15, x18, 61
c.nop
fcvt.s.l f14, x19, rmm
csrrs x15, fflags, x0
li x8, 2415919061
c.sw x15, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x17, -7419713307694894079
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch1, x17
li x9, 2415919042
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x14, (x9)
bext x14, x20, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x16
fsqrt.d f20, f20, rdn
csrrs x14, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence irw, ior
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x15, x18
slli x16, x13, 19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rmm
csrrs x13, fflags, x0
fmax.d f20, f13, f16
csrrs x17, fflags, x0
mulhsu x18, x19, x17
fleq.s x14, f19, f14
csrrs x13, fflags, x0
c.lui x19, 0xfffe0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1564242481 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f18, 0.4375
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 7
li x10, 2415919056
amoadd.d x16, x15, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x16, 9
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f19, x20, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f15, f20
csrrs x19, fflags, x0
fleq.d x18, f18, f16
csrrs x16, fflags, x0
sh2add x20, x18, x16
sub x13, x14, x15
c.and x14, x15
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x11)
li x2, 2415919063
c.sdsp x15, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 8
max x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x15, -28
fcvt.wu.s x18, f19, rdn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x14, (x8)
fcvt.d.lu f20, x15, dyn
csrrs x18, fflags, x0
fmaxm.s f16, f14, f13
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x15, x16
flt.d x18, f16, f18
csrrs x19, fflags, x0
li x10, 2415919033
sh x17, 0(x10)
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
fsgnjx.s f16, f16, f14
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x20, (x11)
li x10, 2415919055
amoadd.w x18, x18, (x10)
sraiw x13, x17, 19
fence.i
li x8, 2415919067
c.sw x13, 12(x8)
li x9, 2415919035
c.ld x13, 0(x9)
ori x13, x13, -150
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x17
li x12, 2415919054
lwu x13, 5(x12)
sh3add.uw x19, x20, x15
fsgnj.d f15, f19, f17
csrrs x13, fflags, x0
andi x16, x14, -419
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f14, f17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919044
flw f19, 10(x10)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f18, f17, f15, f20, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x9, 2415919041
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x19, (x9)
sh3add x15, x13, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x18, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x13, x18, 34
fclass.d x14, f13
csrrs x15, fflags, x0
max x17, x13, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x20, x17, x13
cpopw x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x18
c.lui x13, 0xffffc
mulh x16, x15, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 1237
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 10(x8)
csrrs x20, fflags, x0
fcvt.lu.s x15, f15, rmm
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x14
fence irw, ow
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -21
add x20, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli x17, x13, 51
c.ebreak
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f16, f18, rdn
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x18
fminm.s f13, f14, f13
csrrs x18, fflags, x0
c.nop
fcvt.d.lu f14, x20, dyn
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x9, 2415919038
lb x19, 5(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x16, x13
fsgnj.d f13, f18, f16
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x20
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmv.x.w x17, f19
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x18
srliw x14, x14, 23
fcvtmod.w.d x13, f13, rtz
csrrs x13, fflags, x0
srai x17, x16, 42
min x16, x14, x17
li x15, 25
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x15
fsgnjx.s f17, f20, f14
csrrs x17, fflags, x0
srli x16, x19, 20
c.or x14, x13
fmin.d f19, f20, f14
csrrs x17, fflags, x0
srliw x18, x16, 10
li x9, 2415919047
flw f15, 15(x9)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
fsgnj.d f14, f13, f13
csrrs x16, fflags, x0
fmv.x.d x18, f18
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rmm
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 58
bclr x20, x18, x15
li x9, 2415919071
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x19, (x9)
csrrci x20, mcause, 11
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
remu x19, x17, x13
fsub.d f18, f19, f16, rup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 0(x11)
fli.s f20, 2.5
csrrs x18, fflags, x0
li x11, 2415919067
amominu.w.rl x17, x15, (x11)
binv x20, x17, x16
li x10, 2415919065
amomin.d x18, x14, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x13, 46
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x19, fflags, x0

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