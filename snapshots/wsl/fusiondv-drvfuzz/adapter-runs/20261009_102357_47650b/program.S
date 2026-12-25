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
li x13, 0x1e4291535c2fce5a
li x14, 0x62470f4930d51e13
li x15, 0x7bbad0a0e2a08a74
li x16, 0xc2f3f9f9ca5018f4
li x17, 0x3da984ca4489a92c
li x18, 0xf51b6eb216934059
li x19, 0x6a079f71fbfbe152
li x20, 0xcc38444859d70a30
li x8, 0xb54ce93a319dadf9
fmv.d.x f13, x8
li x8, 0x93f35e79f280eaa6
fmv.d.x f14, x8
li x8, 0x1bc2c50a33818b4c
fmv.d.x f15, x8
li x8, 0xc64b6c9472584801
fmv.d.x f16, x8
li x8, 0x9b2b6ad293ab04be
fmv.d.x f17, x8
li x8, 0xdcb5f1e802cf87e8
fmv.d.x f18, x8
li x8, 0x3964faee6befd527
fmv.d.x f19, x8
li x8, 0xd9f7347f9bb3f8dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0ac769c31961418
sd x10, 0(x9)
li x10, 0xbcd8c51df0968b0
sd x10, 8(x9)
li x10, 0x5e71deb7691eef78
sd x10, 16(x9)
li x10, 0xe167f7de7e14568c
sd x10, 24(x9)
li x10, 0x4616df96678a750a
sd x10, 32(x9)
li x10, 0xa3689040be84e723
sd x10, 40(x9)
li x10, 0x5e0ac1e222445433
sd x10, 48(x9)
li x10, 0x41846dc5b63b6a30
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x20
li x9, 2415919032
sd x16, 6(x9)
sh2add x14, x20, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x20
fsgnjn.s f15, f18, f17
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x14, x18, x17
clz x20, x14
fminm.d f17, f13, f13
csrrs x16, fflags, x0
li x12, 2415919038
sh x16, 12(x12)
fle.d x17, f13, f14
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
clzw x15, x18
li x9, 2415919066
lwu x19, 3(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x16, x20, 666
remuw x20, x18, x15
fmax.d f17, f20, f18
csrrs x17, fflags, x0
addw x18, x18, x14
sh1add x17, x19, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x15, -834
binv x20, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x14, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x18, x14
li x8, 2415919035
amoswap.w x15, x19, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x14
bclri x13, x16, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f14, x20, rtz
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, -1820
fsgnjx.s f20, f19, f15
csrrs x15, fflags, x0
li x13, 1091078492
csrrs x17, dcsr, x13
c.add x18, x18
fcvt.w.d x15, f13, rtz
csrrs x20, fflags, x0
li x12, 2415919065
amominu.w.aq x18, x14, (x12)
li x10, 2415919041
sw x18, 15(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9003745508486035896 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1172620265803445609 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x14
fcvt.s.d f18, f18, rmm
csrrs x16, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x18
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rmm
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x14, x15
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 2(x8)
fcvt.lu.s x13, f14, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
c.andi x14, 19
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919046
amominu.w.aqrl x16, x16, (x11)
mulhsu x17, x16, x17
feq.s x15, f16, f17
csrrs x14, fflags, x0
fcvt.s.wu f14, x14, rdn
csrrs x19, fflags, x0
min x16, x19, x17
li x10, 2415919046
amoor.d x13, x20, (x10)
fsub.d f19, f16, f20, rtz
csrrs x15, fflags, x0
fsgnjx.d f18, f17, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x18, 1229
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x10)
fcvt.s.w f17, x13, rdn
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x20, (x11)
li x10, 2415919046
amomax.w.aqrl x20, x15, (x10)
fle.s x13, f18, f13
csrrs x15, fflags, x0
c.addiw x18, -2
li x10, 2415919041
fsw f20, 14(x10)
csrrs x16, fflags, x0
srlw x20, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x17, x15, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2765740435074193814 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3832201424487161864 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
minu x14, x17, x17
fdiv.d f18, f15, f19, rmm
csrrs x20, fflags, x0
sub x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
binv x13, x19, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x17, -1477
flt.d x20, f15, f14
csrrs x14, fflags, x0
fcvt.w.d x19, f16, rmm
csrrs x19, fflags, x0
xor x14, x20, x13
fmul.s f14, f19, f17, rne
csrrs x16, fflags, x0
fence.tso
sh3add.uw x18, x15, x13
li x11, 2415919057
amoswap.d.rl x20, x14, (x11)
clzw x15, x18
li x11, 2415919037
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x11)
sraw x18, x20, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x12, 2415919049
lb x19, 0(x12)
bext x18, x15, x20
fminm.d f20, f13, f19
csrrs x15, fflags, x0
srliw x13, x17, 5
froundnx.s f20, f20, rtz
csrrs x17, fflags, x0
fence.tso
rem x18, x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x20, 56
li x2, 2415919045
c.sdsp x18, 16(sp)
li x12, 2415919072
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x19, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f13, f20, dyn
csrrs x19, fflags, x0
c.and x14, x14
fmv.w.x f16, x16
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rup
csrrs x20, fflags, x0
sh3add.uw x19, x17, x14
binvi x19, x16, 20
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x18, x19
fminm.d f16, f15, f19
csrrs x14, fflags, x0
li x10, 2415919059
amoxor.w x13, x20, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
subw x19, x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x14
li x8, 2415919060
amoor.d.rl x14, x17, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x19, x17, -335
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 2(x12)
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x17, (x11)
sext.b x13, x17
fsqrt.s f16, f17, rmm
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x17, (x12)
froundnx.s f18, f19, rne
csrrs x20, fflags, x0
fmaxm.d f20, f20, f16
csrrs x13, fflags, x0
fadd.s f14, f19, f16, rmm
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x18, 28
fmul.s f17, f15, f15, rne
csrrs x13, fflags, x0
li x10, 2415919035
amomax.d x20, x19, (x10)
fadd.s f14, f19, f20, rup
csrrs x13, fflags, x0
fmv.x.d x18, f16
csrrs x17, fflags, x0
slli.uw x17, x13, 49
li x8, 2415919041
amominu.w.rl x19, x15, (x8)
fsub.d f13, f13, f14, rtz
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919069
c.sw x13, 4(x12)
mulhsu x16, x14, x13
fleq.s x14, f16, f15
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x19, fflags, x0
addiw x19, x19, -902
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x20
li x10, 2415919058
sd x14, 16(x10)
fsgnj.d f19, f20, f20
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 12
fcvt.s.l f13, x17, dyn
csrrs x18, fflags, x0
li x12, 2415919038
sw x19, 5(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x15
fle.s x20, f18, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmv.w.x f17, x18
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
binvi x19, x16, 52
li x12, 2415919071
lw x14, 9(x12)
xori x13, x13, -767
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919045
amomin.d x18, x17, (x11)
fmv.d.x f19, x18
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x18, x17
c.srli x14, 59
binv x16, x19, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 16
sext.b x20, x20
li x9, 2415919041
c.ld x13, 16(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x17
remuw x16, x13, x16
fence iow, irw
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x15, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919043
amoadd.w.aq x13, x18, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 26
c.li x15, -32
subw x20, x13, x14
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x12)
fcvt.wu.d x17, f15, dyn
csrrs x18, fflags, x0
li x12, 2415919068
c.ld x15, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f18, f19, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919050
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x17, (x9)
andi x16, x20, -555
zext.h x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f17, f19, f16, rne
csrrs x15, fflags, x0
addiw x16, x18, -931
c.xor x15, x13
froundnx.s f15, f13, rmm
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x14, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x14, x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x13, x16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x15, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 0(x9)
srl x20, x15, x13
fsgnj.s f18, f16, f16
csrrs x15, fflags, x0
li x11, 2415919046
amoswap.w x20, x20, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f14, f18, f15, f18, rup
csrrs x15, fflags, x0
li x2, 2415919037
c.sdsp x13, 16(sp)
fsqrt.d f18, f15, dyn
csrrs x17, fflags, x0
fcvt.s.lu f16, x19, rne
csrrs x17, fflags, x0
fcvt.s.wu f14, x20, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpopw x15, x20
remw x20, x16, x13
li x18, -4953737049768035014
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, instret, x18
c.srli x14, 4
addi x15, x15, 1954
fcvt.d.l f14, x14, rtz
csrrs x19, fflags, x0
c.andi x14, -23
fmv.x.w x19, f15
csrrs x13, fflags, x0
divw x20, x18, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x13, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x18, x13, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rup
csrrs x16, fflags, x0
feq.s x14, f16, f14
csrrs x19, fflags, x0
c.lui x18, 0x1f
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x13, (x12)
fleq.s x16, f20, f16
csrrs x18, fflags, x0
sh1add.uw x15, x13, x14
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 15(x10)
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x20
li x9, 2415919041
flw f15, 9(x9)
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x19
fdiv.s f16, f20, f20, dyn
csrrs x20, fflags, x0
maxu x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919068
sb x13, 4(x9)
xori x18, x19, -66
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x16
fmv.x.w x13, f19
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x17
fmax.s f17, f18, f20
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 35
div x20, x14, x17
addi x16, x20, -280
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x18, fflags, x16
fsgnj.d f15, f16, f13
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x14
fli.d f18, 2.5
csrrs x13, fflags, x0
fnmsub.s f16, f19, f14, f17, rdn
csrrs x18, fflags, x0
feq.d x18, f15, f16
csrrs x18, fflags, x0
fsqrt.d f18, f20, dyn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x13
remu x17, x19, x18
fcvt.s.wu f15, x19, dyn
csrrs x14, fflags, x0
fmul.d f15, f16, f20, rne
csrrs x19, fflags, x0
fli.s f19, 32768.0
csrrs x19, fflags, x0
fence.i
fmul.d f14, f14, f20, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
ctz x13, x13
sra x14, x16, x18
fleq.d x13, f19, f16
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -17
li x12, 2415919060
amoand.d.aqrl x18, x15, (x12)
sltu x20, x16, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f15, f14, f14
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 28
c.ebreak
fclass.d x15, f13
csrrs x13, fflags, x0
divuw x20, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919040
amoand.w x16, x20, (x10)
sh3add x18, x20, x15
sext.h x20, x15
div x16, x18, x20
fsgnjn.s f19, f19, f20
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 15(x11)
fadd.s f14, f20, f14, rmm
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x20, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fence.i
srliw x19, x14, 5
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rdn
csrrs x13, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
divuw x19, x18, x18
c.addi x16, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f19, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x16, x18, -1163
fence.i
sra x17, x14, x18
fcvt.w.s x16, f13, rup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fminm.s f20, f20, f20
csrrs x16, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x19, -962
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x16, x17
fclass.d x15, f13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 12
feq.s x15, f19, f15
csrrs x18, fflags, x0
li x10, 2415919035
amoadd.w x14, x14, (x10)
li x8, 2415919043
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x20, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
fcvt.w.d x17, f20, dyn
csrrs x15, fflags, x0
li x12, 2415919040
amoand.d x14, x14, (x12)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 39
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f17, f14, f18
csrrs x16, fflags, x0
li x11, 2415919054
lh x17, 2(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x15, x17, 1217
ctz x20, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x18
sh1add.uw x13, x18, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x20, (x11)
fnmadd.s f15, f15, f16, f15, rne
csrrs x20, fflags, x0
fminm.d f15, f17, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919049
sw x16, 14(x11)
li x10, 2415919044
lb x20, 3(x10)
fmaxm.s f15, f18, f19
csrrs x18, fflags, x0
rem x19, x18, x19
fltq.d x18, f13, f18
csrrs x18, fflags, x0
andi x13, x17, -386
fmaxm.s f15, f19, f15
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x17, x13, x19
c.and x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -30
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x13
fcvt.s.lu f16, x15, rdn
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x19
c.andi x14, 2
fleq.d x18, f18, f14
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
max x14, x16, x14
fmadd.d f15, f18, f13, f16, dyn
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x19, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 11
fcvt.d.lu f17, x15, rne
csrrs x14, fflags, x0
fence io, irw
c.addiw x16, 25
li x8, 2415919052
amomaxu.w.aq x15, x20, (x8)
fence.i
c.lui x14, 0xffff9
ctz x20, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x16, x15, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f18, f17, f20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
srli x15, x20, 29
divu x20, x13, x19
li x12, 2415919065
c.ld x13, 16(x12)
fclass.s x15, f13
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 1(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x12, 2415919066
sd x13, 15(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rup
csrrs x15, fflags, x0
li x10, 2415919040
flw f13, 12(x10)
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rdn
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x13
li x12, 2415919041
amoor.w.rl x13, x15, (x12)
c.srai x13, 40
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x18, x17, x16
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x13, x17
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x9)
fmul.d f19, f14, f14, rmm
csrrs x17, fflags, x0
fence.i
li x2, 2415919036
c.sdsp x17, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x15, x20
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f17, x14
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x13, x20
cpopw x13, x20
slt x15, x13, x18
bclr x16, x18, x19
li x2, 2415919058
c.swsp x14, 12(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x18, (x9)
fnmsub.d f17, f13, f14, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 14(x10)
csrrs x19, fflags, x0
li x17, 8
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, fflags, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
fmaxm.d f19, f14, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4807777774271307174 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x20, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x15, (x10)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x10)
li x12, 2415919053
lb x13, 1(x12)
li x9, 2415919072
amoadd.w.rl x15, x16, (x9)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
fminm.s f18, f17, f16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x16, x17, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x13, (x10)
fltq.s x13, f14, f17
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x15, 11
fcvt.s.l f17, x16, dyn
csrrs x17, fflags, x0
clz x20, x15
li x12, 2415919060
sh x14, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x17, f20, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919042
li x17, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x13, (x8)
c.nop
fcvt.wu.s x17, f20, rdn
csrrs x18, fflags, x0
fence.i
c.srai x14, 16
fnmadd.s f20, f16, f15, f18, rdn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add.uw x15, x16, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x17
li x8, 2415919043
amoor.d.aq x14, x16, (x8)
subw x20, x20, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x15
csrrsi x13, fflags, 18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x15, -345
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x16, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x17, (x8)
fence i, iw
c.addw x15, x14
fsgnjn.s f15, f13, f19
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fence iow, o
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, dyn
csrrs x16, fflags, x0
mul x15, x16, x18
fsgnjx.s f16, f14, f18
csrrs x14, fflags, x0
sh2add x14, x14, x15
c.addiw x19, 15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 6(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, dyn
csrrs x15, fflags, x0
cpop x20, x19
fmaxm.s f14, f16, f16
csrrs x17, fflags, x0
fltq.s x17, f14, f13
csrrs x16, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x15, fflags, x0
li x10, 2415919067
amoadd.w.aqrl x18, x15, (x10)
max x13, x14, x19
fminm.d f19, f20, f18
csrrs x20, fflags, x0
fcvt.l.d x17, f19, dyn
csrrs x15, fflags, x0
sraiw x20, x15, 11
c.addi x16, 27
min x19, x15, x16
li x12, 2415919038
c.ld x14, 0(x12)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x10)
csrrs x17, fflags, x0
c.srai x13, 24
fleq.d x19, f17, f15
csrrs x16, fflags, x0
li x9, 2415919054
amominu.w.aq x18, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x14
c.addiw x13, -9
c.lui x19, 0xffffc
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x9)
fcvt.d.wu f15, x16
csrrs x16, fflags, x0
addi x17, x19, -738
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x18
li x9, 2415919037
amoor.d.rl x20, x15, (x9)
maxu x18, x14, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x19, x15, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
fmv.x.w x19, f20
csrrs x18, fflags, x0
li x12, 2415919038
li x14, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x13, (x12)
li x15, 1089453201670967475
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, time, x15
addi x18, x19, -280
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x15, x18, x15
fminm.d f14, f13, f18
csrrs x13, fflags, x0
fcvt.l.s x18, f15, dyn
csrrs x16, fflags, x0
li x12, 2415919048
lhu x20, 15(x12)
c.andi x15, -15
fminm.s f13, f15, f16
csrrs x16, fflags, x0
maxu x19, x14, x13
li x11, 2415919062
amomin.d.aqrl x13, x13, (x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x17, 1050
fsqrt.s f19, f16, rdn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x20, x14, 5
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 0
li x10, 2415919034
amoadd.w.aqrl x19, x16, (x10)
fmsub.d f15, f13, f15, f16, rdn
csrrs x15, fflags, x0
fmaxm.s f13, f19, f17
csrrs x18, fflags, x0
minu x19, x17, x19
fleq.s x17, f13, f13
csrrs x15, fflags, x0
fcvt.lu.s x15, f17, dyn
csrrs x20, fflags, x0
bclri x16, x15, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x16, x15, x16
fltq.d x19, f19, f17
csrrs x15, fflags, x0
remu x17, x13, x20
max x20, x15, x13
fmaxm.s f15, f13, f18
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x14
ctzw x20, x17
feq.s x19, f20, f17
csrrs x13, fflags, x0
fcvt.d.l f15, x17, rtz
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x18, x15
feq.d x13, f14, f15
csrrs x20, fflags, x0
bext x19, x18, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
fnmadd.d f14, f20, f16, f16, dyn
csrrs x16, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 11(x11)
li x8, 2415919062
fsw f18, 12(x8)
csrrs x18, fflags, x0
c.sub x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x18, x13, x13
fmv.x.w x13, f14
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x16, x20
fcvt.d.l f13, x18, dyn
csrrs x19, fflags, x0
fli.s f14, 65536.0
csrrs x20, fflags, x0
fnmadd.s f15, f17, f18, f18, rmm
csrrs x14, fflags, x0
c.li x13, -16
fence.i
c.li x13, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 51
fmul.d f19, f16, f15, rdn
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x20, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x13, x15
li x9, 2415919052
amoswap.d.rl x19, x20, (x9)
feq.s x20, f18, f15
csrrs x18, fflags, x0
li x10, 2415919071
amoxor.d.aq x20, x14, (x10)
c.nop
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -17
fcvt.lu.s x15, f20, dyn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x17, x15
fnmadd.d f18, f17, f17, f20, dyn
csrrs x19, fflags, x0
fclass.s x19, f15
csrrs x17, fflags, x0
mulhsu x16, x20, x20
li x17, -4230034375737357010
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x17
sltiu x20, x17, -490
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x14, f13, f20
csrrs x20, fflags, x0
fence.tso
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 6(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x13
sh1add.uw x19, x19, x13
fround.d f15, f14, rtz
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x20, x14, -1111
sltiu x14, x14, -1235
li x12, 2415919048
amoswap.d.aqrl x15, x15, (x12)
minu x13, x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 45
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x20, (x12)
fsub.s f19, f15, f16, rmm
csrrs x16, fflags, x0
c.mv x17, x13
fltq.d x13, f19, f14
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 10(x8)
c.subw x13, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 23
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x9, 2415919033
lwu x16, 16(x9)
fcvt.w.d x20, f16, rup
csrrs x15, fflags, x0
csrrwi x17, mcause, 5
c.addiw x14, -22
fsgnj.s f15, f15, f13
csrrs x18, fflags, x0
xori x19, x14, -1663
fminm.d f15, f20, f17
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x17, x16
fcvt.d.lu f20, x13, rtz
csrrs x18, fflags, x0
minu x16, x16, x14
sltiu x14, x17, 1284
sraw x14, x17, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rne
csrrs x13, fflags, x0
binv x17, x14, x18
fltq.s x13, f17, f20
csrrs x14, fflags, x0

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