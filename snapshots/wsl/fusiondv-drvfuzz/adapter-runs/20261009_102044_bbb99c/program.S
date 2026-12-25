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
li x13, 0xd541c2df4f6fd211
li x14, 0x5eb204f7acba0f61
li x15, 0x1412f2807dbce8f
li x16, 0x715b3554df38841f
li x17, 0xb99957a472607b0c
li x18, 0x2c291e8761dfb1ff
li x19, 0xb3bc0a57c04d19d1
li x20, 0x125def0d789da52e
li x8, 0x3d2ac3d04dcdd4dc
fmv.d.x f13, x8
li x8, 0xb3302f257141902a
fmv.d.x f14, x8
li x8, 0x1656e88f44d7992
fmv.d.x f15, x8
li x8, 0x1c738f11b1dba8dd
fmv.d.x f16, x8
li x8, 0xd314845cd41e32ac
fmv.d.x f17, x8
li x8, 0x830bb98c2d62e402
fmv.d.x f18, x8
li x8, 0x4b4b7e5efee82d48
fmv.d.x f19, x8
li x8, 0xa5931cd27e5fdbbf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44ff80623348cb91
sd x10, 0(x9)
li x10, 0xb60d0838a7273c10
sd x10, 8(x9)
li x10, 0xc0e5b4754bebc13e
sd x10, 16(x9)
li x10, 0xcf4fa4cc37396562
sd x10, 24(x9)
li x10, 0xa851d4b632a396ce
sd x10, 32(x9)
li x10, 0xf10fec1629863f86
sd x10, 40(x9)
li x10, 0x1596ba1113c24165
sd x10, 48(x9)
li x10, 0xa7aa16d6412b872e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divuw x20, x13, x19
li x10, 2415919043
c.ld x14, 16(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x19, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x19, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x20, x16
li x12, 2415919052
c.ld x14, 0(x12)
bclri x19, x13, 33
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x13, 878
mul x13, x15, x20
binvi x19, x20, 57
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x11)
divuw x14, x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x14, x16, 1282
fnmsub.d f13, f14, f17, f20, rmm
csrrs x18, fflags, x0
bclr x18, x17, x15
li x12, 2415919039
c.sd x15, 0(x12)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
sh1add x19, x20, x19
li x2, 2415919072
c.swsp x20, 0(sp)
fclass.s x15, f20
csrrs x16, fflags, x0
fltq.d x20, f18, f16
csrrs x16, fflags, x0
li x8, 2415919061
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x19, (x8)
fmadd.d f14, f20, f16, f20, rup
csrrs x17, fflags, x0
clz x13, x17
fnmadd.s f20, f14, f15, f19, rdn
csrrs x20, fflags, x0
li x2, 2415919046
c.swsp x19, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x14, (x10)
fmul.s f14, f19, f14, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srliw x15, x19, 12
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
c.add x17, x19
binv x19, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x13
c.or x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 1647
li x9, 2415919042
lh x19, 13(x9)
fsgnjx.d f16, f18, f19
csrrs x18, fflags, x0
fltq.d x19, f17, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rmm
csrrs x19, fflags, x0
li x12, 2415919049
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x13, (x12)
fsgnjn.d f16, f18, f13
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 32
fcvt.d.lu f18, x18, dyn
csrrs x16, fflags, x0
fmadd.s f16, f15, f17, f15, rmm
csrrs x18, fflags, x0
c.andi x13, -15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x14, fflags, x0
li x10, 2415919064
amoswap.d.aq x18, x16, (x10)
fsqrt.d f19, f19, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x16, (x8)
fsqrt.d f14, f15, rne
csrrs x20, fflags, x0
c.li x13, 27
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x13
sext.b x19, x19
fdiv.d f17, f20, f13, rdn
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x20, x19, 62
fsgnj.s f13, f17, f14
csrrs x17, fflags, x0
fadd.s f17, f14, f16, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x13
add.uw x14, x20, x14
ori x17, x18, 300
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919071
c.lw x13, 12(x9)
rem x13, x17, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x19, x15
mulhu x19, x20, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rmm
csrrs x18, fflags, x0
fcvt.lu.d x16, f17, dyn
csrrs x20, fflags, x0
li x15, 6809411418203024505
csrrw x20, mscratch, x15
fence.tso
c.and x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x14, 1754
divu x20, x17, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
fence.i
lui x16, 73728
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f18, f19, f18
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 2(x10)
fmv.x.w x19, f13
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
c.slli x14, 31
li x11, 2415919034
lh x14, 4(x11)
fle.s x18, f17, f14
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x14, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f18, f16
csrrs x19, fflags, x0
divw x14, x20, x14
li x9, 2415919043
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x17, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 23
cpop x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
clz x19, x20
sext.b x14, x15
fence.tso
c.nop
fsgnj.d f19, f18, f15
csrrs x18, fflags, x0
mulhu x16, x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x20, 39
fsgnj.s f13, f17, f15
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x20
li x9, 2415919046
fsd f18, 13(x9)
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, dyn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x15, (x12)
remuw x13, x20, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1021
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919047
amoadd.d x20, x14, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x15, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x17
fcvtmod.w.d x16, f19, rtz
csrrs x13, fflags, x0
cpop x15, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
max x20, x14, x18
li x10, 2415919061
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x19, (x10)
addw x15, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x20, x16, x16
fminm.s f16, f19, f20
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x15, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 39
fmsub.s f13, f20, f15, f16, dyn
csrrs x17, fflags, x0
c.li x14, -8
c.andi x15, 3
bseti x16, x13, 43
c.addw x15, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x16, x20
srai x20, x18, 41
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x19, x16, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x18, x13
c.addi x14, -26
li x11, 2415919065
amoor.d.aq x15, x16, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x18
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 11(x12)
li x8, 2415919071
amomax.w x20, x19, (x8)
flt.s x18, f16, f16
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f16, f18, f19
csrrs x18, fflags, x0
fminm.s f20, f19, f15
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x14
fround.d f20, f15, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x14, (x10)
li x10, 2415919060
amoadd.d.aqrl x14, x18, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x20, fflags, x0
fmsub.d f17, f20, f20, f15, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
ctzw x16, x13
fnmsub.s f15, f15, f16, f13, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x18
fleq.d x13, f14, f19
csrrs x17, fflags, x0
fli.d f13, 0.4375
csrrs x16, fflags, x0
c.addiw x13, 30
c.li x14, -10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919038
fsw f20, 3(x11)
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1415
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x20, -165
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
fsgnj.s f13, f18, f18
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x20, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
and x17, x18, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x20
fcvt.d.w f13, x16
csrrs x13, fflags, x0
rem x14, x17, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x13, (x10)
fltq.s x14, f18, f19
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x15
add.uw x15, x18, x16
mul x13, x19, x18
lui x15, 290816
li x11, 2415919053
amoxor.w.rl x14, x14, (x11)
fcvt.wu.s x19, f18, dyn
csrrs x14, fflags, x0
fcvt.wu.s x15, f19, rup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x19
orc.b x20, x20
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x15, -1525
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x14, 29
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
fsgnj.d f14, f13, f20
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 2(x12)
fmv.x.w x18, f17
csrrs x18, fflags, x0
srlw x19, x13, x18
fmaxm.d f16, f19, f15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x16, x20, (x8)
li x12, 2415919043
flw f16, 5(x12)
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
andi x13, x19, -51
fli.d f16, 0.625
csrrs x20, fflags, x0
fli.s f14, 128.0
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x9, 2415919035
li x20, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x20, x13, -797
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 8(x10)
divuw x20, x19, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f13, f17, f14, f15, rdn
csrrs x17, fflags, x0
fcvt.lu.s x14, f17, dyn
csrrs x19, fflags, x0
c.andi x15, 10
feq.s x17, f14, f17
csrrs x19, fflags, x0
li x11, 2415919032
fld f18, 12(x11)
csrrs x20, fflags, x0
add.uw x19, x18, x16
fsgnjx.d f19, f19, f17
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x17, x18, (x9)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 10(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f13, f20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f20, x19
csrrs x19, fflags, x0
sext.h x17, x14
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x18, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x14, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3909396869 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2209571942 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x20
fence.i
li x11, 2415919068
fld f20, 9(x11)
csrrs x20, fflags, x0
fltq.d x18, f17, f16
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x16, x15
fcvt.lu.s x13, f18, rne
csrrs x19, fflags, x0
fnmsub.d f15, f18, f15, f15, rne
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
binvi x14, x14, 48
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x14, fflags, x0
fminm.s f20, f20, f14
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x9)
sraw x14, x16, x15
mulhsu x20, x16, x20
bset x13, x20, x16
flt.s x15, f14, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 1(x8)
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x20, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f14, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919044
amomax.w.rl x17, x17, (x9)
c.srli x14, 13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x13, 10
bclr x20, x13, x20
fsgnj.s f20, f20, f14
csrrs x14, fflags, x0
sh2add x16, x17, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x15, 15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x15, x18
fmax.d f18, f20, f13
csrrs x18, fflags, x0
li x10, 2415919034
amoswap.d.aq x18, x16, (x10)
flt.d x20, f13, f13
csrrs x15, fflags, x0
li x11, 2415919068
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x16, (x11)
xor x18, x16, x15
fdiv.d f13, f20, f17, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fleq.s x14, f13, f19
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x13, (x8)
sh2add x20, x20, x13
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 3(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1576
li x8, 2415919058
li x16, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x13, (x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x14, x20, x15
fcvt.wu.d x14, f15, rdn
csrrs x15, fflags, x0
fcvt.wu.s x18, f16, rdn
csrrs x20, fflags, x0
fence.i
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 32
mulhsu x15, x17, x15
csrrci x15, frm, 7
c.srai x14, 59
li x11, 2415919054
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x15, (x11)
fence.i
fltq.d x14, f19, f14
csrrs x19, fflags, x0
li x2, 2415919069
c.ldsp x13, 0(sp)
c.addi16sp sp, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x15, x17, x20
li x9, 2415919067
lh x20, 11(x9)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 3(x10)
fence.i
li x11, 2415919071
c.sd x15, 16(x11)
fnmadd.d f19, f19, f19, f16, dyn
csrrs x13, fflags, x0
fsgnjn.d f19, f14, f16
csrrs x18, fflags, x0
li x12, 2415919034
sd x18, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
fcvt.d.w f20, x20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
sh3add x15, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x16
fcvt.d.wu f16, x20
csrrs x18, fflags, x0
fcvt.l.d x16, f19, rne
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x15, x19
binv x17, x17, x16
bclr x18, x14, x20
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 11(x9)
c.andi x15, -7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x19, (x8)
add x17, x16, x13
subw x14, x15, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 19
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x15, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x18, x17
addi x20, x19, -8
fmadd.s f14, f20, f20, f20, rne
csrrs x18, fflags, x0
li x8, 2415919053
fld f19, 10(x8)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x19, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x9, 2415919061
amoxor.d x20, x13, (x9)
fmin.s f18, f17, f17
csrrs x14, fflags, x0
li x10, 2415919037
lh x17, 0(x10)
li x12, 2415919052
sh x18, 9(x12)
c.sub x14, x13
c.addi16sp sp, 16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x16, x16
rem x15, x18, x20
fclass.d x13, f13
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 2(x10)
li x12, 2415919048
sw x20, 0(x12)
fsgnjn.s f17, f13, f13
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x18, (x8)
fmin.d f20, f17, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919054
sw x20, 5(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 56
or x15, x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, dyn
csrrs x17, fflags, x0
li x8, 2415919064
c.sd x13, 8(x8)
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x13
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 5
fsgnj.d f16, f17, f17
csrrs x19, fflags, x0
li x10, 2415919057
ld x19, 15(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x11, 2415919041
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x13, 24
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x14, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 8(x12)
sext.b x14, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
and x20, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x18
li x10, 2415919069
lhu x18, 16(x10)
zext.h x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x13, x15
subw x13, x18, x15
c.li x18, -24
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, rmm
csrrs x16, fflags, x0
fcvt.d.s f20, f16
csrrs x20, fflags, x0
fmadd.d f19, f17, f18, f14, rtz
csrrs x15, fflags, x0
fmv.d.x f19, x18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 229181812 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3522874480 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6853103075832349178 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4691381057262858860 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919037
lbu x13, 14(x8)
c.li x16, -29
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x16
fround.s f20, f16, rup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x19
fence.i
srli x14, x20, 51
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x13, -1090
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
li x8, 2415919055
amoadd.d x18, x16, (x8)
fmax.s f19, f16, f16
csrrs x15, fflags, x0
xori x16, x16, -1693
or x14, x19, x18
fle.d x14, f18, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x16, 35
fltq.d x13, f15, f17
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x20, fflags, x0
andi x15, x19, 1906
fcvt.s.wu f13, x20, rtz
csrrs x17, fflags, x0
fcvt.l.s x14, f19, rmm
csrrs x19, fflags, x0
csrrci x13, mtval2, 27
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x15
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 4(x11)
fence.i
li x8, 2415919072
c.sd x14, 0(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x14
addw x15, x20, x14
remw x20, x19, x13
remuw x17, x17, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 23
li x12, 2415919060
lb x19, 1(x12)
sext.b x17, x20
fence.i
fleq.d x20, f16, f17
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x20
and x14, x13, x17
ori x18, x19, -1068
fnmadd.d f20, f13, f18, f15, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x13, x17, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rdn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x16
fli.d f13, 0.4375
csrrs x17, fflags, x0
fnmadd.d f14, f20, f14, f18, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x14
fcvt.w.s x14, f13, rdn
csrrs x16, fflags, x0
andi x16, x14, -1912
li x12, 2415919063
sd x19, 1(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x16, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x19, x16
fmin.s f13, f13, f17
csrrs x20, fflags, x0
ctz x17, x18
fmv.x.w x15, f15
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
fnmadd.d f14, f15, f19, f14, dyn
csrrs x15, fflags, x0
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
andi x15, x17, 1515
li x10, 2415919045
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x17, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x20, x17, 62
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x20, x16
li x12, 2415919065
fld f18, 15(x12)
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -27
li x10, 2415919072
c.sw x15, 4(x10)
fclass.d x16, f20
csrrs x17, fflags, x0
xor x13, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
or x13, x13, x13
bset x17, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 39
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x12)
csrrs x19, fflags, x0
sext.h x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 3
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x13, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x20, (x10)
fadd.s f20, f15, f19, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rdn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x18, fflags, x0
li x10, 2415919033
sd x16, 12(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x11)
fleq.s x20, f16, f20
csrrs x19, fflags, x0
li x11, 2415919058
amominu.w.rl x14, x17, (x11)
fdiv.s f15, f15, f19, dyn
csrrs x17, fflags, x0
fmul.d f15, f14, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 16(x9)
froundnx.s f14, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x14, (x9)
fmin.d f19, f17, f17
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x17, x15, x20
c.lui x13, 0x13
fcvt.l.d x19, f20, rne
csrrs x18, fflags, x0
li x2, 2415919062
c.ldsp x17, 0(sp)
c.ebreak
fmaxm.s f19, f18, f14
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 1884
zext.h x15, x17
lui x18, 1003520
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x17, x14, x15
mulhsu x20, x16, x16
csrrci x17, frm, 20
fsgnjn.s f17, f19, f20
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x18, x14
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x14, f15
csrrs x13, fflags, x0
li x12, 2415919049
amoswap.d.rl x17, x19, (x12)
froundnx.s f13, f20, rtz
csrrs x18, fflags, x0
fcvt.s.lu f13, x14, rup
csrrs x13, fflags, x0
fcvt.s.w f17, x13, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x17, x16
slli x14, x15, 31
clzw x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 7
fmin.d f14, f15, f15
csrrs x13, fflags, x0
fleq.s x18, f19, f19
csrrs x17, fflags, x0
li x8, 2415919062
amoor.w.aq x16, x15, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 38
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919059
fsd f20, 8(x10)
csrrs x20, fflags, x0
fmaxm.s f19, f16, f16
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x19, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x18, x19
flt.s x13, f16, f17
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x16, x15
fmul.s f19, f17, f20, rmm
csrrs x16, fflags, x0
fcvt.d.w f15, x19
csrrs x18, fflags, x0
binvi x18, x20, 3
fence.i
li x10, 2415919066
ld x20, 15(x10)
li x2, 2415919072
c.swsp x14, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 5
fsqrt.d f16, f14, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x9, 2415919039
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x11, 2415919060
lw x14, 3(x11)
xori x18, x17, 95
fence ow, i
fcvt.d.s f15, f14
csrrs x14, fflags, x0
fleq.s x13, f13, f20
csrrs x14, fflags, x0
li x8, 2415919061
amomaxu.w.aqrl x14, x16, (x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 14(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x15, (x10)
c.or x15, x15
fmaxm.s f16, f19, f13
csrrs x16, fflags, x0
fmsub.s f16, f20, f19, f16, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
xor x18, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x19, 22
li x13, 1 # SDModel boundary_value: integer boundary operand
add x16, x13, x17
flt.d x13, f15, f19
csrrs x17, fflags, x0
li x11, 2415919061
amominu.w.rl x18, x18, (x11)
min x15, x14, x19
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x14, fflags, x0
sext.h x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x13, fflags, x0
li x15, 1170030708705465342
csrrc x19, cycle, x15
sh1add x16, x20, x17
mul x14, x19, x15
fnmadd.s f15, f18, f14, f18, dyn
csrrs x20, fflags, x0
minu x18, x20, x13
fcvt.s.d f13, f17, rne
csrrs x14, fflags, x0
fence.i
li x11, 2415919036
lbu x16, 6(x11)
fmv.w.x f17, x16
csrrs x18, fflags, x0
fleq.d x16, f15, f13
csrrs x13, fflags, x0
li x10, 2415919068
fsd f19, 2(x10)
csrrs x13, fflags, x0
fli.d f18, 32768.0
csrrs x15, fflags, x0
fmsub.d f14, f15, f18, f20, dyn
csrrs x17, fflags, x0
fdiv.s f18, f17, f17, dyn
csrrs x20, fflags, x0
mulw x13, x16, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x16, x18, 55
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x14, (x8)
fnmadd.s f16, f20, f16, f17, dyn
csrrs x19, fflags, x0
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x14, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x16
sext.b x15, x18
li x12, 2415919047
amomaxu.w.aqrl x15, x16, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x13, fflags, x0
li x8, 2415919047
sh x17, 12(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x17
slli.uw x14, x13, 9
fltq.s x18, f18, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 10
fcvt.s.d f13, f20, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x15
slt x13, x19, x20
li x12, 2415919060
sb x16, 13(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x15, x18
fclass.d x16, f13
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x20, (x11)
csrrci x17, cycle, 31
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x20
fcvt.wu.d x15, f17, rmm
csrrs x17, fflags, x0
fle.d x17, f13, f14
csrrs x14, fflags, x0
lui x14, 356352
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x15, f19, rtz
csrrs x14, fflags, x0
c.li x14, 5
fnmsub.s f16, f14, f15, f14, rmm
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x14
remu x18, x17, x13
fmin.d f17, f17, f17
csrrs x14, fflags, x0
div x20, x15, x18
li x11, 2415919054
lbu x15, 13(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x10, 2415919033
amoxor.d.aqrl x19, x20, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919072
sd x20, 8(x9)
mulw x16, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x18, -135
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x15, x13, x14
cpopw x20, x19
li x13, 0
csrrs x13, mcause, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
max x14, x19, x19
fround.d f20, f17, rdn
csrrs x16, fflags, x0
sh2add.uw x13, x15, x13
li x8, 2415919064
amoxor.d.rl x18, x17, (x8)
or x15, x17, x13
li x2, 2415919064
c.sdsp x13, 8(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
cpopw x18, x18
li x11, 2415919040
amominu.d x20, x17, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x18, x19, x17
addi x19, x15, 935
li x18, 0 # SDModel boundary_value: integer boundary operand
and x13, x18, x15
remw x14, x16, x20
fence.i
c.srli x13, 42
fcvt.d.l f20, x15, dyn
csrrs x20, fflags, x0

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