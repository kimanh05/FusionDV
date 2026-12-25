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
li x13, 0xcfe71f94e8373d2
li x14, 0xcf853c4c33fd762
li x15, 0xd162c3d7d9bfee56
li x16, 0xbcaf76909de00cf5
li x17, 0x3f5fa7d9a977a7fc
li x18, 0x3869e4590c5db03c
li x19, 0x560756b9d5ef29e9
li x20, 0x242cf79a93fe7756
li x8, 0x66b28c98db93aebe
fmv.d.x f13, x8
li x8, 0xd348bb63d2ccaf7e
fmv.d.x f14, x8
li x8, 0x101babc53b4fc675
fmv.d.x f15, x8
li x8, 0xa811648e3bb24930
fmv.d.x f16, x8
li x8, 0xe48039001b49be04
fmv.d.x f17, x8
li x8, 0x5521a493e784998f
fmv.d.x f18, x8
li x8, 0x14d8685a08d2a8c0
fmv.d.x f19, x8
li x8, 0xc6b9d987eb97fbb3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1cf9c40cd13d0d6f
sd x10, 0(x9)
li x10, 0x6772830c03573482
sd x10, 8(x9)
li x10, 0xb06db9856f73a457
sd x10, 16(x9)
li x10, 0x2e1cf2e24f663c21
sd x10, 24(x9)
li x10, 0xb1d29e6f9e729b8d
sd x10, 32(x9)
li x10, 0x359fd55ebf0b1099
sd x10, 40(x9)
li x10, 0x20bca8be91ee215b
sd x10, 48(x9)
li x10, 0x67f38feb5d269693
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x16, 62
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x15, x13, 856
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 57
li x16, 1 # SDModel boundary_value: integer boundary operand
or x15, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -1632
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 7(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x15, fflags, x0
fltq.d x13, f19, f13
csrrs x20, fflags, x0
fli.d f15, 0.75
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x17, fflags, x0
fmaxm.d f18, f15, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x20, x14, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x14, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 1125
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x17, x16, x18
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 52
li x19, -103734256315534050
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x19
li x10, 2415919034
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x15, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x17, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x10)
csrrs x19, fflags, x0
li x12, 2415919038
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 10(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 7(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x14, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x18, -102
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 13(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x18, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x14, x13
fsub.s f14, f20, f20, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919050
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 10(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
fence i, r
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x19, x18
fminm.d f14, f17, f18
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x17, 23
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x14, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919063
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x20, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f15, 0.75
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 8(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fltq.d x19, f15, f19
csrrs x18, fflags, x0
fle.d x17, f16, f16
csrrs x15, fflags, x0
fmaxm.s f20, f16, f20
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 5(x8)
fli.d f16, 0.4375
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f20, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f17, f20, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rtz
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 59
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x19
li x8, 2415919064
li x19, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x19, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 5
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x13, (x10)
c.lui x15, 0xffffb
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x13, x16
csrrwi x15, instret, 0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x15, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 54
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x20, 1218
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f19, f18
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fleq.d x16, f18, f15
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f13, f15
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x13, x14, 10
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 4(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x17, x14, x20
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
li x9, 2415919069
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x15, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x13, 659
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x19, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x15, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x20, x20, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 4
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 7(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x19, 1697
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 16(x8)
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f18, f16, f14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x17, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x16
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x8)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x13, 1480
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x20, (x11)
li x11, 2415919035
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x20, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x14, x19, (x9)
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x14, x20, (x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x15, x13, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x13, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -28
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 0(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x15, x16
fsgnjn.d f15, f13, f13
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x20, (x9)
fli.s f13, 0x1.0p-7
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x19, x19, x15
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x13
lui x20, 802816
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x18, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rmm
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 2(x11)
csrrs x15, fflags, x0
fltq.s x13, f20, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x19, (x11)
fmul.s f18, f13, f13, rdn
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x13
fence.tso
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x8)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 21
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x17, x20, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x20, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x19, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x14, x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rup
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 10(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 23
fli.s f14, 0x1.0p-3
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x15, x19
fle.d x20, f14, f14
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 10(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x13, x14, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x14, (x10)
fence.i
fmaxm.s f17, f19, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x15, x18, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1176235572 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1766143793 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1986731605343477476 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 452259696121705890 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x16, 1381
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x16, fflags, x0
fence.i
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x20, -254
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 1
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, -15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f13, f18, f17
csrrs x15, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 5(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x20, x15, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x13
fminm.s f15, f16, f13
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x14, x16
fadd.d f14, f18, f18, rtz
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
or x14, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x18
fdiv.s f19, f18, f18, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x14, x13, (x9)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 53
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x13, f18, f14
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x17
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x18, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x14, x15
c.lui x17, 0xffff1
fleq.d x18, f18, f14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 7
fmaxm.d f16, f16, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2925456855 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f14, f19, f13, f13, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919072
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x15, (x9)
li x10, 2415919054
li x18, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x16, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 49
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x15, (x10)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 10(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 9(x10)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x16, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x17, x14, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 25
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x20, x15, 1267
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 5(x11)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 11(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x19, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x18
li x16, -9223372036854775778
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 15(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rup
csrrs x19, fflags, x0
fminm.d f14, f13, f20
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x15, x19, -508
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x15, f14, f16
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x17, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x19
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x20
csrrwi x19, cycle, 10
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rmm
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 16(x11)
csrrs x14, fflags, x0
li x16, 3660961801886920184
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 1(x8)
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x20, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 11(x8)
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x20, x14
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 15(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x15, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 1.75
csrrs x15, fflags, x0
lui x18, 536576
fmsub.s f20, f13, f13, f13, rtz
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 11
fmaxm.d f13, f19, f19
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x17, fflags, x0
li x19, 131
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x16, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 31
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x14, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x17, 0x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x19, x16, x16
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 1(x12)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 1051
fleq.d x13, f17, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 8(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x14, 40
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x19, x14, 731
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 4
fmaxm.s f18, f18, f16
csrrs x16, fflags, x0
fminm.s f13, f14, f13
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x17, x15, x14
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 10(x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x17, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 2
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x14, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x17, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x17, (x12)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rne
csrrs x20, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 16(x12)
fleq.d x17, f15, f16
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x20, x18, x18
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 35
fleq.s x16, f15, f20
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x13, 1955
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 1(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x19, x17, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
add x13, x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x14
fence w, irw
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
fltq.d x16, f16, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x19, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 41
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x14, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 7
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x18, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -28
fleq.s x20, f16, f15
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x17, x17, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x15
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x17
fminm.s f15, f16, f16
csrrs x15, fflags, x0
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919050
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x16, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x15, x18, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x17, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x14, x15, -889
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x13, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x19
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 1
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x15, (x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x16, 21
fnmsub.s f18, f20, f18, f18, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 38
csrrci x19, dcsr, 28
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x17, 2012
fsub.d f19, f19, f19, dyn
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x16, 346
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x13
li x10, 2415919059
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x13, (x10)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 6(x9)
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x13, x18
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x13
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 14(x10)
fadd.d f13, f14, f14, rtz
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 5(x11)
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x20, x16, 38
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x15, 7
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1210472636456382395 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5096710618179971845 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f19, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x19, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 57
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x16, (x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x15, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x14, x14
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 1(x9)
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x18
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 60
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x17, x13
fleq.s x19, f13, f14
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rmm
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 26
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3389701035 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3816596177 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f20, f15, f15
csrrs x15, fflags, x0
fnmadd.s f18, f19, f19, f16, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x14, 2
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x16, (x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x8)
csrrsi x17, cycle, 11
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x16, (x11)
c.ebreak
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 18
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 52
fltq.s x17, f18, f14
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x13, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x20
fminm.s f17, f17, f15
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x17, (x10)
fnmsub.d f13, f13, f18, f18, dyn
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x15
fminm.d f14, f18, f16
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x19, 1370
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 50
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x9)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 1(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x17, x17, x17
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 6(x11)
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x15, (x10)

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