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
li x13, 0x517137da44770833
li x14, 0xdc8d16ef73b44592
li x15, 0x1c9e11f79b87562d
li x16, 0xc6336947e808e1fa
li x17, 0xd928edd355162180
li x18, 0x1cff6c24bc456a14
li x19, 0xb697b17ba71dafec
li x20, 0x90466d437cf34c0
li x8, 0xac1f3946b091f27d
fmv.d.x f13, x8
li x8, 0x3ae6ce9f7dd29e44
fmv.d.x f14, x8
li x8, 0xd49e0957b7c8487
fmv.d.x f15, x8
li x8, 0x1871f97e351540cf
fmv.d.x f16, x8
li x8, 0x11a131cd65f1a333
fmv.d.x f17, x8
li x8, 0x391e59574307bfe6
fmv.d.x f18, x8
li x8, 0xb6da8570c2af7b6d
fmv.d.x f19, x8
li x8, 0x5111a2eeb0870396
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9757e5bf8052c46
sd x10, 0(x9)
li x10, 0xe7fed10b73482d2
sd x10, 8(x9)
li x10, 0x5368e69ca9d8df9a
sd x10, 16(x9)
li x10, 0x2894c08d84334c46
sd x10, 24(x9)
li x10, 0x9b28866347b7013c
sd x10, 32(x9)
li x10, 0x3b000df1ad2934b8
sd x10, 40(x9)
li x10, 0x9a52348d3b13e3d3
sd x10, 48(x9)
li x10, 0x26fb58d991724d11
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x15, x16
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x16, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x13, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x20, -1122
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x18
fltq.d x13, f20, f18
csrrs x14, fflags, x0
li x9, 2415919052
li x13, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x14, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -19
li x16, -1 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x16, (x11)
feq.s x14, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x18
fleq.s x16, f13, f18
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x14, x20, 22
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 30
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x15, -866
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x13, 51
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x19, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x16, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x17
c.li x20, -3
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x20, x17, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x14, fflags, x0
csrrci x19, mtval2, 3
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
and x16, x13, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
and x15, x19, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x15, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x15, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x14
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 5(x9)
fnmadd.s f16, f15, f15, f17, rdn
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, 28
fli.d f14, 8.0
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f19, f17
csrrs x13, fflags, x0
fleq.s x18, f15, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x14, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rup
csrrs x18, fflags, x0
fnmsub.d f18, f17, f13, f13, rtz
csrrs x19, fflags, x0
fsgnjn.s f16, f19, f19
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x15, -1414
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x13, (x10)
li x9, 2415919046
li x18, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x16, (x9)
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x17, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
max x16, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x10)
fmaxm.s f19, f13, f17
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rmm
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4120059736 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3043271424 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 5
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x19
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 4(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x19, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x20, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8247502194365783423 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9032456173074304917 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x8, 2415919056
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x14, fflags, x0
fnmadd.s f15, f16, f14, f14, rtz
csrrs x16, fflags, x0
fli.s f20, 2.0
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x13
c.ebreak
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 4(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rtz
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x17, (x10)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x19, x19, x14
fleq.s x15, f14, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x13, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x19, x13, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
csrrwi x19, dscratch0, 4
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x18
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
or x19, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rmm
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f16, f18, f17, f17, dyn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x13, (x9)
fence rw, iw
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 9(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1175
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x18, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x15, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 7(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 27
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x13, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x18, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 55
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x20, x13, x17
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x19, f15, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, dyn
csrrs x15, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x17, (x12)
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x18, -1814
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 46
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x16, (x10)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x16, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919068
li x15, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 34
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x16
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 6(x10)
csrrs x20, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rne
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x18, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 29
fsgnjn.s f19, f20, f20
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
li x9, 2415919068
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x16, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x18, 1039
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
fmaxm.s f20, f14, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9098238898893418994 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919064
li x13, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x17, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919043
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x20, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x20, (x12)
fminm.d f18, f19, f15
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -3
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, dyn
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 14(x10)
csrrs x17, fflags, x0
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x15, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x17, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x20, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x15, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 46
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x15, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x17, 346
fsgnjx.s f15, f13, f13
csrrs x20, fflags, x0
fleq.d x13, f15, f20
csrrs x17, fflags, x0
fle.s x20, f14, f14
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
fltq.d x17, f16, f17
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x19, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, dyn
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x14, fflags, x0
fsub.s f18, f14, f14, dyn
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fmadd.s f15, f16, f16, f18, rne
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 1(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x13, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x13
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 9(x11)
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x8)
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x14, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 47
fsgnjx.s f14, f16, f16
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x16, x14, 421
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x15, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x17, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 27
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x16
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 5(x8)
fmaxm.d f14, f13, f18
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x13, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 0x1.0p-16
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1956894121989109868 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2719365315624139715 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x20, x13
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 26
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
fmaxm.s f13, f16, f18
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x20, x18, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, rtz
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x18, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x16, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x18, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x15, (x8)
fence.i
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 5(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f13, f20, f20
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x19, x17
fltq.s x13, f15, f15
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x14, x17, x13
c.ebreak
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 10(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x14
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 724
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 6
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 14(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x20, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x17, x14, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x16
li x12, 2415919059
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x14, (x12)
li x17, 4986988558467166151
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval2, x17
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 10(x9)
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x18, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, 1203
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x17, x19, x17
fmaxm.s f20, f14, f19
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 9(x12)
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x14, x13, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 12
fle.d x19, f16, f16
csrrs x13, fflags, x0
fadd.s f15, f17, f17, rup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x19, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x20, x13, 45
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -813
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rdn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x20, x15, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 14(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fminm.d f16, f13, f19
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x18, -678
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 40
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f18, f15, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x14
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 7(x11)
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -11
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -1921
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x16, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x13, f20, f15
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x16, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x15, fflags, x0
fmin.d f17, f20, f20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x19, 282624
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x17, (x12)
fli.d f14, 0.75
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x17, x17
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 1(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 11
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x16, time, 15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919059
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x13, (x10)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x10)
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x16
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x9)
csrrs x16, fflags, x0
fmaxm.s f15, f16, f16
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 5
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 31
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x17, x18, x15
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 1
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 9
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x14, x15
fminm.s f13, f16, f15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x14
fence orw, r
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x19, x20, 2
fnmadd.s f13, f15, f20, f20, dyn
csrrs x18, fflags, x0
fdiv.s f13, f14, f14, rne
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 55
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x16, (x11)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 7(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -1
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
csrrsi x20, time, 9
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 828424046 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 5(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x18, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 0(x12)
flt.d x16, f13, f13
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x17, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x18, x13, x16
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 782336
lui x14, 933888
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x17
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 11(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f14, f16, f16, f19, dyn
csrrs x17, fflags, x0
fleq.d x14, f20, f18
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x18, x17, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 1(x10)
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919062
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x16, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x16, -9
fmaxm.d f14, f14, f14
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x15
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x17, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
max x14, x13, x19
fmin.s f15, f19, f19
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 16(x10)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f15, f15, f15
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x19, (x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 15(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 27
c.nop
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x20, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919050
li x19, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x15, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x14, x13, 56
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 58
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x18, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x18, x16
fence.i
li x8, 2415919060
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x19, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x14, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x17, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x15
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence or, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 784405910 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2294084490 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 14(x8)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x18, f16, f15
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x15, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x14, 18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x18, x18, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x18, 707
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x16, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x16, x14, x15
fle.s x17, f14, f14
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 5(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x13, x19, 43
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x15, f20, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x18, (x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x16, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -777
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -408
fence irw, iorw
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x13, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, dyn
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x15, (x8)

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