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
li x13, 0x63c024bc79fdc192
li x14, 0x93e57f400c3562
li x15, 0xdfd271d23954d283
li x16, 0xb929d3113abb4af4
li x17, 0x795f923c469ee7e2
li x18, 0x952cb21c71464dc6
li x19, 0xfb1ff378e6b221
li x20, 0x54347aa38f6cfbf4
li x8, 0xfab398bfe55e276f
fmv.d.x f13, x8
li x8, 0xde78db7aee1debbd
fmv.d.x f14, x8
li x8, 0x1d1d49e8935c14a8
fmv.d.x f15, x8
li x8, 0xcdb83c9594fd2d7a
fmv.d.x f16, x8
li x8, 0x469123a8b058887f
fmv.d.x f17, x8
li x8, 0xd0fb7544184d6ad
fmv.d.x f18, x8
li x8, 0x97fdabac59c7841c
fmv.d.x f19, x8
li x8, 0xd5eeac205ed82679
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1fabdf103d22e41c
sd x10, 0(x9)
li x10, 0xab235994dcfefde8
sd x10, 8(x9)
li x10, 0x1cfb530b3151d5ea
sd x10, 16(x9)
li x10, 0x85e65facdb5f4aef
sd x10, 24(x9)
li x10, 0x150cf4f602a4247e
sd x10, 32(x9)
li x10, 0x1a6cafb6ebc34b8e
sd x10, 40(x9)
li x10, 0x36095af41f77238f
sd x10, 48(x9)
li x10, 0x781502aaa2813fee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x16
fleq.d x15, f19, f16
csrrs x19, fflags, x0
fcvt.lu.d x17, f18, dyn
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 5(x10)
csrrs x19, fflags, x0
feq.d x18, f16, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add.uw x20, x17, x13
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 3(x8)
li x10, 2415919056
amomin.w.aqrl x14, x14, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919036
amoor.d.aqrl x18, x20, (x11)
li x8, 2415919065
flw f18, 2(x8)
csrrs x18, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x20, x16, x20
li x11, 2415919049
amominu.d.rl x14, x20, (x11)
li x8, 2415919034
lhu x13, 4(x8)
fcvt.s.d f14, f15, rup
csrrs x18, fflags, x0
mulhsu x14, x20, x13
sltu x20, x20, x14
lui x13, 786432
sub x17, x15, x16
fle.s x15, f20, f20
csrrs x14, fflags, x0
li x12, 2415919069
amoadd.d.aqrl x13, x16, (x12)
addi x18, x20, -944
li x11, 2415919047
c.lw x15, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
orc.b x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x14, x13, x19
ctzw x13, x17
fmax.s f18, f14, f19
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x17, x14
flt.s x14, f14, f13
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x19
c.lui x16, 0xffff8
fli.d f18, 0x1.0p-16
csrrs x14, fflags, x0
fence.i
li x12, 2415919049
amoadd.d x17, x15, (x12)
fminm.s f18, f13, f20
csrrs x13, fflags, x0
fleq.s x17, f16, f17
csrrs x14, fflags, x0
fcvt.d.s f14, f13
csrrs x14, fflags, x0
li x12, 2415919060
amoswap.w.aqrl x14, x16, (x12)
flt.d x14, f15, f15
csrrs x18, fflags, x0
c.xor x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f20, f13, f13
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x17, 10
fleq.s x20, f14, f13
csrrs x14, fflags, x0
binv x13, x16, x14
li x11, 2415919037
fsd f19, 9(x11)
csrrs x17, fflags, x0
fsgnjn.d f16, f20, f20
csrrs x14, fflags, x0
fcvt.d.wu f15, x18
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
c.or x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
sub x14, x19, x20
fsgnjx.d f14, f17, f18
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x19, x20, 1504
fence.i
li x10, 2415919048
amomaxu.d x15, x16, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x16, 1285
fence.tso
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x16, x19, 517
sltiu x16, x18, 1115
sext.h x20, x13
li x8, 2415919069
sd x14, 3(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, -8
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x20, x18
srli x18, x19, 9
addiw x20, x15, 1367
feq.d x14, f13, f18
csrrs x13, fflags, x0
mulhsu x19, x15, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 17
fcvt.wu.s x13, f15, rne
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x15, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f16, f20, f19, rtz
csrrs x18, fflags, x0
sext.b x14, x16
sraw x17, x17, x18
fence iw, r
li x12, 2415919032
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x19, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
fminm.s f15, f13, f13
csrrs x15, fflags, x0
bexti x17, x20, 44
sh1add.uw x17, x20, x13
li x8, 2415919057
amoand.w x20, x18, (x8)
li x12, 2415919070
sd x19, 7(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x20, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x16
c.nop
fle.s x13, f14, f14
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x15
fcvt.wu.s x20, f13, rne
csrrs x20, fflags, x0
cpop x20, x17
sh1add.uw x18, x15, x19
fnmsub.s f15, f13, f19, f18, dyn
csrrs x14, fflags, x0
li x11, 2415919067
c.sd x15, 16(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 2021
cpop x15, x20
fsgnjx.s f15, f17, f17
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x19, (x11)
fence.i
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 2(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x13, 13
c.ebreak
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
fcvtmod.w.d x18, f15, rtz
csrrs x13, fflags, x0
fcvtmod.w.d x15, f17, rtz
csrrs x16, fflags, x0
fcvt.w.d x18, f16, dyn
csrrs x14, fflags, x0
li x11, 2415919064
amomax.w.aqrl x19, x16, (x11)
li x8, 2415919035
fld f19, 14(x8)
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f19, f20, f20, dyn
csrrs x20, fflags, x0
fmin.d f13, f18, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x13, fflags, x0
sh2add.uw x14, x16, x13
fleq.s x15, f16, f18
csrrs x16, fflags, x0
fmsub.d f15, f17, f19, f18, dyn
csrrs x15, fflags, x0
li x8, 2415919046
sh x16, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x15
mulw x14, x13, x18
li x12, 2415919047
amomax.w x16, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
divw x13, x15, x16
sext.h x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919047
fsd f18, 6(x12)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x20, x17, -1809
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
fclass.s x14, f19
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rne
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.li x17, -20
fcvt.s.d f18, f14, dyn
csrrs x17, fflags, x0
srlw x15, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5046856905387497587 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x18, fflags, x0
sraw x13, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919035
amoxor.w.rl x18, x16, (x9)
slli x18, x19, 24
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x18, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rup
csrrs x14, fflags, x0
bclr x18, x18, x15
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x17, x18
mulw x14, x19, x16
fcvt.lu.d x13, f15, rdn
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 11(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x16, x16
fence.i
fsgnjx.s f14, f19, f17
csrrs x13, fflags, x0
fmadd.d f16, f18, f13, f15, rmm
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 9
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x17, x14
fli.d f18, 2.5
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x12)
fdiv.s f16, f14, f16, rmm
csrrs x13, fflags, x0
srlw x14, x13, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.srli x14, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
fltq.d x13, f19, f16
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x20
fltq.d x16, f18, f20
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x16, x20
minu x20, x17, x19
mulh x18, x20, x16
srl x14, x15, x14
li x12, 2415919045
li x19, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x15, (x12)
fcvt.s.w f16, x18, rne
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
max x19, x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x14, (x9)
li x11, 2415919046
amoand.d.rl x18, x17, (x11)
li x9, 2415919039
amoxor.d.aqrl x18, x20, (x9)
slt x14, x19, x17
ctz x15, x13
li x12, 2415919068
amomax.d.aq x17, x17, (x12)
c.slli x18, 37
divw x13, x16, x20
csrrwi x20, instret, 18
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x14, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
fence.i
c.nop
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
zext.h x13, x16
li x9, 2415919071
amoxor.w.aqrl x16, x15, (x9)
c.addw x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
fleq.d x14, f16, f13
csrrs x14, fflags, x0
fli.s f14, 1.0
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x13
fadd.s f16, f15, f13, dyn
csrrs x14, fflags, x0
xor x15, x14, x16
li x12, 2415919062
amoand.d.aq x13, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919057
fsw f20, 1(x8)
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x20
fcvt.s.d f20, f20, rup
csrrs x14, fflags, x0
li x2, 2415919064
c.swsp x14, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919049
lw x14, 12(x9)
li x8, 2415919044
amoadd.d.rl x18, x20, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x19, x17
fence.i
c.srli x15, 13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x8)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x13
li x10, 2415919052
amoadd.w.aq x15, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919050
amoswap.w x20, x20, (x10)
li x2, 2415919054
c.lwsp x20, 16(sp)
fsgnj.d f18, f13, f20
csrrs x20, fflags, x0
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rtz
csrrs x17, fflags, x0
sh3add.uw x18, x14, x13
li x11, 2415919060
amoswap.w.aqrl x17, x20, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x19, fflags, x0
fle.s x14, f18, f20
csrrs x15, fflags, x0
li x12, 2415919044
ld x16, 15(x12)
fmax.s f13, f14, f14
csrrs x19, fflags, x0
fence r, rw
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x8)
li x11, 2415919036
fld f18, 12(x11)
csrrs x13, fflags, x0
divuw x13, x15, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x16, x20
sh2add x15, x18, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 36
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x20, x13, 1890
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x14, x18, x19
sraiw x19, x19, 17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
li x11, 2415919067
amoadd.w x14, x16, (x11)
fcvt.s.w f20, x15, dyn
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x9)
c.li x16, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f14, f16, f14
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrsi x14, time, 11
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x16, x20
fcvt.s.lu f19, x15, rne
csrrs x15, fflags, x0
bclri x18, x18, 54
csrrwi x18, fcsr, 10
li x15, 1 # SDModel boundary_value: integer boundary operand
max x15, x15, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x19, x18
fence.i
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x11)
srlw x19, x18, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x15, 42
zext.h x14, x18
rem x19, x19, x14
fcvt.l.d x16, f13, rdn
csrrs x17, fflags, x0
bset x20, x14, x13
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
xor x19, x19, x17
remuw x16, x16, x16
li x12, 2415919068
amomaxu.d x18, x16, (x12)
lui x14, 638976
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srli x15, 11
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x18
fsqrt.d f20, f16, rdn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x17, (x12)
ori x20, x16, -114
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x16
sllw x14, x19, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fnmadd.d f16, f15, f14, f19, rmm
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x19, 61
fence.i
add.uw x16, x18, x20
fmaxm.s f14, f18, f18
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f18, f16, dyn
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x20, x16, x18
fsgnjx.d f20, f16, f18
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x13
fcvt.lu.d x16, f20, rdn
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x17, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x16, x14
li x8, 2415919062
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x20, (x8)
add.uw x15, x15, x13
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x17
fmv.w.x f14, x17
csrrs x19, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x9, 2415919048
amoadd.w.aq x13, x15, (x9)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 15(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x16, x14, x14
fmadd.s f13, f18, f17, f19, rtz
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x14, (x11)
fsqrt.s f14, f15, rdn
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x14
bseti x14, x20, 26
fleq.d x15, f14, f17
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x9)
csrrs x17, fflags, x0
minu x15, x16, x15
sh3add.uw x16, x13, x20
li x11, 2415919040
amomaxu.d.aqrl x16, x20, (x11)
fclass.d x19, f14
csrrs x18, fflags, x0
fmv.d.x f18, x13
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x20, x18, 44
fmaxm.d f15, f20, f17
csrrs x13, fflags, x0
subw x20, x19, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f17, f20, f14, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919051
c.sdsp x14, 8(sp)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 1(x11)
froundnx.s f18, f14, rne
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addiw x14, 24
ori x13, x13, -551
froundnx.d f20, f19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x18, f17, f15
csrrs x16, fflags, x0
li x10, 2415919051
lbu x17, 2(x10)
srli x15, x13, 8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x17, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x16
mulhu x13, x16, x13
orc.b x16, x15
fli.s f17, 0x1.0p-16
csrrs x14, fflags, x0
fleq.d x20, f13, f13
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
fadd.d f16, f16, f16, rtz
csrrs x18, fflags, x0
mulw x19, x14, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
fsgnjn.s f14, f15, f15
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 0(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6011795161449377017 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4174356315334815499 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
c.srai x15, 51
fcvt.s.d f13, f19, rtz
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x20, fflags, x0
c.and x13, x13
srl x19, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x19, f15, f19
csrrs x19, fflags, x0
srli x18, x18, 31
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rne
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x18
c.addi16sp sp, 16
xor x13, x15, x18
fadd.d f18, f19, f20, rup
csrrs x19, fflags, x0
fleq.d x18, f16, f20
csrrs x20, fflags, x0
li x9, 2415919072
c.sw x13, 8(x9)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x10)
fleq.d x20, f16, f16
csrrs x13, fflags, x0
fmin.s f20, f20, f20
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919067
amoswap.d.aqrl x18, x17, (x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x18, x17
li x9, 2415919061
amoand.w x13, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f19, f15, f15, f19, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x16, 475136
add.uw x20, x13, x13
fnmsub.d f17, f14, f16, f15, dyn
csrrs x14, fflags, x0
fcvt.w.s x18, f13, dyn
csrrs x18, fflags, x0
fsgnjx.s f13, f18, f14
csrrs x18, fflags, x0
divw x19, x17, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
sltu x18, x14, x14
c.srai x13, 47
fcvt.s.d f14, f17, rtz
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
ori x15, x18, -1988
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x15, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 30
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x20
fclass.d x13, f18
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 30
srlw x19, x19, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x18
bseti x16, x20, 61
li x10, 2415919060
sd x18, 8(x10)
li x12, 2415919062
fsw f19, 15(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x18, 29
fcvt.s.wu f14, x16, rmm
csrrs x18, fflags, x0
ctzw x18, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x19, -237
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
cpopw x16, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
bexti x13, x15, 4
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919057
amominu.w.aqrl x20, x16, (x12)
li x9, 2415919046
amoadd.w.rl x20, x16, (x9)
li x9, 2415919047
lhu x16, 0(x9)
fmsub.s f14, f15, f13, f16, rup
csrrs x13, fflags, x0
lui x16, 966656
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x8)
fmaxm.d f16, f15, f17
csrrs x19, fflags, x0
sext.h x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -6
fsub.d f13, f20, f14, rup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x20, x16
c.or x13, x14
fence.i
fminm.d f19, f19, f15
csrrs x17, fflags, x0
fmv.x.d x17, f16
csrrs x17, fflags, x0
fcvt.wu.s x19, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x20, 0x17
fdiv.s f16, f17, f20, rne
csrrs x15, fflags, x0
mul x16, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x14, (x9)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 15(x8)
csrrs x17, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x20, fflags, x0
fmsub.d f16, f16, f20, f15, rdn
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
bclri x18, x16, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f20, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x20
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 5(x10)
li x9, 2415919039
amominu.w.aq x14, x20, (x9)
fmaxm.s f18, f13, f17
csrrs x14, fflags, x0
fmv.w.x f16, x14
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x14, x13, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 6
fnmsub.d f13, f13, f16, f20, rup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rdn
csrrs x17, fflags, x0
fcvt.s.d f14, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x8)
c.addi x17, -2
ori x13, x15, -469
li x18, 1 # SDModel boundary_value: integer boundary operand
add x15, x18, x19
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence irw, iow
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x20, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x10)
fminm.d f14, f17, f20
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
sext.b x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f13, f14, f13, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 10(x12)
addiw x16, x13, 987
fleq.d x13, f17, f14
csrrs x17, fflags, x0
bclri x20, x20, 39
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x13, -1102
slli x20, x20, 50
fltq.d x14, f14, f16
csrrs x13, fflags, x0
ctzw x18, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
srlw x18, x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, rmm
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x18, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x16, x19
fsgnjn.s f17, f18, f18
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x14, x20, 60
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpop x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f19, f14, f19, dyn
csrrs x17, fflags, x0
fmv.w.x f17, x17
csrrs x16, fflags, x0
c.li x15, 21
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5305295176110988269 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4873850330624072226 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x20, f17, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x19, x15
divu x14, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x13, -19
fsqrt.s f14, f15, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
bset x16, x15, x14
li x12, 2415919044
fld f17, 5(x12)
csrrs x18, fflags, x0
fround.d f20, f20, rmm
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x11, 2415919033
ld x17, 14(x11)
froundnx.s f18, f18, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x13
csrrwi x13, dpc, 20
li x8, 2415919058
amoxor.d.aqrl x18, x20, (x8)
li x8, 2415919040
fld f14, 14(x8)
csrrs x16, fflags, x0
clzw x15, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x14, x20
fcvtmod.w.d x20, f19, rtz
csrrs x16, fflags, x0
srai x17, x19, 27
or x20, x16, x18
addw x19, x15, x18
max x17, x19, x13
c.sub x13, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x20, x20
fence.i
li x19, -4677866665575688093
csrrc x20, mtval2, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x14
fsqrt.s f15, f15, rne
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x17, (x8)
fltq.s x15, f14, f16
csrrs x20, fflags, x0
fcvt.lu.d x13, f20, dyn
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, dyn
csrrs x16, fflags, x0
li x8, 2415919055
amominu.d.aq x13, x20, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x19, x17
fli.s f14, 3.0
csrrs x14, fflags, x0
divw x20, x16, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x18, fflags, x0
fmadd.d f14, f14, f14, f15, rne
csrrs x20, fflags, x0
fence.i
li x12, 2415919061
sw x16, 4(x12)
fmadd.s f17, f18, f14, f14, rtz
csrrs x13, fflags, x0
fmadd.d f18, f16, f16, f16, rmm
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 7(x11)
fcvt.w.d x14, f14, dyn
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, dyn
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 10(x10)
fcvt.s.lu f19, x17, rup
csrrs x17, fflags, x0
sh3add.uw x19, x20, x20
bseti x18, x17, 27
bexti x14, x13, 5
fsgnjx.s f18, f16, f16
csrrs x19, fflags, x0
fcvt.s.l f17, x20, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x19, (x10)
fround.s f17, f18, rmm
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 29
sh3add.uw x16, x19, x13
li x10, 2415919060
c.sw x15, 0(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x19, (x9)
fcvtmod.w.d x14, f15, rtz
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
c.lui x13, 0xfffee
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x16, (x9)
c.addiw x15, -19
fmaxm.s f14, f20, f20
csrrs x17, fflags, x0
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x16, (x8)
srli x20, x15, 42
fmul.s f18, f14, f20, dyn
csrrs x18, fflags, x0
fsgnjn.d f15, f20, f19
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x16
sllw x15, x14, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
flt.d x16, f18, f16
csrrs x20, fflags, x0
c.andi x13, 1
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 0(x11)
slli x19, x19, 5
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x18, x19
c.slli x18, 59
cpop x14, x17
fsqrt.s f15, f15, rtz
csrrs x13, fflags, x0
li x10, 2415919038
lhu x14, 7(x10)
sll x15, x14, x14
c.add x19, x16
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x8)
li x12, 2415919052
sb x18, 2(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x20
fence or, iw
fsgnjn.d f17, f20, f19
csrrs x17, fflags, x0
c.xor x14, x13
bexti x14, x19, 0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x20
fcvt.s.lu f13, x13, dyn
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919047
amomin.d x17, x14, (x11)
c.addw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x17, x17
li x10, 2415919050
amomaxu.d x14, x15, (x10)
remu x18, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x19, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x19
li x11, 2415919050
sb x19, 10(x11)
c.srai x15, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x16
zext.h x16, x14
csrrci x13, dscratch0, 8
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x19, (x10)
li x12, 2415919051
amominu.d x20, x20, (x12)
div x14, x18, x14
fminm.d f19, f13, f16
csrrs x17, fflags, x0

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