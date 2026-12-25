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
li x13, 0x356c34aa12ed2cdc
li x14, 0xb8e60ed1464faa95
li x15, 0xe1a13fed5707a547
li x16, 0xcc43dc3fa6d73cbd
li x17, 0x191d0ac088a37c0c
li x18, 0xe8fe498816261a06
li x19, 0x96ce6047870d1645
li x20, 0xa121926b04fe58e9
li x8, 0x69e2b6a9a73a526a
fmv.d.x f13, x8
li x8, 0xcde39ee5ab9cefcf
fmv.d.x f14, x8
li x8, 0x18ea26ea42839139
fmv.d.x f15, x8
li x8, 0xf101ddb5b489a20c
fmv.d.x f16, x8
li x8, 0x4e824f85786e5f82
fmv.d.x f17, x8
li x8, 0x46420870dcaeefc2
fmv.d.x f18, x8
li x8, 0x14c687f33a09cc82
fmv.d.x f19, x8
li x8, 0x85c79d52f5c6a400
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4c5c97265570dff
sd x10, 0(x9)
li x10, 0x1d7a942f05316df3
sd x10, 8(x9)
li x10, 0x7714d8857e16e156
sd x10, 16(x9)
li x10, 0x34e8b8f8ea5a5828
sd x10, 24(x9)
li x10, 0xfaaf0762d6d52316
sd x10, 32(x9)
li x10, 0xc6d603463971218
sd x10, 40(x9)
li x10, 0xf8ad6670f3ec956d
sd x10, 48(x9)
li x10, 0x13c6144b1bd4c3b8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919032
flw f18, 8(x12)
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x15, x17, x16
fmadd.d f18, f20, f20, f16, rdn
csrrs x14, fflags, x0
csrrwi x18, fcsr, 24
fmadd.d f15, f13, f17, f20, dyn
csrrs x13, fflags, x0
li x8, 2415919056
lw x14, 3(x8)
or x18, x15, x20
slt x15, x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rmm
csrrs x17, fflags, x0
c.lui x19, 0xffff9
srliw x13, x17, 17
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x16
li x2, 2415919042
c.lwsp x14, 16(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x15, (x12)
mulhsu x17, x19, x14
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919053
c.lwsp x14, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x19, x16
fadd.d f18, f15, f17, dyn
csrrs x17, fflags, x0
fence.i
froundnx.d f13, f15, rup
csrrs x17, fflags, x0
mulw x20, x15, x20
sh2add.uw x18, x15, x19
li x11, 2415919068
amoadd.d x18, x14, (x11)
ori x15, x19, 1747
c.srai x15, 44
fmul.s f18, f13, f13, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x16, x13, 23
ori x15, x18, -797
srliw x14, x17, 15
fmaxm.s f13, f16, f17
csrrs x18, fflags, x0
fli.d f13, 65536.0
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x15, (x9)
li x8, 2415919048
sw x18, 7(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919036
sh x17, 8(x11)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 13(x11)
slli x17, x14, 36
sh3add x13, x20, x19
fcvt.d.wu f20, x16
csrrs x17, fflags, x0
li x8, 2415919059
sb x15, 8(x8)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 3(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
srliw x15, x13, 2
fcvt.s.lu f17, x18, rtz
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 33
fleq.d x18, f16, f20
csrrs x20, fflags, x0
c.li x20, -26
fminm.d f15, f16, f19
csrrs x18, fflags, x0
feq.d x16, f16, f19
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x10)
fcvt.lu.s x16, f20, dyn
csrrs x18, fflags, x0
fround.d f18, f16, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 39
fcvt.lu.s x16, f15, rdn
csrrs x15, fflags, x0
sh3add x14, x19, x16
fmul.s f13, f16, f15, dyn
csrrs x13, fflags, x0
li x11, 2415919057
lwu x17, 16(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, 0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x17, x18
fcvt.s.wu f17, x19, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x16, x17, (x12)
fence.tso
remuw x18, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
min x16, x18, x13
fcvt.lu.s x19, f14, rdn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
binv x17, x13, x18
ctz x15, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x17, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x16, x16
maxu x18, x18, x19
c.subw x15, x14
ori x17, x18, 276
fence.i
divu x19, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 39
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 2(x8)
c.srli x13, 42
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
li x10, 2415919057
amoand.w.aq x14, x16, (x10)
fdiv.d f18, f15, f18, dyn
csrrs x18, fflags, x0
remw x14, x19, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 11(x10)
sraiw x15, x17, 29
fcvt.d.lu f20, x19, rdn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x15, (x12)
addi x15, x17, -1642
sub x13, x13, x14
c.addiw x14, -24
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x13, x13, 14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x20, x15
c.srai x15, 61
li x18, 1 # SDModel boundary_value: integer boundary operand
min x13, x18, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fcvt.wu.s x15, f16, rne
csrrs x15, fflags, x0
sh1add x13, x14, x17
fleq.d x20, f16, f18
csrrs x18, fflags, x0
srlw x19, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3000799953 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f15, f17, dyn
csrrs x18, fflags, x0
fsqrt.s f20, f17, dyn
csrrs x17, fflags, x0
li x16, 1141476628
csrrc x14, dcsr, x16
fcvt.w.s x16, f18, dyn
csrrs x13, fflags, x0
and x18, x20, x17
li x10, 2415919051
lwu x18, 8(x10)
mulhu x13, x17, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x16, fflags, x0
li x9, 2415919059
ld x17, 11(x9)
minu x17, x19, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x20, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 6
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919057
amomax.d.aqrl x15, x17, (x12)
mulh x16, x20, x15
maxu x19, x17, x14
fsub.d f20, f13, f15, rup
csrrs x15, fflags, x0
li x9, 2415919044
c.sw x13, 0(x9)
li x12, 2415919054
c.ld x14, 0(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x16, x19, x17
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x15, 19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x18, x18
rem x18, x17, x16
sext.h x19, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x16, x20, 14
sh2add x13, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
c.addiw x13, -17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7734769075337028456 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f20, f17, f16, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -284452265187047357 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rdn
csrrs x19, fflags, x0
csrrwi x15, fflags, 14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 4(x8)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x19, x18, x15
binvi x18, x17, 24
slli x17, x16, 7
fle.s x13, f19, f15
csrrs x15, fflags, x0
li x10, 2415919044
sd x13, 15(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
fcvt.d.lu f13, x18, dyn
csrrs x14, fflags, x0
fence.i
fle.d x14, f20, f13
csrrs x13, fflags, x0
sh3add x17, x19, x16
fsqrt.s f20, f17, dyn
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f13, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x15, f19, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919049
amomax.d.rl x18, x20, (x11)
sh3add x15, x14, x18
sh1add.uw x16, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f13, f14, f15
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
or x14, x13, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 1(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919069
lbu x20, 11(x9)
sltu x14, x19, x16
fmul.s f18, f19, f19, rdn
csrrs x20, fflags, x0
maxu x15, x14, x19
mulhu x18, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x16, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -940343421211519132 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -8760712405752872288 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x16, f16
csrrs x14, fflags, x0
flt.s x13, f18, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f18, f13, f16, f20, dyn
csrrs x17, fflags, x0
c.ebreak
c.nop
li x11, 2415919064
sw x19, 5(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f15, x13, rne
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x19, fflags, x0
li x11, 2415919039
amominu.w.aq x13, x14, (x11)
fcvt.d.wu f17, x17
csrrs x14, fflags, x0
subw x17, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
sext.b x17, x16
mulh x16, x20, x16
bclri x16, x16, 19
li x11, 2415919047
lwu x15, 10(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 32
clzw x19, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x9)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x18, fflags, x0
fcvt.s.wu f16, x16, dyn
csrrs x13, fflags, x0
fence.i
clzw x13, x20
fnmsub.d f18, f14, f13, f16, rup
csrrs x15, fflags, x0
fminm.s f13, f17, f15
csrrs x14, fflags, x0
zext.h x20, x17
remuw x14, x13, x17
bext x14, x18, x15
fround.d f16, f20, dyn
csrrs x20, fflags, x0
c.srli x13, 35
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x20, x13
fmv.d.x f16, x17
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033
amoor.d.aq x16, x19, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
fli.d f13, 0x1.0p-4
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x17
bclr x14, x16, x19
li x9, 2415919058
amoor.d.aq x15, x17, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x19
srli x13, x20, 12
li x11, 2415919038
flw f19, 7(x11)
csrrs x19, fflags, x0
cpop x14, x20
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x9)
c.lui x13, 0x1a
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x20, x16, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1551639752569231245 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x19, f19, rup
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 14(x12)
add x19, x16, x17
fsub.d f13, f15, f16, rup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -24
add.uw x19, x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsqrt.d f18, f18, dyn
csrrs x19, fflags, x0
fmul.s f17, f19, f14, rne
csrrs x19, fflags, x0
li x11, 2415919066
amominu.w.aqrl x20, x13, (x11)
fence.i
fmaxm.s f16, f14, f17
csrrs x14, fflags, x0
remuw x15, x16, x17
fmul.s f18, f16, f16, dyn
csrrs x20, fflags, x0
rem x17, x13, x20
addi x16, x18, -987
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
fmv.x.d x16, f15
csrrs x14, fflags, x0
addi x19, x15, -296
fmsub.s f13, f20, f13, f15, dyn
csrrs x18, fflags, x0
sext.h x16, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x15, fflags, x0
li x11, 2415919041
c.sd x15, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x16, (x8)
fminm.s f19, f14, f17
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x13, (x8)
fcvt.wu.d x14, f18, rdn
csrrs x15, fflags, x0
c.nop
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x14, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x19, f18, f18
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x16
flt.s x13, f13, f20
csrrs x16, fflags, x0
li x12, 2415919039
c.lw x14, 16(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x20, 595
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919039
fsd f14, 11(x8)
csrrs x18, fflags, x0
fmin.d f17, f16, f19
csrrs x13, fflags, x0
li x2, 2415919066
c.sdsp x13, 8(sp)
slti x13, x15, -1713
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x14, (x12)
fltq.s x20, f14, f19
csrrs x17, fflags, x0
fence.i
c.li x15, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x15
fminm.d f19, f13, f15
csrrs x17, fflags, x0
li x12, 2415919047
amoand.d.aq x17, x20, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x18, fflags, x0
li x19, 3340724314330981363
csrrc x17, mscratch, x19
sraiw x18, x15, 18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x19
fltq.d x13, f19, f15
csrrs x16, fflags, x0
remuw x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x15, 0x7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x13, x18, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x10, 2415919058
lbu x17, 1(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x17, 26
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, dyn
csrrs x13, fflags, x0
clzw x19, x14
rem x13, x14, x14
mulhu x14, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x20, x15, x15
li x9, 2415919041
amoswap.d.rl x14, x20, (x9)
fence r, io
fli.s f13, 8.0
csrrs x16, fflags, x0
fence.i
fli.s f14, 32768.0
csrrs x13, fflags, x0
fmv.d.x f14, x15
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919062
fsw f17, 0(x10)
csrrs x20, fflags, x0
c.addw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x13, fflags, x0
li x11, 2415919054
lw x13, 0(x11)
fclass.d x15, f16
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 25
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 54
fltq.s x14, f18, f20
csrrs x13, fflags, x0
li x10, 2415919061
lb x17, 7(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x13, x19
fclass.s x19, f18
csrrs x18, fflags, x0
bset x20, x16, x17
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 13(x10)
fcvt.l.d x18, f18, rne
csrrs x17, fflags, x0
orc.b x18, x13
fnmadd.d f14, f18, f13, f16, dyn
csrrs x18, fflags, x0
binv x18, x15, x17
bclr x14, x13, x13
cpop x17, x14
fmv.x.d x14, f17
csrrs x17, fflags, x0
srlw x19, x15, x17
and x15, x20, x15
fminm.d f14, f13, f18
csrrs x16, fflags, x0
remw x20, x20, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x14, (x9)
sh1add x18, x15, x16
li x12, 2415919036
amominu.w x20, x20, (x12)
slt x15, x20, x18
fcvt.wu.s x14, f14, rmm
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x17, x20
fsqrt.d f17, f18, dyn
csrrs x14, fflags, x0
csrrsi x18, frm, 18
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 10(x11)
csrrs x16, fflags, x0
orc.b x16, x18
li x2, 2415919058
c.sdsp x14, 8(sp)
li x10, 2415919060
amoswap.d.aq x20, x15, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x14, x18, x16
srliw x13, x19, 26
fcvt.s.l f16, x14, rmm
csrrs x14, fflags, x0
fence.i
feq.d x15, f20, f20
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x19, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 16
fround.d f15, f16, rtz
csrrs x14, fflags, x0
fleq.s x17, f18, f17
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
add.uw x20, x17, x16
binvi x15, x15, 49
fminm.s f13, f14, f15
csrrs x17, fflags, x0
fminm.s f16, f20, f19
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x16
sh2add x15, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919053
ld x13, 1(x12)
li x9, 2415919040
fsd f16, 15(x9)
csrrs x14, fflags, x0
fmul.d f16, f13, f13, rne
csrrs x19, fflags, x0
li x8, 2415919037
amoswap.w.rl x20, x14, (x8)
li x10, 2415919038
c.sd x15, 16(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x17, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
fli.d f17, 0.3125
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x11, 2415919042
amoand.d x17, x16, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -1027
slli x17, x17, 42
fcvt.w.s x19, f13, dyn
csrrs x19, fflags, x0
fmaxm.d f13, f13, f17
csrrs x20, fflags, x0
li x10, 2415919047
amoadd.w.aq x19, x18, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x20, x14, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x2, 2415919064
c.ldsp x16, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2418472101 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2302589682 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x16, f20, f20
csrrs x20, fflags, x0
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x20, x14, x14
fence.i
slli x14, x20, 41
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x20
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x19, x17
fadd.s f20, f14, f17, rtz
csrrs x20, fflags, x0
fmadd.d f16, f19, f15, f17, dyn
csrrs x16, fflags, x0
c.ebreak
fmax.d f20, f14, f14
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
or x13, x20, x13
li x8, 2415919068
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x20, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x15, fflags, x0
li x10, 2415919045
fld f19, 10(x10)
csrrs x13, fflags, x0
fmv.d.x f14, x16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 14(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f16, f15, f15, f16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f20, f16, rup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919041
c.ld x15, 0(x9)
li x12, 2415919067
amoxor.d x13, x14, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x14, x15
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x14
sub x20, x16, x19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x19, (x11)
fnmadd.s f13, f19, f17, f17, dyn
csrrs x13, fflags, x0
srai x16, x14, 28
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 21
fnmsub.s f18, f14, f20, f20, rdn
csrrs x16, fflags, x0
li x9, 2415919067
c.sw x14, 12(x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
slt x16, x16, x20
divw x20, x14, x16
bext x18, x14, x18
cpopw x18, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x14, (x9)
li x8, 2415919069
amoadd.d.aqrl x13, x17, (x8)
c.li x18, -14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 6
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -1251
c.xor x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f16, f20
csrrs x13, fflags, x0
c.srai x13, 35
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x16, 874
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f19, f18, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x19, (x10)
li x10, 2415919041
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f18, f20, f18, f16, rmm
csrrs x14, fflags, x0
fsqrt.d f19, f19, dyn
csrrs x18, fflags, x0
ctzw x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f15, x16
csrrs x18, fflags, x0
mulhu x20, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f13, f17, f13, f17, rdn
csrrs x14, fflags, x0
fle.s x14, f18, f18
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 0
li x9, 2415919043
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x16, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x20
li x10, 2415919035
sw x19, 13(x10)
c.xor x15, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x13, (x10)
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fcvt.l.s x14, f14, dyn
csrrs x17, fflags, x0
add.uw x15, x14, x13
li x14, 4594844063284472807
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
addiw x16, x16, 1401
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x18, (x9)
srl x13, x15, x13
binv x15, x13, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x19, (x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x14, 57
li x11, 2415919048
c.sw x14, 8(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 16
feq.d x14, f19, f19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x19
fence.i
fli.d f15, 0.25
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 17
fsgnjx.s f15, f16, f13
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x8, 2415919038
amomaxu.w.rl x14, x19, (x8)
sh1add.uw x17, x17, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 0(x9)
csrrs x17, fflags, x0
li x8, 2415919046
lw x15, 16(x8)
fcvt.wu.s x20, f14, rdn
csrrs x13, fflags, x0
min x17, x15, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x20
fminm.d f16, f19, f15
csrrs x13, fflags, x0
sllw x13, x16, x14
li x12, 2415919041
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x18, (x12)
bseti x18, x20, 55
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
fround.s f19, f13, rdn
csrrs x16, fflags, x0
fltq.d x16, f16, f19
csrrs x14, fflags, x0
fmax.s f15, f20, f20
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x20, -446
feq.d x20, f19, f19
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x12)
addi x15, x17, -930
c.srli x14, 49
li x11, 2415919049
amoadd.w.aq x20, x13, (x11)
sra x14, x16, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fli.s f20, 8.0
csrrs x20, fflags, x0
fsgnj.d f14, f18, f18
csrrs x20, fflags, x0
fnmsub.s f16, f18, f18, f15, rup
csrrs x19, fflags, x0
c.and x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x18, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x18, (x9)
fcvt.l.s x18, f15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919050
amoxor.w.aq x16, x13, (x10)
li x2, 2415919047
c.ldsp x19, 16(sp)
c.srai x14, 4
fdiv.d f18, f13, f20, rmm
csrrs x15, fflags, x0
clzw x20, x13
rem x18, x18, x13
fmv.x.w x15, f14
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x19, fflags, x0
li x8, 2415919058
amoxor.w x14, x17, (x8)
fence.tso
mul x14, x13, x17
li x2, 2415919058
c.ldsp x13, 0(sp)
fdiv.s f15, f13, f17, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 4
remuw x14, x14, x14
fmax.d f15, f17, f13
csrrs x20, fflags, x0
fsgnj.s f13, f17, f16
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x14, (x8)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 7(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1684
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraw x15, x17, x13
fence.i
fround.s f17, f13, rmm
csrrs x16, fflags, x0
li x12, 2415919052
amomaxu.d.rl x15, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3130947663027038689 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5766437081478272472 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
fleq.d x20, f15, f17
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f20, f14, f14, rtz
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x12, 2415919071
li x13, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x14, (x12)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x13
fminm.s f13, f19, f17
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
c.li x18, -23
li x10, 2415919035
c.ld x15, 0(x10)
sh2add.uw x18, x17, x14
mulhu x17, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
xor x17, x14, x13
sltu x18, x16, x14
sext.b x19, x17
fmin.s f18, f15, f15
csrrs x16, fflags, x0
fminm.d f17, f20, f18
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x18, -1508
li x8, 2415919055
amominu.w.aq x14, x15, (x8)
fsgnjx.d f14, f15, f17
csrrs x13, fflags, x0
fsqrt.s f17, f20, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x19, x19, x20
csrrci x20, mscratch, 16
li x9, 2415919055
amominu.d.rl x16, x14, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 20
fminm.d f14, f17, f18
csrrs x14, fflags, x0
li x2, 2415919035
c.ldsp x14, 8(sp)
flt.d x19, f17, f16
csrrs x14, fflags, x0
c.xor x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x20, x20
li x11, 2415919070
fsd f15, 3(x11)
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x13, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x13, f17, f15
csrrs x15, fflags, x0
fcvt.s.l f20, x16, dyn
csrrs x19, fflags, x0
add x14, x16, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rdn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x20
fnmadd.d f13, f17, f13, f18, rmm
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
fnmadd.s f16, f16, f15, f16, dyn
csrrs x17, fflags, x0
fcvt.lu.s x14, f20, dyn
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x2, 2415919053
c.swsp x13, 4(sp)
c.lui x14, 0x6
li x11, 2415919055
li x20, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x16, (x11)
li x9, 2415919069
amoor.d.aqrl x13, x15, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x13, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x10, 2415919052
amomaxu.w x16, x15, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x18, 33
li x12, 2415919063
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f14, f15, f20
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x20
add x19, x13, x16
c.subw x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x10, 2415919068
lw x14, 7(x10)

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