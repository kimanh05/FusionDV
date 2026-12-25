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
li x13, 0xf5d77eb6b08f84e6
li x14, 0x82841d7ea00bac2f
li x15, 0x323c709e8140e3b8
li x16, 0x5f8889458b854c47
li x17, 0x1740a79d7945bc3f
li x18, 0x339d464dd927317
li x19, 0xe253c9006370059
li x20, 0xe3a1c568e0b0eea2
li x8, 0x6fcdbede82a64083
fmv.d.x f13, x8
li x8, 0xae6032f65a3c3e52
fmv.d.x f14, x8
li x8, 0x927c01966270b4f3
fmv.d.x f15, x8
li x8, 0xe578e4021dcd7275
fmv.d.x f16, x8
li x8, 0x1222bb13854be383
fmv.d.x f17, x8
li x8, 0x2217f0de74b21a64
fmv.d.x f18, x8
li x8, 0x2d9adff65c6fda45
fmv.d.x f19, x8
li x8, 0x8931117daffacf63
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcd6664093af09ad3
sd x10, 0(x9)
li x10, 0x95fa631158ebc485
sd x10, 8(x9)
li x10, 0x804b1087f8ccbced
sd x10, 16(x9)
li x10, 0x890ca0125749398f
sd x10, 24(x9)
li x10, 0x181fb58aa74ae256
sd x10, 32(x9)
li x10, 0xd3c3e380df61f86c
sd x10, 40(x9)
li x10, 0xcd70575af5d087a9
sd x10, 48(x9)
li x10, 0x85283cd2766568df
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x20, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x19, 21
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x16, 129
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 36
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.li x17, 7
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
fsub.s f20, f18, f18, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 720896
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 40
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 1(x11)
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 9(x10)
csrrs x15, fflags, x0
fleq.d x14, f16, f15
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rmm
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
fminm.d f13, f18, f14
csrrs x20, fflags, x0
fltq.d x19, f19, f16
csrrs x18, fflags, x0
fnmsub.d f13, f17, f17, f17, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x17
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 8(x11)
csrrs x20, fflags, x0
fmaxm.d f18, f16, f18
csrrs x19, fflags, x0
fmsub.d f19, f15, f15, f16, rmm
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x20, x15, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x13
li x12, 2415919037
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x19, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 63
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 5(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x17, f13, f19
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
max x18, x14, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 9(x12)
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x15, x16, -1375
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9111194793476128758
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch1, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919048
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x15, (x10)
fli.d f16, 0x1.0p-3
csrrs x15, fflags, x0
fminm.s f19, f14, f15
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x19, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x13
c.lui x20, 0xfffe0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x15, (x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1959
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 16(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x18, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rmm
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x13, (x8)
fltq.s x14, f20, f14
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rtz
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x15
fmaxm.s f13, f20, f17
csrrs x14, fflags, x0
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x16, (x9)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x12)
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x15, x13, (x12)
fltq.s x15, f19, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x20, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x15, -820
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1704
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x18, (x11)
csrrci x19, dscratch1, 0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 4(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 24
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x14, x19, 4
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x15, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, 2.0
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x16, x20
fence iorw, iow
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 8(x12)
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x20, x16, 1462
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 15(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x15, x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x14, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rdn
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x14, (x8)
li x13, -6421123455827026198
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, instret, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 16(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x15, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 42
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x11)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f18, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 59
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x19, x15, x20
fence i, iow
fltq.d x18, f14, f19
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rtz
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x20, (x12)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x17, (x8)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x15, fflags, x0
fmsub.d f19, f14, f14, f19, rdn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x16
fnmsub.d f20, f13, f20, f20, rmm
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x14, x17
li x14, -2486418817076359629
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x14
lui x17, 32768
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x17, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x18, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 39
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.s x18, f19, f16
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f14, f14
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 4(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x17, x20, x15
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 9(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
fence.tso
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x19, (x12)
fminm.d f14, f19, f13
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 1(x8)
fli.d f14, 0.4375
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 65536.0
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7121643792448873391 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6276844627404023855 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x20, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 20
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 2(x12)
fleq.d x15, f17, f14
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -980
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x13
fmaxm.d f17, f19, f20
csrrs x15, fflags, x0
li x13, -351956226368699507
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 0
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x19
li x10, 2415919038
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x17, x18
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, dyn
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x15, 21
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x15, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x9)
csrrs x17, fflags, x0
fence iorw, rw
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x13, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x14, x16, 42
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x20, (x12)
li x10, 2415919033
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x15, (x10)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x13, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x14, fflags, x0
fmsub.s f19, f13, f13, f19, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 581632
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x19, x15, -1652
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rmm
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f19, f14, f18
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 4
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x19, x14
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f15, f13, f15, f15, dyn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x18, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rne
csrrs x16, fflags, x0
lui x16, 315392
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x13, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 37
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x20, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x18
fleq.d x20, f16, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 45
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x17, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x20, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x17, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f18, f17, f14
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 62
fli.s f17, 1.5
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x15, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, -1682
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 11(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x19, x14
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 14(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x19, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x20, (x9)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 2(x11)
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f15, 3.0
csrrs x18, fflags, x0
c.lui x17, 0xffffd
csrrsi x19, mtval, 17
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 12(x10)
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x17, 909
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x15
fence iorw, iw
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x18, x14, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x17, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x19, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x13, x19, x18
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 15(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x19, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x18
fence.i
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x13
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 16(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x17, fflags, x0
fnmsub.d f19, f17, f17, f16, rtz
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x19, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 11(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
max x17, x14, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x19
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 3(x11)
fli.s f19, inf
csrrs x14, fflags, x0
fli.d f14, 2.0
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 1
fence.tso
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x17
csrrsi x16, dpc, 12
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x19, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x16, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x19, (x11)
li x11, 2415919044
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x18, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x16, f15, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x15, x18, 463
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, -29
fence ow, o
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x20, -229
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919035
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x18, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x19, 14
fltq.d x20, f19, f18
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 25
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x19
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x20, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x15, fflags, x0
fmaxm.s f15, f17, f19
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x18, (x9)
li x15, 1107821648
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x16, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x19, x18, 6
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x17, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x14, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x9, 2415919032
li x18, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x13, -1738
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3681026868 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 863245297 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x13, x17, -128
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x19, -1636
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 30
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x13, -1199
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 11
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 8(x12)
fence.i
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f19, 65536.0
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 12(x11)
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x14, 32
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x18, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x19, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f16, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x20, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rmm
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x15, x15
fleq.s x13, f19, f13
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x10, 2415919040
li x15, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x13, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 36
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 6
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x20, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x17, f20, f16
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x17, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x20, -24
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 26
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, dyn
csrrs x15, fflags, x0
fmaxm.d f17, f15, f20
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, -20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x15, x13
fli.d f18, 0x1.0p-15
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x19, -1787
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -9
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x17
fmadd.s f18, f20, f20, f19, rmm
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x15, x13, x20
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x13, x13, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x17, (x10)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rtz
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x13, -330
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 61
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x13
c.li x19, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence ior, ior
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4332442816590704865 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -73829246809039146 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f18, f18, f18
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x19, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x14, (x8)
fence.tso
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x14, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 35
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 8(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
add x14, x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x18, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x19, x20, 439
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x19
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rne
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x15, (x11)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 3(x8)
c.li x18, -23
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x14, x13
li x8, 2415919066
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x20, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x16, (x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x15, (x11)
fleq.s x18, f20, f17
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x15, fflags, x0
fli.d f14, 1.5
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f20, f15, f20
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x14, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x20, -758
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 24
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
fleq.d x19, f19, f17
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x14, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x15, (x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919072
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x16, (x10)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x9)
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 656
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 5(x12)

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