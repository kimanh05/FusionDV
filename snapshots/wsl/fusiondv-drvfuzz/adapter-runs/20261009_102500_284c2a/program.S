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
li x13, 0x6739d7038d8996e5
li x14, 0x42c7bee231fdc9fe
li x15, 0x7668da65977deb1d
li x16, 0x53eecbb0daf286c9
li x17, 0x5f61224563ff48c5
li x18, 0xbba593456c4191e9
li x19, 0x21a08d74bba18583
li x20, 0x325a0dde456b49ac
li x8, 0xb22ef891bc15659f
fmv.d.x f13, x8
li x8, 0x66a5dacf469cb4f
fmv.d.x f14, x8
li x8, 0xea31e99e07171b46
fmv.d.x f15, x8
li x8, 0x8a442f5f6d1e14a6
fmv.d.x f16, x8
li x8, 0x232d9249abdbffda
fmv.d.x f17, x8
li x8, 0x95b27225c4977d91
fmv.d.x f18, x8
li x8, 0x1066c5a416129c81
fmv.d.x f19, x8
li x8, 0x4ab2abe9398f9c4f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d9e5eabb0c7a0a4
sd x10, 0(x9)
li x10, 0xb6f014998d1b85d3
sd x10, 8(x9)
li x10, 0xeba1ad8c8d671f3
sd x10, 16(x9)
li x10, 0xbb9c777a38867444
sd x10, 24(x9)
li x10, 0x8515d1d278ed5fdb
sd x10, 32(x9)
li x10, 0xe1361e1caf93f261
sd x10, 40(x9)
li x10, 0xde49fec3f5d9cf8b
sd x10, 48(x9)
li x10, 0xe7382f32812f1130
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x16, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x19, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 4(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x13, -987
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x14, x13
li x9, 2415919072
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x13, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7149861775220942121 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 389924952168975876 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x16, (x8)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 5(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2708992501 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 16(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x19, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x16, -1239
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x14
fmaxm.d f16, f13, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 9(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x20, (x10)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3555754356066897870 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8038684653182113558 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f13, f15, f18
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x17, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 9(x11)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x18, x20, 1199
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 1679
fli.s f16, 0.5
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bset x18, x15, x16
fminm.d f13, f17, f16
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x8, 2415919058
li x20, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x8)
c.nop
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 14
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x12)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 11(x12)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x18, 0 # SDModel boundary_value: integer boundary operand
add x16, x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 14(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x14, x16, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x20, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, -28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rtz
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x19, 25
fence.i
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 10(x9)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x15
c.li x17, -16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 13(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
min x18, x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1484809958 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 11(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x17, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 21
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rdn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x13, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 16
feq.d x13, f15, f15
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x13, x19, x19
fltq.d x20, f13, f20
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x15, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x16, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x17, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3453420962 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4022960492 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x11)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
fltq.d x13, f18, f15
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x12, 2415919066
li x18, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x20, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x17, x17, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x17
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
csrrci x19, dcsr, 19
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
fmaxm.s f14, f13, f14
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 15(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1474348771 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3352431426 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x14
fsgnjn.d f19, f17, f17
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 56
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x14, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x13, x19, -1858
fmaxm.d f15, f16, f19
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x18, f13, f18
csrrs x13, fflags, x0
li x10, 2415919033
li x20, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x18, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x17, x14
fli.d f17, 0x1.0p-7
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x20, (x11)
c.nop
fmaxm.d f14, f16, f16
csrrs x18, fflags, x0
fltq.s x15, f18, f13
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x18, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x18, x14, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 1345
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x16, x16
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x15, (x11)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 8(x12)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 14(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x17
fminm.s f16, f18, f20
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x14, (x12)
fleq.s x19, f18, f13
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x16
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 14(x10)
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x13, (x9)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x11)
fltq.d x19, f17, f15
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x20, (x8)
fli.s f15, 8.0
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x16, x13
fence r, r
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x9)
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x19, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x14
csrrci x13, mtval, 30
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x20, x20, x14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x15, x19
fmsub.s f17, f15, f15, f18, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x13
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x13, (x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x19, fflags, x0
li x17, -7409281409546489503
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x17, (x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 9(x10)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, dyn
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x19, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fli.s f15, nan
csrrs x20, fflags, x0
fmaxm.d f16, f19, f15
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x10)
fence orw, rw
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x15, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x16, x15, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x18, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x15, (x11)
fli.s f20, 0.4375
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x17, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x15
fence.i
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x20, x15
lui x20, 679936
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 54
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rtz
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x17, (x9)
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x17
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f15, f18, f18, f18, rtz
csrrs x16, fflags, x0
fleq.d x16, f19, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 6(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x18, x15
li x10, 2415919037
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x17, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x19, x14
fence r, w
li x12, 2415919066
li x17, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x13, (x12)
c.nop
fence.tso
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rmm
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f13, f17
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 45
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919071
li x16, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x14, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x16, x16
fmaxm.d f16, f15, f13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 16(x12)
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x19, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 1
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x17, x17, 12
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 14(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x13, (x9)
fmaxm.s f16, f20, f17
csrrs x20, fflags, x0
li x18, 5876091256216111565
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, cycle, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x17, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 245760
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x16, 535
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 11(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 1256
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fmaxm.s f19, f18, f19
csrrs x20, fflags, x0
c.ebreak
c.lui x19, 0x3
li x20, 1141018176
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x20
li x10, 2415919056
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x14, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x14, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 30
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x14, x18, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x16, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x13
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 19
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 1(x11)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 13(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x20
fence w, iow
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x16, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f16, f14, f14, f19, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1740
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x20, 5
fmax.s f14, f15, f15
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 42
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x17, x16, 20
c.nop
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x20, x20, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x13, x19, 1632
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
max x18, x14, x15
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x15
fmul.d f18, f20, f20, dyn
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x16, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x15, 15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x16, 1338
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x19, (x10)
fltq.d x13, f20, f19
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x20, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 0(x9)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x16
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x16, x14, (x9)
li x10, 2415919035
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x19, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -1841
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x14, x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -620
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x13, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x18, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 59
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x17
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x16, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x13, x17
fence.tso
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x13, 34
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x13, 356
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x17, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x19, -73
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 15
fminm.d f17, f20, f18
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x15, x17
fsgnjn.s f14, f20, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x14, x14
fleq.d x17, f16, f14
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f16, f15, f15, f19, dyn
csrrs x18, fflags, x0
fli.s f14, 0.75
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1541
fmaxm.d f13, f14, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x14, dscratch0, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x13, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x20, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 16(x10)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x14, x15, x13
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f18, f15, f15, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x19, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 2
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x16, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x17, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x13, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 11(x12)
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x19, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x15, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 15(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x17, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x20, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x20, 223
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 62
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.li x16, -15
fnmadd.s f15, f18, f18, f20, rdn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, -20
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f14, 0.25
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 9(x12)
csrrs x17, fflags, x0
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x14, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 5
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x14, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x19, x20, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919059
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x13, (x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
fminm.d f19, f20, f13
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrsi x19, mcause, 25
fli.d f18, 2.0
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
fleq.s x16, f19, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x19, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x15, x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f14, f16
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
fmax.d f14, f13, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1288283946 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x15, x20, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x14, x16
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x17
li x20, 1074435164
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x20
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x18
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f15, f14, f14
csrrs x15, fflags, x0
fli.d f18, 8.0
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 60
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x17, x19
fence orw, ior
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x14, x16
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 1(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 12
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 11(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x15, (x9)
feq.s x16, f14, f14
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
c.ebreak
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 5
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0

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