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
li x13, 0xd9fb97289345dff3
li x14, 0x4920473b8e9ad872
li x15, 0x877bc3ef10dcb5db
li x16, 0x33a2ef7c06651ed7
li x17, 0x1d88594e55cd16b4
li x18, 0xa1d6b282d4469cc7
li x19, 0xa66ec680c1c52f33
li x20, 0xcb08cab5093f4936
li x8, 0x4b9eae2c9feb307d
fmv.d.x f13, x8
li x8, 0x75adc61666a420ab
fmv.d.x f14, x8
li x8, 0x25da630299914e52
fmv.d.x f15, x8
li x8, 0x953cbac2f93b99e9
fmv.d.x f16, x8
li x8, 0xd61afcacdeb39edb
fmv.d.x f17, x8
li x8, 0xd5c4abf51e453e09
fmv.d.x f18, x8
li x8, 0x26da7c4b22d0a564
fmv.d.x f19, x8
li x8, 0xf0e015bfc8d9d392
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c0af706b60dc6e5
sd x10, 0(x9)
li x10, 0x48fdd306aea63fdb
sd x10, 8(x9)
li x10, 0xf07342c82b758ef4
sd x10, 16(x9)
li x10, 0xa72a910f7e569242
sd x10, 24(x9)
li x10, 0x54fee33971f02222
sd x10, 32(x9)
li x10, 0xb922960d4d40927a
sd x10, 40(x9)
li x10, 0x4af6ff81ec3d21ff
sd x10, 48(x9)
li x10, 0x7fd5d4f4731cce1c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.d f18, f13, rup
csrrs x15, fflags, x0
fsqrt.s f16, f15, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 8(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x20
flt.s x17, f18, f15
csrrs x13, fflags, x0
li x8, 2415919058
c.sw x13, 12(x8)
ctzw x13, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919040
amoadd.d.rl x19, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x13, (x8)
c.add x16, x19
c.li x17, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919065
sd x20, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919070
amomaxu.d x17, x20, (x9)
fence ir, io
li x12, 2415919046
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x16, (x12)
li x10, 2415919051
c.ld x15, 8(x10)
fminm.s f14, f15, f15
csrrs x18, fflags, x0
fmin.s f16, f17, f17
csrrs x18, fflags, x0
bseti x17, x14, 17
sh1add.uw x19, x14, x16
fence.i
min x15, x18, x14
fsqrt.s f16, f13, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x17, f17
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 4
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x18
li x18, -6640661703028548232
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x14, x13, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x13
fmadd.d f20, f16, f17, f17, rmm
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 0
fcvt.d.w f15, x14
csrrs x19, fflags, x0
fence.i
sh1add.uw x19, x13, x16
li x8, 2415919067
amoxor.w x13, x18, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 12
csrrsi x14, dcsr, 8
fmadd.d f15, f19, f16, f17, dyn
csrrs x19, fflags, x0
fcvt.d.s f16, f18
csrrs x15, fflags, x0
clzw x16, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
c.li x18, -21
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x18
fmsub.s f19, f16, f18, f17, rup
csrrs x14, fflags, x0
fsgnjx.d f20, f19, f18
csrrs x17, fflags, x0
slti x16, x13, -703
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 8
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x15, (x8)
mul x17, x20, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x18, x17, x15
fleq.s x14, f13, f19
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x14, fflags, x0
srliw x16, x15, 18
or x16, x16, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 8(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x13
li x8, 2415919049
fsw f20, 12(x8)
csrrs x15, fflags, x0
fmv.x.d x13, f16
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2415919037
amoor.d.aq x14, x15, (x8)
fcvt.s.l f17, x20, rne
csrrs x16, fflags, x0
froundnx.s f14, f13, rup
csrrs x19, fflags, x0
cpop x17, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x17, x15, (x10)
fmv.d.x f20, x17
csrrs x13, fflags, x0
fence i, ior
bclri x17, x14, 6
bexti x15, x14, 9
li x12, 2415919040
fld f16, 7(x12)
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.s f13, f18, f14, rdn
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x16, (x10)
sh2add x14, x14, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x16, x19
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x14, x20
c.srai x13, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f20, f19, f19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x18, (x9)
fmin.s f16, f16, f18
csrrs x14, fflags, x0
fsub.s f20, f13, f18, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x12, 2415919050
fsd f13, 0(x12)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x13, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 19
c.lui x13, 0x4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x19, (x11)
div x17, x19, x18
and x14, x16, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
c.addi x16, 30
fmul.s f14, f13, f13, rdn
csrrs x16, fflags, x0
bseti x19, x15, 32
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x13, (x8)
li x11, 2415919053
amoswap.w.aq x14, x17, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rmm
csrrs x17, fflags, x0
fmsub.s f19, f14, f16, f15, rup
csrrs x17, fflags, x0
fence.i
li x10, 2415919042
fsw f17, 11(x10)
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x17, x17
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 13(x11)
csrrs x18, fflags, x0
fmaxm.d f19, f20, f19
csrrs x15, fflags, x0
slt x18, x20, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 489
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x14, (x8)
bclr x15, x15, x15
sllw x13, x19, x15
slt x20, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x16, f16, f13
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x20
subw x15, x13, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli.uw x20, x18, 51
li x8, 2415919069
amoadd.w.rl x15, x13, (x8)
sra x17, x19, x18
c.ebreak
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x19, 23
sraw x16, x17, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x8, 2415919049
fsd f17, 13(x8)
csrrs x15, fflags, x0
li x9, 2415919057
ld x19, 6(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 14
srl x17, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x16, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 42
fcvt.d.l f20, x13, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 24
addiw x14, x16, 501
fence.i
fsgnj.d f17, f16, f16
csrrs x17, fflags, x0
c.nop
li x8, 2415919035
fld f15, 6(x8)
csrrs x20, fflags, x0
fclass.s x14, f17
csrrs x18, fflags, x0
froundnx.d f16, f20, rtz
csrrs x14, fflags, x0
li x10, 2415919044
lw x14, 12(x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x15, fflags, x0
li x2, 2415919054
c.swsp x17, 16(sp)
cpopw x17, x13
mulh x20, x13, x20
fence or, ior
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rtz
csrrs x13, fflags, x0
sllw x14, x13, x15
lui x16, 237568
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x14
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f15, f16, f15
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x17, x18, 45
divu x18, x20, x15
li x10, 2415919056
amoswap.w.rl x16, x15, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x13, (x9)
remu x17, x20, x15
li x10, 2415919046
lb x18, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
min x17, x18, x17
sub x15, x20, x16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 11(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x18
fmadd.d f16, f17, f16, f14, rup
csrrs x20, fflags, x0
sh1add x17, x20, x15
slliw x15, x18, 13
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 11(x9)
fence.i
slli x14, x19, 0
feq.s x13, f14, f16
csrrs x20, fflags, x0
c.and x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
cpop x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x19, x15, -188
fli.s f17, 0.5
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x20, x19
fsqrt.d f14, f15, rup
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli x14, x16, 60
li x9, 2415919066
flw f18, 14(x9)
csrrs x15, fflags, x0
fsgnjn.d f19, f13, f15
csrrs x16, fflags, x0
fleq.d x13, f20, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919041
amoxor.w x20, x14, (x11)
c.slli x19, 36
sh3add.uw x15, x16, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x20, x15, x19
fcvtmod.w.d x20, f13, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f15, f19, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 8
minu x16, x19, x16
fround.d f20, f18, dyn
csrrs x15, fflags, x0
li x8, 2415919051
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x19, (x8)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919033
c.sd x14, 0(x10)
c.sub x15, x14
li x8, 2415919043
amoand.d.aqrl x19, x17, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x13, x18, x13
fclass.d x18, f13
csrrs x15, fflags, x0
fmin.s f16, f15, f17
csrrs x20, fflags, x0
fround.s f14, f15, rmm
csrrs x15, fflags, x0
fsub.d f18, f13, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919051
amomax.d x17, x17, (x11)
sraiw x18, x15, 13
ctzw x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x20, 0x12
c.add x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x13, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 57
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x16
c.ebreak
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
froundnx.d f19, f19, dyn
csrrs x14, fflags, x0
fence.i
fmaxm.s f20, f19, f17
csrrs x13, fflags, x0
slt x14, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1757686084 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1051698956 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 62
li x2, 2415919033
c.lwsp x18, 8(sp)
bext x15, x17, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x19, x20
li x8, 2415919055
amoswap.w.rl x15, x19, (x8)
fmv.x.d x18, f20
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x13
sraiw x15, x17, 4
feq.d x19, f18, f13
csrrs x15, fflags, x0
c.addw x15, x14
slliw x19, x19, 9
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x19, x15
bclr x20, x18, x18
feq.d x14, f15, f13
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x18, 1142
slliw x17, x13, 30
fli.s f14, 8.0
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x13
fminm.s f18, f19, f18
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f20, f17, f16, f13, dyn
csrrs x17, fflags, x0
li x8, 2415919042
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x13, (x8)
maxu x14, x18, x18
bset x19, x20, x17
fmsub.s f19, f16, f16, f14, rmm
csrrs x20, fflags, x0
fcvt.w.s x18, f20, rtz
csrrs x13, fflags, x0
max x13, x15, x13
slli.uw x20, x13, 25
slli.uw x20, x18, 20
fcvt.w.s x18, f13, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x9, 2415919044
sw x17, 15(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
c.mv x14, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x20, fflags, x0
li x12, 2415919057
fsw f17, 12(x12)
csrrs x20, fflags, x0
addw x15, x15, x17
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x20
fmv.x.w x20, f17
csrrs x14, fflags, x0
mulhu x17, x13, x13
addw x14, x14, x13
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x18
fleq.s x17, f20, f17
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x18, x15
xor x19, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x19, x14, -1399
li x10, 2415919037
amoadd.w.aqrl x13, x15, (x10)
mul x13, x18, x17
fence.tso
fsub.d f18, f13, f19, dyn
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -25
fsub.d f16, f19, f13, rdn
csrrs x20, fflags, x0
fcvt.l.s x18, f16, rdn
csrrs x20, fflags, x0
slli.uw x17, x16, 36
srai x20, x13, 61
c.and x14, x14
li x8, 2415919043
amoor.w.aqrl x18, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x14, f16, f13
csrrs x19, fflags, x0
li x9, 2415919046
amoand.w.aq x13, x13, (x9)
div x14, x13, x17
li x8, 2415919051
amominu.d.aq x19, x18, (x8)
c.subw x14, x13
bexti x13, x16, 12
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
fadd.s f14, f17, f19, rdn
csrrs x19, fflags, x0
li x11, 2415919047
amominu.w.aqrl x16, x20, (x11)
li x9, 2415919071
amomax.d.rl x18, x20, (x9)
sll x15, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x15, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x20, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
orc.b x18, x16
subw x15, x17, x14
c.addiw x18, 25
slli x18, x14, 7
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rne
csrrs x17, fflags, x0
c.addi16sp sp, 16
zext.h x15, x18
fmsub.d f17, f20, f17, f16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f20, f18, f19, rup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x13, -32
fminm.d f16, f13, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f17, f14, f15, f19, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 4
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x19, x16
fence.tso
fence.i
li x9, 2415919070
amoadd.d x13, x20, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -740991180387049890 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2289757249806484776 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x19, f14, rdn
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x18, -313
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 10
li x11, 2415919034
sw x15, 11(x11)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919035
amoand.w.rl x17, x19, (x9)
fmadd.s f19, f15, f17, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919033
fld f17, 4(x12)
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x16, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 10(x11)
fcvt.lu.s x18, f18, rmm
csrrs x18, fflags, x0
srli x17, x15, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x14, x18, 55
divu x15, x20, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.d.lu f20, x17, rmm
csrrs x16, fflags, x0
sh3add.uw x19, x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, dyn
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 16(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fround.d f13, f19, rmm
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x15, fflags, x0
li x8, 2415919062
amoxor.d.aq x14, x16, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x14, (x11)
li x9, 2415919071
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x13, (x9)
fence iw, iw
sraw x15, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x18, x18, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -21
li x12, 2415919070
flw f18, 13(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 590690264 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1299664083 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence iw, iw
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x15, x15
div x17, x13, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x16, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x15, x18
c.sub x13, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 4
slt x13, x18, x14
bexti x16, x14, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x9, 2415919033
amoor.d.aq x17, x13, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -28
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x15
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rup
csrrs x20, fflags, x0
clzw x13, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x18, x20
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x15, x13, x15
fadd.d f19, f20, f19, rtz
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 1906
fmaxm.d f18, f14, f13
csrrs x17, fflags, x0
li x9, 2415919057
sd x17, 4(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2422054714 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2925186667 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 8(x12)
csrrs x13, fflags, x0
fcvt.s.wu f20, x13, dyn
csrrs x13, fflags, x0
fadd.d f17, f15, f16, rne
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
zext.h x17, x19
srli x16, x15, 47
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x18, x14, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
min x20, x14, x15
slti x19, x18, -1330
fcvt.wu.d x14, f14, dyn
csrrs x17, fflags, x0
feq.d x17, f15, f18
csrrs x13, fflags, x0
fminm.d f18, f17, f19
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x16
fleq.s x17, f16, f18
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x12)
c.slli x15, 15
fnmsub.d f18, f16, f16, f20, rdn
csrrs x13, fflags, x0
fli.d f15, 0x1.0p-7
csrrs x20, fflags, x0
li x10, 2415919058
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x17, (x10)
li x12, 2415919070
amoswap.w.rl x16, x18, (x12)
fence.i
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x11)
fence.tso
remu x14, x13, x19
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x17
li x10, 2415919054
amomaxu.w.aq x18, x15, (x10)
li x10, 2415919058
amoor.d x17, x20, (x10)
sh1add x18, x20, x13
or x19, x14, x17
fsgnj.d f15, f14, f20
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
ori x18, x16, -1073
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x17, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x19, 55
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x10)
c.mv x18, x16
div x14, x20, x14
froundnx.d f20, f16, rtz
csrrs x17, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
csrrsi x17, dpc, 2
fltq.d x19, f17, f17
csrrs x18, fflags, x0
fminm.s f20, f16, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x17, x14, x15
mulhsu x13, x13, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x13, (x10)
fmadd.s f15, f13, f14, f18, dyn
csrrs x14, fflags, x0
li x12, 2415919072
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x13, (x12)
sh2add x18, x19, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x17, fflags, x0
mulhsu x17, x20, x16
mulh x18, x14, x16
c.slli x17, 25
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 11(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x19, x19
sraw x16, x13, x20
slli x15, x16, 2
xor x16, x14, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x16
fcvt.s.w f19, x17, rne
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x18, x14, x14
li x9, 2415919068
c.ld x15, 8(x9)
fcvt.s.lu f20, x17, rup
csrrs x14, fflags, x0
li x8, 2415919059
amoxor.w.rl x17, x16, (x8)
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 6(x10)
slliw x16, x20, 27
fnmadd.s f20, f15, f15, f18, dyn
csrrs x16, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
add.uw x15, x18, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x14, x20, x20
fsqrt.s f13, f13, rtz
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rdn
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 4(x8)
froundnx.d f16, f18, dyn
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 29
fnmsub.s f14, f20, f14, f17, rne
csrrs x20, fflags, x0
remuw x18, x15, x14
fence rw, ior
srai x18, x14, 12
fmv.w.x f18, x16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x9)
li x2, 2415919056
c.swsp x18, 0(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 0(x10)
srai x20, x17, 39
feq.s x16, f20, f14
csrrs x18, fflags, x0
fcvt.s.d f15, f13, rdn
csrrs x17, fflags, x0
fcvt.d.l f13, x17, rmm
csrrs x17, fflags, x0
li x8, 2415919058
fld f18, 11(x8)
csrrs x19, fflags, x0
fltq.d x19, f18, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x18, fflags, x0
zext.h x16, x19
maxu x16, x20, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x20, x17
fltq.d x15, f16, f17
csrrs x19, fflags, x0
fnmadd.s f14, f19, f13, f15, rmm
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 18
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 16(x9)
csrrs x18, fflags, x0
rem x19, x13, x14
fsgnjn.s f14, f15, f15
csrrs x18, fflags, x0
slli x15, x20, 36
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x10, 2415919035
amoand.d.aqrl x15, x20, (x10)
li x2, 2415919058
c.swsp x20, 16(sp)
fence.i
fcvt.d.lu f14, x18, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 26
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x13
c.subw x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
bexti x17, x15, 41
fence.i
c.lui x20, 0xfffe3
li x8, 2415919066
amomin.w.aqrl x16, x13, (x8)
fmv.x.d x14, f13
csrrs x13, fflags, x0
fsgnjn.s f13, f13, f17
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
c.li x16, 28
li x12, 2415919047
fsd f15, 5(x12)
csrrs x15, fflags, x0
li x8, 2415919045
fld f16, 0(x8)
csrrs x16, fflags, x0
li x12, 2415919062
sd x20, 16(x12)
cpop x13, x18
mulhsu x14, x17, x14
li x9, 2415919068
flw f14, 4(x9)
csrrs x14, fflags, x0
c.nop
bexti x18, x19, 36
c.sub x14, x13
fround.s f17, f19, dyn
csrrs x20, fflags, x0
maxu x14, x13, x15
remw x18, x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, dyn
csrrs x15, fflags, x0
fround.s f17, f16, rup
csrrs x18, fflags, x0
remuw x20, x19, x13
addi x14, x13, 1486
add.uw x15, x14, x16
fmaxm.d f20, f20, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f16, x16
csrrs x13, fflags, x0
c.srai x14, 29
fli.s f15, 3.0
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x16
li x10, 2415919071
amoswap.d.aq x19, x20, (x10)
fminm.s f16, f19, f13
csrrs x13, fflags, x0
c.addw x13, x15
fsgnjn.s f14, f14, f14
csrrs x17, fflags, x0
fli.s f18, 0.875
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x14, (x10)
froundnx.s f16, f14, dyn
csrrs x13, fflags, x0
max x13, x17, x18
fle.s x16, f18, f18
csrrs x15, fflags, x0
fltq.s x13, f19, f17
csrrs x18, fflags, x0
c.sub x13, x15
fmv.x.w x18, f17
csrrs x19, fflags, x0
li x8, 2415919061
lb x20, 2(x8)
fmin.s f13, f13, f13
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 8(x9)
flt.s x14, f19, f16
csrrs x18, fflags, x0
fence.i
fsub.d f18, f20, f18, rne
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x13, fflags, x0
fcvt.s.w f17, x15, dyn
csrrs x15, fflags, x0
li x9, 2415919037
ld x18, 14(x9)
fminm.s f13, f15, f15
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x14, 1514
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
feq.s x18, f20, f16
csrrs x18, fflags, x0
remu x16, x20, x16
c.xor x14, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 25
fsgnjn.d f16, f20, f17
csrrs x13, fflags, x0
fadd.d f17, f17, f17, dyn
csrrs x17, fflags, x0
li x11, 2415919046
c.lw x14, 4(x11)
sltu x18, x14, x16
minu x14, x19, x19
fsgnj.d f20, f19, f17
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x14, x17
fclass.s x13, f16
csrrs x19, fflags, x0
li x10, 2415919066
sd x13, 5(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
srliw x14, x20, 5
fmv.w.x f13, x14
csrrs x20, fflags, x0
sll x17, x18, x19
fsqrt.d f14, f17, rup
csrrs x19, fflags, x0
max x18, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919037
c.ldsp x15, 0(sp)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 10(x11)
sh1add.uw x18, x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 26
flt.s x13, f14, f14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 5609240945780384844
csrrw x19, cycle, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x14, 0xfffe1
fltq.s x15, f20, f15
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x18, (x9)
sllw x18, x17, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x14, (x10)
fsqrt.s f16, f17, rdn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 23
fmaxm.s f17, f17, f13
csrrs x14, fflags, x0
bset x16, x16, x14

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