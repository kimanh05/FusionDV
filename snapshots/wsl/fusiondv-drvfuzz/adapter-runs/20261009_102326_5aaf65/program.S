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
li x13, 0xc9c76aa9c10e0b49
li x14, 0xc0d8b82aef3e45da
li x15, 0xb10e2fd076d9aaec
li x16, 0x606329add194b1b0
li x17, 0x93a4b4edb810d30e
li x18, 0x517b6c195f2e9fa7
li x19, 0x8bb2f6a55527ef39
li x20, 0xdac91b4b614921cf
li x8, 0x86c2eb6bfc48247c
fmv.d.x f13, x8
li x8, 0x7812fa88d10291ce
fmv.d.x f14, x8
li x8, 0xcb2d43f47884a5e
fmv.d.x f15, x8
li x8, 0x58d96b524cccdffe
fmv.d.x f16, x8
li x8, 0xcc87a6d1ec78416f
fmv.d.x f17, x8
li x8, 0xa9b9f9c5b2db3571
fmv.d.x f18, x8
li x8, 0xf6e43d492015410d
fmv.d.x f19, x8
li x8, 0x22b79a7e1b3526bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7af2de65038e1272
sd x10, 0(x9)
li x10, 0xf50322787d1b4d68
sd x10, 8(x9)
li x10, 0x1fb0288147bea231
sd x10, 16(x9)
li x10, 0xfb56c415004db674
sd x10, 24(x9)
li x10, 0xbfe3bdf519bb8771
sd x10, 32(x9)
li x10, 0xff00a230f0531066
sd x10, 40(x9)
li x10, 0x2ab7654a0d61d629
sd x10, 48(x9)
li x10, 0x7b258b6c9cb72860
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x18
li x10, 2415919032
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x16, (x10)
fle.s x15, f18, f18
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, rdn
csrrs x14, fflags, x0
fmaxm.s f19, f18, f15
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x17, (x12)
fence.i
li x9, 2415919071
fld f13, 8(x9)
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 45
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
li x10, 2415919058
lh x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919050
c.swsp x16, 12(sp)
li x9, 2415919053
lhu x20, 16(x9)
li x10, 2415919072
amoadd.w.rl x19, x14, (x10)
c.addiw x18, -27
fsgnjx.d f20, f18, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f20, f17, f17, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x19, x19
fmsub.s f15, f13, f18, f17, rtz
csrrs x13, fflags, x0
divuw x15, x19, x16
fcvt.w.s x17, f13, rmm
csrrs x19, fflags, x0
c.subw x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f18, f16, f17, f19, rne
csrrs x19, fflags, x0
froundnx.s f15, f13, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x17, f14, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x14, (x12)
fcvt.d.l f14, x13, dyn
csrrs x20, fflags, x0
fcvt.s.d f19, f17, rmm
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x17
fleq.d x17, f16, f17
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x12, 2415919046
amoswap.d.aq x17, x13, (x12)
fli.d f20, 0.75
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
max x20, x16, x15
li x8, 2415919056
amoand.d.rl x15, x14, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rne
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x19, (x11)
csrrwi x13, dcsr, 11
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x19, x20, 1212
fadd.d f18, f14, f15, rne
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 16(x10)
fcvt.w.s x13, f19, dyn
csrrs x16, fflags, x0
fnmsub.d f13, f19, f17, f14, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x16, x13, 727
slli x16, x19, 59
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x20, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, 24
c.addi x20, -12
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x16, x19
fleq.d x15, f14, f14
csrrs x20, fflags, x0
li x8, 2415919038
amoswap.d.rl x16, x13, (x8)
fsub.s f20, f18, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919034
c.ld x14, 16(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
sh1add x15, x14, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919062
c.sd x15, 16(x11)
sraw x14, x18, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rtz
csrrs x20, fflags, x0
li x10, 2415919054
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x20, (x10)
li x11, 2415919040
amoor.w.rl x16, x17, (x11)
fence.i
c.andi x13, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x10, 2415919052
amoand.d.aq x18, x14, (x10)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 4(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x19, x16, x18
fence ior, io
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919035
c.swsp x20, 12(sp)
fli.d f19, 0.375
csrrs x19, fflags, x0
mul x16, x14, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x15, (x12)
binv x13, x15, x18
fnmsub.d f20, f16, f14, f20, dyn
csrrs x17, fflags, x0
fleq.s x18, f20, f19
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919064
amomax.w.aq x18, x19, (x9)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x13
add x19, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x15, x13
fcvt.lu.s x20, f20, rne
csrrs x16, fflags, x0
andi x17, x13, 360
bexti x18, x13, 26
fcvt.lu.s x16, f19, dyn
csrrs x17, fflags, x0
sltiu x15, x20, 231
c.srai x13, 44
fsgnjn.d f14, f16, f17
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x17, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x18
fltq.s x14, f17, f19
csrrs x20, fflags, x0
li x11, 2415919055
fsw f20, 11(x11)
csrrs x20, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x16, fflags, x0
sltiu x14, x19, -1725
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6863476981666412353 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4947724721127234555 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x15, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fmin.s f17, f19, f13
csrrs x14, fflags, x0
fence iow, orw
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x15, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 15
li x9, 2415919054
amominu.w.aq x20, x18, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x20, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x20, x15, x16
li x9, 2415919055
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919058
c.sdsp x14, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 10
c.addiw x19, -27
sh1add.uw x18, x16, x14
fli.s f18, 256.0
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x17, f15
csrrs x15, fflags, x0
li x9, 2415919072
amomax.d.rl x14, x20, (x9)
fence.i
fle.s x14, f16, f14
csrrs x13, fflags, x0
c.xor x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rtz
csrrs x18, fflags, x0
fence io, ir
fmax.s f16, f17, f13
csrrs x19, fflags, x0
li x12, 2415919032
lb x20, 11(x12)
c.li x16, 0
fclass.s x14, f16
csrrs x15, fflags, x0
fmaxm.s f13, f14, f20
csrrs x16, fflags, x0
fmsub.d f14, f20, f13, f16, rdn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
c.lui x13, 0xc
subw x16, x17, x17
csrrsi x13, frm, 25
mulw x19, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2726605394897009358 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f17, f14, f19, dyn
csrrs x15, fflags, x0
bexti x18, x20, 39
li x11, 2415919069
lhu x16, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x14, x17, x18
srl x17, x15, x20
li x11, 2415919072
c.sd x15, 16(x11)
divu x14, x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
orc.b x20, x16
li x8, 2415919062
lh x13, 4(x8)
li x19, 28
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x19
fence.i
bext x14, x16, x14
xori x19, x15, 148
fence.i
fcvt.lu.d x17, f20, rup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x17, x20
div x17, x16, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bext x18, x16, x19
divw x19, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 4(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x13, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rdn
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x18
li x11, 2415919048
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x16, (x11)
fcvt.l.d x14, f19, dyn
csrrs x16, fflags, x0
addiw x15, x14, -1270
fli.s f16, 0.625
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x18
li x11, 2415919047
amomin.d.aqrl x20, x13, (x11)
fence.i
c.li x14, -14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x14
slli x15, x14, 21
mulw x17, x15, x19
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 10(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x15
srlw x17, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x20, x20
feq.s x19, f14, f14
csrrs x16, fflags, x0
fence.i
xor x20, x17, x15
fsub.d f16, f18, f17, rmm
csrrs x16, fflags, x0
fnmsub.s f14, f13, f16, f19, dyn
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x18, x19
fence.tso
lui x13, 622592
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 0(x8)
csrrs x13, fflags, x0
li x10, 2415919038
lwu x14, 5(x10)
li x8, 2415919042
c.ld x14, 8(x8)
li x2, 2415919048
c.swsp x15, 8(sp)
fnmsub.s f20, f16, f15, f17, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x17, 0x13
bclri x15, x17, 18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
c.or x13, x13
slti x17, x20, 1112
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bexti x16, x14, 56
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x16, x13
li x12, 2415919048
sb x13, 8(x12)
fdiv.s f15, f17, f19, dyn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x17, 40
c.ebreak
c.or x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x13, x17
fclass.d x18, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x17, x17, x15
divu x16, x16, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, -8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
bext x17, x17, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x16, x16, 3
sh2add x19, x18, x13
orc.b x14, x17
sra x18, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x13, f17, f14
csrrs x14, fflags, x0
fminm.s f18, f20, f15
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x13
fmv.x.w x20, f13
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x14, f19, f20
csrrs x13, fflags, x0
srli x13, x16, 33
slti x19, x16, -1069
fround.s f19, f15, dyn
csrrs x18, fflags, x0
fleq.d x19, f13, f17
csrrs x17, fflags, x0
fltq.s x17, f20, f17
csrrs x15, fflags, x0
li x10, 2415919037
flw f15, 5(x10)
csrrs x13, fflags, x0
fnmsub.d f16, f14, f15, f17, rmm
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, dyn
csrrs x20, fflags, x0
addiw x13, x13, 835
csrrsi x19, dscratch0, 18
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x15
li x2, 2415919058
c.lwsp x17, 8(sp)
xori x14, x20, -183
fmv.d.x f17, x14
csrrs x16, fflags, x0
mulhu x16, x16, x14
fmsub.s f20, f20, f18, f15, rtz
csrrs x16, fflags, x0
fence.i
c.srli x13, 32
li x10, 2415919064
lbu x16, 0(x10)
fdiv.s f20, f16, f18, dyn
csrrs x18, fflags, x0
ori x19, x16, -2045
li x8, 2415919057
amomax.d x16, x14, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 15
orc.b x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x19, x18, x15
maxu x16, x15, x13
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x13
fence.i
li x11, 2415919068
amoadd.w x19, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4733196424493735272 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7081040947433075752 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 26
c.lui x14, 0x1c
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919040
lhu x18, 7(x10)
froundnx.s f17, f19, rtz
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x17, x14, 32
fsgnjn.s f16, f19, f15
csrrs x14, fflags, x0
fleq.s x16, f15, f14
csrrs x19, fflags, x0
fli.s f18, 256.0
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x20, x16, 14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x17
fcvt.w.s x15, f13, dyn
csrrs x13, fflags, x0
fence.i
sllw x19, x15, x17
li x9, 2415919048
amoadd.w.rl x15, x19, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x13, x17
li x9, 2415919040
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x16, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x20, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f17, f15, f16
csrrs x17, fflags, x0
fminm.s f13, f20, f15
csrrs x17, fflags, x0
minu x15, x19, x20
fmaxm.d f19, f17, f15
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x13
sh1add.uw x13, x16, x19
fminm.d f15, f13, f15
csrrs x18, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 6(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x20, (x8)
fmax.s f18, f16, f20
csrrs x14, fflags, x0
fnmadd.s f15, f20, f16, f20, rup
csrrs x19, fflags, x0
c.li x18, 5
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x18, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x13, x17
orc.b x19, x14
div x19, x16, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x14, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x19
li x2, 2415919039
c.lwsp x15, 4(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x17
c.or x13, x15
c.addiw x17, 2
fadd.s f14, f19, f13, dyn
csrrs x16, fflags, x0
c.andi x15, -4
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x15, x18, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x16, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 27
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x15, fflags, x0
c.srli x13, 11
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x18, fflags, x0
li x13, 127
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, fcsr, x13
slli x19, x16, 6
li x19, 2770723041180368176
csrrc x19, mtval2, x19
orc.b x18, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x14, x20, -1421
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x19, x20, x19
li x10, 2415919070
c.sd x15, 8(x10)
sh3add.uw x14, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f20, f16, f16, rdn
csrrs x19, fflags, x0
bclri x16, x15, 22
li x2, 2415919061
c.sdsp x19, 8(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x15
fence.i
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919058
fsw f18, 10(x11)
csrrs x13, fflags, x0
c.sub x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f13, f18, f20, f15, rmm
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x14
li x13, 8633812915503531741
csrrw x15, dscratch0, x13
srliw x15, x15, 4
li x8, 2415919068
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x20, (x8)
minu x18, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x13, f19, f15
csrrs x19, fflags, x0
fadd.d f18, f20, f20, dyn
csrrs x14, fflags, x0
c.subw x13, x15
srlw x17, x19, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x14, -1269
c.andi x13, 7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x18
ctz x13, x19
fltq.d x17, f13, f17
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x18, 1599
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x17, (x12)
li x12, 2415919052
amomin.w.aqrl x16, x15, (x12)
li x10, 2415919058
lwu x19, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 12(x11)
li x12, 2415919041
sh x13, 2(x12)
fcvt.l.d x20, f19, dyn
csrrs x14, fflags, x0
li x2, 2415919038
c.lwsp x17, 12(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919054
fsw f19, 0(x11)
csrrs x14, fflags, x0
fence.i
slliw x17, x20, 4
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
sub x16, x15, x17
c.lui x18, 0xffff6
divw x20, x14, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rtz
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x16, (x12)
fcvt.d.w f18, x17
csrrs x17, fflags, x0
add.uw x15, x19, x14
addiw x17, x17, -955
flt.d x20, f19, f13
csrrs x13, fflags, x0
fmv.x.w x18, f18
csrrs x13, fflags, x0
fli.d f16, 2.5
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x14, x19, x18
fsqrt.s f19, f16, rne
csrrs x19, fflags, x0
lui x16, 835584
fence.i
sh2add x16, x17, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x15
c.ebreak
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x14, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x20, (x11)
li x10, 2415919055
li x17, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x18, (x10)
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 5(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x18
fsqrt.d f13, f15, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919051
flw f20, 2(x9)
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x16
orc.b x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x17, x14
divu x13, x18, x17
fmv.x.w x14, f14
csrrs x14, fflags, x0
fclass.s x17, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 62
li x8, 2415919041
amoand.w.aqrl x19, x13, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 307
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fcvt.d.lu f15, x20, dyn
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x20, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x16
fsgnj.d f19, f14, f18
csrrs x15, fflags, x0
li x12, 2415919069
amoadd.w.rl x13, x20, (x12)
li x18, 22
csrrc x13, fflags, x18
xori x15, x20, 977
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x17, x16
min x19, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x18, x13
sll x17, x17, x14
fence.tso
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x20
bclr x13, x19, x13
fltq.s x13, f18, f14
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 62
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fmul.d f15, f18, f16, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x20
fadd.d f15, f13, f17, rmm
csrrs x18, fflags, x0
c.srai x15, 9
flt.d x15, f18, f13
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x13
fmul.d f16, f20, f16, dyn
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x17, 23
sh3add x16, x18, x17
ori x19, x15, 1082
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x17, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
fmul.d f13, f19, f16, rup
csrrs x15, fflags, x0
bclri x14, x20, 10
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x16, fflags, x0
fsub.d f14, f17, f18, rmm
csrrs x20, fflags, x0
fcvt.wu.s x18, f14, dyn
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x15, f13, f16
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rtz
csrrs x19, fflags, x0
li x9, 2415919034
amoxor.d.aq x14, x16, (x9)
fround.d f20, f13, dyn
csrrs x13, fflags, x0
sh2add.uw x14, x15, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 60
feq.d x18, f20, f18
csrrs x20, fflags, x0
add.uw x20, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x16, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rne
csrrs x17, fflags, x0
fsub.s f13, f16, f19, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x14, x19, x20
flt.s x15, f17, f15
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919054
lw x20, 11(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x13, f16, f19
csrrs x20, fflags, x0
fcvt.d.wu f19, x13
csrrs x16, fflags, x0
cpop x19, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rmm
csrrs x18, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x18, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x15
bclr x14, x18, x13
c.ebreak
slti x13, x17, 493
fsgnjx.s f16, f15, f15
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 4
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x20
fle.d x15, f19, f18
csrrs x14, fflags, x0
fcvt.s.w f16, x13, rdn
csrrs x13, fflags, x0
xor x16, x19, x19
fdiv.d f19, f18, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f18, f19, f13
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x13
li x12, 2415919037
lw x17, 5(x12)
c.ebreak
fltq.d x15, f20, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x18
fcvt.l.d x15, f13, rtz
csrrs x13, fflags, x0
srliw x16, x15, 15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x20, x14
li x8, 2415919046
amomin.w.aqrl x18, x19, (x8)
c.li x13, 14
feq.d x20, f15, f20
csrrs x18, fflags, x0
fmul.s f18, f14, f20, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x16, x16
li x10, 2415919042
amoor.d.aq x13, x17, (x10)
srlw x15, x15, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x20, x13
divuw x19, x17, x16
li x11, 2415919066
amomaxu.d.aqrl x15, x13, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
max x18, x17, x14
bseti x15, x14, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x13, x13, x19
csrrsi x13, time, 0
li x11, 2415919036
lbu x20, 15(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
add x17, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1146001769 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0xfffe8
and x20, x13, x16
c.ebreak
fence.i
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 1(x12)
li x11, 2415919034
amominu.d.aqrl x18, x20, (x11)
fcvt.s.wu f14, x16, rne
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 8(x11)
fminm.s f17, f14, f15
csrrs x16, fflags, x0
li x11, 2415919070
lw x18, 13(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, dyn
csrrs x17, fflags, x0
fsqrt.d f14, f15, dyn
csrrs x17, fflags, x0
and x19, x14, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x20, (x10)
fsgnjn.s f17, f14, f19
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x15, 1945
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x8)
sh3add x16, x15, x18
sh1add.uw x13, x15, x19
fence.i
fmsub.d f17, f19, f18, f19, dyn
csrrs x14, fflags, x0
binvi x13, x20, 59
remw x19, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f16, x20, rne
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x18, (x12)
c.sub x14, x15
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x16
zext.h x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x16, f15, f20
csrrs x13, fflags, x0
li x9, 2415919060
amominu.w.aq x18, x20, (x9)
divuw x18, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -20
fmadd.d f14, f13, f15, f19, dyn
csrrs x18, fflags, x0
c.slli x20, 12
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 21
sllw x17, x18, x19
fmaxm.s f19, f14, f19
csrrs x19, fflags, x0
sraw x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f16, f20, f20, f20, rne
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 37
fmv.w.x f17, x19
csrrs x15, fflags, x0
fmsub.s f16, f13, f19, f18, dyn
csrrs x15, fflags, x0
divuw x16, x20, x16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, dyn
csrrs x13, fflags, x0
andi x16, x16, -1228
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x14, x17, x17
li x10, 2415919061
lwu x18, 1(x10)
xor x20, x19, x20
lui x20, 565248
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919061
c.ld x15, 8(x10)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 7(x10)
li x12, 2415919041
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x14, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x18, fflags, x0
c.and x14, x15
flt.d x13, f19, f17
csrrs x13, fflags, x0
li x9, 2415919043
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x19, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x18
li x8, 2415919032
li x17, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x17, (x8)
divuw x20, x19, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x17
li x10, 2415919034
amoswap.d x18, x20, (x10)
srlw x19, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x14, 24576
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x16, (x12)
fmax.s f20, f13, f16
csrrs x15, fflags, x0
li x12, 2415919043
amomaxu.d x14, x17, (x12)
remuw x13, x15, x16
fleq.d x13, f16, f16
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x18
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x13, x20
li x12, 2415919033
lh x14, 3(x12)
fcvt.s.w f13, x17, rup
csrrs x19, fflags, x0
divuw x13, x20, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x19, x18, x17
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 14(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.d f16, f16, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x14, x17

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