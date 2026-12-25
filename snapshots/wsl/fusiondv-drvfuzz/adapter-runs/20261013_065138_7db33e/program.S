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
li x13, 0xcfac34cd3dcbcc2a
li x14, 0x9a26c7690a71369f
li x15, 0x20a89f2085ded8dc
li x16, 0xc5e1fd0a51be7429
li x17, 0x97d7baedc6dd23af
li x18, 0x8941b9b9c14f7505
li x19, 0x918255ae8e5bb58c
li x20, 0xf4c38e3a783e9177
li x8, 0x7bbf96cc0b30943c
fmv.d.x f13, x8
li x8, 0xacf58c65093ac4aa
fmv.d.x f14, x8
li x8, 0x833a24a179065c81
fmv.d.x f15, x8
li x8, 0xed9ef565d7b60837
fmv.d.x f16, x8
li x8, 0x154ca5ffb5b93caa
fmv.d.x f17, x8
li x8, 0x55b4bbcb95c7815
fmv.d.x f18, x8
li x8, 0xa3dc3e62a14b7507
fmv.d.x f19, x8
li x8, 0x8af806031b3d8eeb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2855d02c11bf0a3e
sd x10, 0(x9)
li x10, 0xc8c07c0a8dff3a6b
sd x10, 8(x9)
li x10, 0xba2ba0fa55bf5e3c
sd x10, 16(x9)
li x10, 0x7c6eae6a185fb1b1
sd x10, 24(x9)
li x10, 0x54d593b575c58565
sd x10, 32(x9)
li x10, 0x886f3ec5040c63f2
sd x10, 40(x9)
li x10, 0x11b8eb4b34d38de3
sd x10, 48(x9)
li x10, 0xa0069fd0e2126cbd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x19
fence.i
slt x16, x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fsgnjx.s f19, f18, f19
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 13(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x16, -1544
sraiw x16, x17, 10
c.mv x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x19
fence.i
or x13, x17, x13
sext.h x15, x18
binv x15, x15, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 56
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.s f13, f15, rmm
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x17, x19, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 15(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x19
fminm.d f19, f16, f17
csrrs x18, fflags, x0
c.slli x19, 63
fence.tso
fcvt.s.d f15, f18, rne
csrrs x19, fflags, x0
fmaxm.s f20, f16, f17
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 1(x8)
fcvt.d.wu f19, x18
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x20, x14
bexti x15, x18, 19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, 666
li x11, 2415919040
lh x14, 1(x11)
li x12, 2415919041
lbu x16, 0(x12)
divw x19, x14, x20
sh1add x13, x17, x19
and x19, x15, x13
li x11, 2415919056
lwu x20, 11(x11)
sra x18, x18, x17
fence.i
slliw x17, x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919062
amoswap.w.rl x15, x13, (x9)
slli.uw x13, x15, 34
c.lui x14, 0xffffb
fmv.x.d x19, f16
csrrs x19, fflags, x0
fmaxm.s f17, f15, f13
csrrs x20, fflags, x0
cpop x18, x19
csrrsi x15, mcause, 18
fcvt.d.lu f17, x16, rne
csrrs x16, fflags, x0
c.addw x14, x13
li x9, 2415919035
lwu x15, 12(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f14, 32768.0
csrrs x19, fflags, x0
li x9, 2415919052
lh x20, 9(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x13
sltiu x20, x18, -1933
li x9, 2415919065
amomaxu.w.aq x17, x14, (x9)
li x2, 2415919046
c.ldsp x20, 8(sp)
li x11, 2415919058
amoand.w.aq x19, x15, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x16, x13, -1192
sraw x15, x17, x15
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x17
fmadd.d f20, f15, f15, f19, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x12, 2415919033
lhu x19, 12(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x20, (x12)
xor x16, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919037
lb x19, 7(x9)
fcvt.lu.d x20, f13, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x16, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
maxu x20, x17, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x17, x18
c.slli x20, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919053
c.sd x13, 0(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x17
fsgnjx.d f18, f16, f14
csrrs x17, fflags, x0
li x9, 2415919058
amoadd.w.aqrl x14, x19, (x9)
minu x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
cpop x16, x20
fltq.s x16, f20, f20
csrrs x17, fflags, x0
andi x19, x16, 722
fsgnjx.d f20, f19, f20
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rup
csrrs x13, fflags, x0
fcvt.lu.d x17, f14, rne
csrrs x13, fflags, x0
c.srli x15, 50
fcvt.lu.s x13, f18, rup
csrrs x16, fflags, x0
li x10, 2415919062
c.sw x14, 0(x10)
fmax.s f14, f15, f19
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x15, x20, 40
bclr x16, x15, x19
li x9, 2415919059
amoadd.d.aqrl x17, x17, (x9)
fmul.s f17, f20, f13, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fmaxm.d f19, f20, f17
csrrs x17, fflags, x0
fence.i
divu x15, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x13
fence irw, irw
sllw x19, x15, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x14, 61
mulhu x19, x18, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x13, (x9)
mulhsu x15, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x14, 1393
ctzw x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x18, x16, x20
fsgnjn.d f13, f19, f18
csrrs x15, fflags, x0
fsub.d f20, f15, f15, dyn
csrrs x20, fflags, x0
sraiw x17, x18, 8
li x10, 2415919048
lb x13, 14(x10)
clzw x19, x18
li x8, 2415919068
amomin.w.aq x19, x14, (x8)
add.uw x20, x15, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x17
fcvt.lu.d x19, f14, dyn
csrrs x16, fflags, x0
fdiv.d f16, f16, f14, rtz
csrrs x14, fflags, x0
fdiv.s f16, f16, f19, dyn
csrrs x13, fflags, x0
fadd.s f18, f17, f18, rup
csrrs x20, fflags, x0
fnmsub.d f19, f20, f14, f19, dyn
csrrs x19, fflags, x0
srlw x16, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x20, x20, x17
c.subw x14, x15
fcvtmod.w.d x20, f15, rtz
csrrs x18, fflags, x0
fence.i
rem x13, x13, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x20
add.uw x15, x17, x19
addiw x17, x17, 1505
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x15, (x9)
li x11, 2415919061
fsw f13, 5(x11)
csrrs x15, fflags, x0
fleq.s x18, f17, f19
csrrs x20, fflags, x0
li x11, 2415919040
sh x17, 12(x11)
c.lui x19, 0x1
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x14, x15
c.li x14, -4
li x11, 2415919063
lh x19, 10(x11)
sllw x16, x16, x13
li x10, 2415919057
amoswap.w.rl x17, x15, (x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x16
fsgnjx.d f19, f15, f17
csrrs x14, fflags, x0
sh3add.uw x15, x13, x13
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 56
lui x17, 651264
divu x19, x14, x19
li x10, 2415919048
amoxor.d.aq x18, x13, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
c.and x13, x13
fmaxm.d f19, f20, f16
csrrs x15, fflags, x0
sh3add.uw x15, x13, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x18, x15
fence.i
li x8, 2415919050
lbu x15, 11(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x20, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x13, 53
fminm.s f20, f17, f14
csrrs x17, fflags, x0
li x2, 2415919041
c.sdsp x18, 8(sp)
mulh x16, x17, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x16, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x18, x16
fcvtmod.w.d x18, f17, rtz
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x18, fflags, x0
binv x20, x17, x19
csrrci x16, frm, 13
fence.i
bseti x15, x19, 40
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rup
csrrs x20, fflags, x0
fmul.d f19, f17, f14, rup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x17, x17
fcvtmod.w.d x19, f20, rtz
csrrs x17, fflags, x0
fminm.s f20, f19, f20
csrrs x16, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x19, fflags, x0
srlw x13, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 248370603 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4102230263 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f16, f18, f14
csrrs x19, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x18, (x10)
fli.d f17, 0x1.0p-4
csrrs x19, fflags, x0
fmsub.s f15, f18, f20, f19, rne
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x18, (x12)
cpopw x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
c.nop
flt.d x14, f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f14, f16, f16, f16, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x16, x16
cpop x13, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, dyn
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
slt x14, x20, x17
fround.s f17, f17, rdn
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x20, fflags, x0
fmsub.d f13, f14, f14, f15, rdn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x19, (x11)
li x13, -2640733535797150567
csrrw x20, instret, x13
li x11, 2415919053
c.ld x15, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919068
c.sd x15, 8(x12)
li x10, 2415919045
amoor.d.aqrl x17, x16, (x10)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x13
li x10, 2415919049
flw f13, 14(x10)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 27
li x12, 2415919060
amoadd.d.aqrl x19, x13, (x12)
c.slli x17, 43
c.addi x20, -22
c.srai x13, 5
fleq.d x15, f17, f17
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
c.srli x14, 15
c.subw x14, x13
ctzw x17, x19
fnmsub.d f19, f15, f13, f16, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x15, x19, 26
froundnx.d f17, f15, rne
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x16, x14
add x15, x14, x13
sltu x13, x13, x17
fle.d x18, f20, f19
csrrs x16, fflags, x0
sll x14, x17, x15
fmin.s f19, f15, f14
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x19, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x13
li x10, 2415919056
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x14, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
csrrwi x17, dscratch1, 3
fmaxm.s f15, f20, f18
csrrs x15, fflags, x0
fcvtmod.w.d x14, f17, rtz
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x14
li x12, 2415919035
amoor.d.aq x15, x14, (x12)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x12)
ori x16, x18, 317
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.d x19, f20, rdn
csrrs x19, fflags, x0
fmax.s f20, f17, f20
csrrs x15, fflags, x0
li x10, 2415919070
amoswap.d.aqrl x14, x14, (x10)
sub x20, x13, x18
fdiv.d f15, f18, f20, rne
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x17, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x20, (x12)
fmaxm.d f20, f16, f13
csrrs x19, fflags, x0
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x17, x13
li x2, 2415919051
c.lwsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 5(x12)
c.xor x14, x14
li x9, 2415919042
c.lw x13, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f15, f19, f16, f16, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, dyn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x19
sh3add x13, x15, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x17, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x19, f17, f14
csrrs x15, fflags, x0
flt.s x18, f14, f14
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x15, x15
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 13(x8)
fli.s f16, 0.75
csrrs x17, fflags, x0
fence orw, irw
c.andi x14, 24
fsgnjn.s f15, f15, f15
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x16, x19
xori x20, x18, -1610
mul x18, x16, x20
fcvt.d.wu f19, x14
csrrs x15, fflags, x0
c.srai x14, 27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sraw x13, x20, x15
fsgnjn.d f18, f18, f16
csrrs x18, fflags, x0
fmul.s f19, f13, f17, rmm
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
c.subw x13, x15
c.xor x15, x13
fltq.s x16, f13, f13
csrrs x19, fflags, x0
fadd.d f17, f19, f19, dyn
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x13, fflags, x0
fsgnj.d f17, f16, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x13, f15, f16
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1524
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x16, x19
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 2(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919061
amomaxu.w.aq x20, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f19, f13, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x16, x15, x17
fmv.x.w x18, f16
csrrs x20, fflags, x0
fcvt.d.wu f17, x17
csrrs x19, fflags, x0
fmadd.s f20, f16, f16, f14, rup
csrrs x13, fflags, x0
c.mv x17, x17
froundnx.s f15, f14, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x20
li x8, 2415919056
c.lw x14, 12(x8)
li x12, 2415919054
sw x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919047
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x20, (x12)
c.add x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, dyn
csrrs x16, fflags, x0
c.mv x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
max x17, x17, x19
srliw x16, x14, 7
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6599525050887368364 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
feq.d x14, f18, f18
csrrs x14, fflags, x0
sh2add x16, x20, x20
li x8, 2415919061
fld f14, 9(x8)
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rne
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
froundnx.s f14, f20, rtz
csrrs x17, fflags, x0
li x16, -8846963792430600439
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, time, x16
froundnx.s f20, f13, dyn
csrrs x14, fflags, x0
c.mv x16, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0xffff9
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 61
sext.b x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x17, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x19
fnmadd.s f17, f19, f17, f13, rdn
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x20, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x19
fmin.s f17, f14, f18
csrrs x19, fflags, x0
li x8, 2415919039
c.sd x14, 16(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x16, -133
sltiu x17, x14, -504
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x20
fence.i
fcvt.l.d x20, f20, dyn
csrrs x14, fflags, x0
fcvt.lu.d x17, f17, dyn
csrrs x13, fflags, x0
c.li x16, 26
minu x20, x16, x18
fmin.d f13, f19, f18
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 16(x8)
c.andi x13, -26
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 30
fmax.d f20, f13, f15
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 37
li x12, 2415919039
amoor.d.aq x18, x13, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x15, x16
fleq.s x18, f13, f17
csrrs x13, fflags, x0
cpop x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 26
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x15
fsgnjn.s f20, f17, f18
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x19, 3
csrrc x14, frm, x19
mulhsu x13, x19, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x18, -901
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x20, (x9)
addw x18, x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x13, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x16, fflags, x0
fsgnj.d f19, f19, f14
csrrs x18, fflags, x0
li x10, 2415919043
flw f15, 4(x10)
csrrs x16, fflags, x0
fmin.d f19, f13, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f14, f15, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x18, x15
mulh x19, x20, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x13, x20, x14
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x12)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f13, f14, f18, dyn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
addiw x15, x19, 452
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addiw x19, x13, -1843
fadd.s f20, f19, f15, rup
csrrs x20, fflags, x0
li x9, 2415919061
amoswap.w.rl x19, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919065
sb x16, 12(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x18
li x10, 2415919066
amomin.w.aq x13, x18, (x10)
li x11, 2415919033
c.ld x15, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3681481266617737751 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3659917149253505182 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x14
srliw x15, x16, 21
sll x17, x19, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x17, x13, x14
c.lui x16, 0xfffed
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rne
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x16, fflags, x0
slliw x18, x17, 12
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x13
sh2add x17, x16, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x18
or x18, x15, x18
sext.b x20, x18
li x14, 10
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x14
li x12, 2415919066
amoand.w x20, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x10, 2415919065
amomaxu.d.rl x15, x20, (x10)
fcvt.s.w f15, x15, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fleq.s x16, f16, f15
csrrs x16, fflags, x0
fmul.d f20, f20, f13, dyn
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x19, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x14, x19
fcvt.l.d x16, f18, dyn
csrrs x20, fflags, x0
csrrsi x16, time, 8
li x10, 2415919033
fsd f20, 14(x10)
csrrs x13, fflags, x0
li x9, 2415919046
c.lw x14, 0(x9)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x12)
csrrs x13, fflags, x0
c.srai x14, 8
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
fsub.d f18, f17, f17, rmm
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x15, -1109
fleq.d x17, f18, f20
csrrs x17, fflags, x0
li x10, 2415919042
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x13, (x10)
c.li x18, 7
li x12, 2415919049
amoadd.w x13, x20, (x12)
fsgnjx.s f14, f19, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032
lw x18, 7(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 8
fleq.s x20, f13, f14
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x15
c.addi x15, -31
rem x18, x13, x19
fsub.d f15, f15, f16, dyn
csrrs x13, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 369
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x19, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x16, x17
c.addiw x17, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 1
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f18, f20, f20, rdn
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 1
fli.d f19, 8.0
csrrs x20, fflags, x0
slli.uw x18, x18, 54
li x10, 2415919046
flw f14, 14(x10)
csrrs x14, fflags, x0
fmv.x.d x13, f16
csrrs x14, fflags, x0
fmax.s f13, f19, f14
csrrs x18, fflags, x0
li x2, 2415919071
c.lwsp x15, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x17, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f16, f14, f17, f19, dyn
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x10)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 3(x12)
fsqrt.d f16, f18, rne
csrrs x20, fflags, x0
li x11, 2415919053
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x17, x20, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 22
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 2(x12)
csrrs x17, fflags, x0
sh3add x16, x16, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x15, -734
li x11, 2415919071
amoadd.w.rl x16, x17, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
fleq.s x16, f19, f20
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rne
csrrs x15, fflags, x0
fadd.s f17, f16, f15, rdn
csrrs x17, fflags, x0
fmaxm.d f13, f14, f19
csrrs x14, fflags, x0
sra x17, x16, x19
maxu x18, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
min x17, x17, x18
li x8, 2415919038
amomax.w x13, x14, (x8)
slli.uw x16, x20, 57
fsub.d f20, f16, f16, rne
csrrs x13, fflags, x0
li x11, 2415919052
amominu.w.aqrl x14, x20, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x15, (x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x12, 2415919041
amominu.w x14, x20, (x12)
addiw x15, x18, 792
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 6(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x13, fflags, x0
li x12, 2415919033
amoxor.w.aq x14, x14, (x12)
fli.s f13, 1.5
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6540612731264768389 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x14, f14, f17
csrrs x14, fflags, x0
li x9, 2415919046
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x15, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
fsgnjn.d f20, f13, f13
csrrs x20, fflags, x0
li x10, 2415919055
amoand.w x13, x15, (x10)
froundnx.s f20, f14, rmm
csrrs x19, fflags, x0
li x11, 2415919035
lw x18, 16(x11)
fdiv.d f15, f19, f20, rmm
csrrs x18, fflags, x0
fcvt.d.w f14, x17
csrrs x14, fflags, x0
remu x16, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x17, fflags, x0
mulh x20, x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 50
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x13
c.lui x20, 0x1c
fround.s f18, f18, rdn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x20, (x11)
c.slli x15, 8
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 15(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x19, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 61
fcvt.l.s x20, f14, rmm
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 44
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x18
fcvt.l.s x16, f15, dyn
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f16, 0x1.0p-4
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3086924334 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rmm
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x13, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x13, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x16, x14, x19
fmax.d f20, f13, f14
csrrs x15, fflags, x0
andi x15, x13, -553
fmv.x.w x19, f16
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x19
fsgnjn.d f18, f19, f17
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x17, 3
csrrsi x13, mtval2, 19
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rtz
csrrs x17, fflags, x0
li x11, 2415919071
ld x15, 14(x11)
remu x15, x19, x18
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 3(x11)
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 1(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x15
fence.tso
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x14, 39
fcvt.d.l f20, x20, rup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x16, (x9)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x20
ctzw x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 2
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x17, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x16
fsgnjn.d f20, f20, f15
csrrs x17, fflags, x0
fcvt.s.wu f16, x20, rmm
csrrs x17, fflags, x0
li x8, 2415919060
amomin.w x13, x18, (x8)
csrrsi x14, fflags, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
fclass.s x19, f18
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add x14, x20, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x11, 2415919068
amominu.d.aq x18, x19, (x11)
slt x16, x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x14, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 37
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 18
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x19
fence.i
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 14(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 48
li x12, 2415919051
amoswap.d.aqrl x16, x15, (x12)
c.and x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x20, 0x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x17, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 0(x9)
csrrs x20, fflags, x0
li x14, 1090533592
csrrw x14, dcsr, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 700
fround.d f20, f13, dyn
csrrs x14, fflags, x0
c.ebreak
sraw x18, x16, x14
feq.d x20, f16, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x19, x15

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