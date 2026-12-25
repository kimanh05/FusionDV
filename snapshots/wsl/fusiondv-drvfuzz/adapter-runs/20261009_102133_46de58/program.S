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
li x13, 0xe1950298b71341a6
li x14, 0xfbb4290bc7cfb73c
li x15, 0x81afd3747b490cb8
li x16, 0x85c46ffc31d532f
li x17, 0xfeda8bdf9f2a7dae
li x18, 0x5351476d32401cf8
li x19, 0xcc4a339fab98fba4
li x20, 0x472cd4c2c20eb474
li x8, 0xc513067f30265128
fmv.d.x f13, x8
li x8, 0x531c70753f1fd3f3
fmv.d.x f14, x8
li x8, 0xd52248db2aafdbd7
fmv.d.x f15, x8
li x8, 0xfcaf3aaa55c1f788
fmv.d.x f16, x8
li x8, 0xf0965d2443c28b4e
fmv.d.x f17, x8
li x8, 0x31d9b4b031036615
fmv.d.x f18, x8
li x8, 0x7c97568afbbc3d40
fmv.d.x f19, x8
li x8, 0x1a92affc23c8d556
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x98ae4447e3ac83d
sd x10, 0(x9)
li x10, 0x78ce9abfc3d76b45
sd x10, 8(x9)
li x10, 0x5be9d6f2eab35afa
sd x10, 16(x9)
li x10, 0xcd832a17f98fe74c
sd x10, 24(x9)
li x10, 0xd71c8416a1a84f76
sd x10, 32(x9)
li x10, 0xa8dd99bec319b6e5
sd x10, 40(x9)
li x10, 0xe1c25203593fc662
sd x10, 48(x9)
li x10, 0xbc454b537177d219
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x16, 21
c.ebreak
fli.d f16, 0.375
csrrs x17, fflags, x0
c.ebreak
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x20
c.ebreak
fminm.d f16, f14, f15
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x16
sraw x20, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x15, x19, -172
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919046
amomaxu.w.aq x18, x20, (x11)
fmul.s f14, f16, f18, dyn
csrrs x17, fflags, x0
fminm.s f14, f20, f18
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x19, x14, x18
fence.i
li x9, 2415919062
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x19, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x16
fnmsub.d f17, f15, f16, f19, dyn
csrrs x20, fflags, x0
fsgnjn.d f15, f20, f15
csrrs x17, fflags, x0
fence ir, w
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x18, f17, f13
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x16
bset x20, x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x16, x14
fmv.d.x f17, x14
csrrs x14, fflags, x0
div x16, x19, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x8)
fsgnj.s f19, f16, f20
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x14, x17
slliw x17, x13, 0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x9)
li x12, 2415919050
amoswap.w.aqrl x18, x13, (x12)
cpopw x17, x20
fltq.d x15, f19, f18
csrrs x15, fflags, x0
fcvt.lu.s x14, f15, rmm
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 10(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x14, -1180
c.addiw x19, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x19, x18, -117
ori x15, x18, 737
li x18, 19
csrrs x17, fflags, x18
fmul.d f18, f14, f13, rtz
csrrs x17, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 15
fcvt.s.lu f19, x20, rmm
csrrs x19, fflags, x0
li x18, 107
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, fcsr, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
fmv.d.x f13, x16
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x15, time, 11
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4855092215385925923 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3110827349022190942 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f15, f17
csrrs x17, fflags, x0
fence.i
li x12, 2415919044
amomax.d.rl x13, x16, (x12)
fence.i
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x20, x14, -1458
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x16, (x9)
fadd.s f13, f20, f20, rdn
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 13(x9)
lui x19, 81920
addi x19, x16, 761
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x14, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
cpop x13, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x13
li x9, 2415919036
sd x17, 10(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x16
fltq.d x13, f16, f14
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x17
li x12, 2415919056
fld f20, 15(x12)
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x20, (x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x20, x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x19
fltq.d x17, f20, f17
csrrs x17, fflags, x0
sh1add x14, x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x18, (x9)
fcvt.s.lu f15, x19, rup
csrrs x13, fflags, x0
froundnx.s f17, f16, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f13, f15, rdn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x18
maxu x13, x16, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
sraw x18, x13, x17
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
fcvt.s.wu f17, x16, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x18, x18
fltq.s x18, f16, f20
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
bexti x18, x16, 16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
fsgnjn.s f19, f14, f14
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 1
c.addw x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
c.li x16, 24
fsgnj.d f14, f13, f17
csrrs x17, fflags, x0
fle.s x14, f20, f20
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 55
fmsub.s f14, f18, f13, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919069
lh x13, 15(x10)
clz x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x16, 35
fsgnjn.s f18, f13, f18
csrrs x18, fflags, x0
fmax.s f16, f14, f20
csrrs x13, fflags, x0
li x8, 2415919069
amoor.w x14, x13, (x8)
fcvt.wu.d x14, f20, rtz
csrrs x20, fflags, x0
fence ir, io
ori x20, x20, 1780
srlw x18, x16, x18
fdiv.d f16, f19, f20, dyn
csrrs x17, fflags, x0
fsgnj.s f18, f19, f19
csrrs x14, fflags, x0
froundnx.d f18, f19, rmm
csrrs x17, fflags, x0
fcvt.lu.d x13, f16, dyn
csrrs x18, fflags, x0
slti x13, x19, -1651
li x13, 1 # SDModel boundary_value: integer boundary operand
add x14, x13, x20
bclr x13, x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919047
c.sw x13, 16(x11)
remuw x20, x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
clzw x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f16, f19, f18, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x14, (x10)
binv x19, x17, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x16, x16, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
fmax.d f19, f16, f17
csrrs x14, fflags, x0
c.li x13, 11
fclass.s x18, f13
csrrs x15, fflags, x0
li x11, 2415919034
sw x14, 15(x11)
binv x16, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
bseti x14, x15, 5
fence iw, or
sraiw x18, x13, 28
sh1add x17, x14, x16
fclass.d x13, f14
csrrs x18, fflags, x0
li x9, 2415919060
sd x13, 12(x9)
fmin.s f14, f17, f17
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x14, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 39
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
fence.i
fmadd.s f15, f13, f17, f20, rdn
csrrs x17, fflags, x0
sext.b x13, x17
c.mv x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x20
li x12, 2415919040
lwu x18, 9(x12)
li x10, 2415919069
sw x14, 16(x10)
fsqrt.d f19, f14, rup
csrrs x20, fflags, x0
li x8, 2415919061
amoor.d.aq x16, x16, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x17, 274432
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x16, -1832
fcvt.d.wu f18, x13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 16(x11)
csrrs x15, fflags, x0
fli.s f17, 4.0
csrrs x16, fflags, x0
sra x13, x17, x18
fle.s x19, f19, f13
csrrs x14, fflags, x0
li x2, 2415919060
c.ldsp x18, 0(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x19, x13
c.or x13, x15
clzw x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x13, x18, x19
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 12(x8)
fleq.d x18, f16, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033
amoadd.w.aq x19, x18, (x11)
bext x17, x15, x13
feq.s x14, f16, f17
csrrs x13, fflags, x0
fsgnj.s f14, f20, f13
csrrs x19, fflags, x0
rem x20, x19, x16
mul x19, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x16
ori x16, x13, 579
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x14, 30
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x19, (x10)
li x11, 2415919066
amoor.d.aqrl x14, x19, (x11)
fsgnjn.s f15, f18, f17
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
or x13, x20, x15
sh3add x13, x13, x20
li x10, 2415919070
c.lw x13, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2476176715 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3701880289 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x15, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli.uw x16, x19, 30
clz x17, x20
max x14, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0x4
c.nop
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x15, 52
fmv.x.d x16, f16
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x17, x16, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x15
li x19, -984365136578486816
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x19
fclass.s x18, f14
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x13, (x8)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 5(x12)
c.mv x19, x15
binvi x13, x20, 8
fsub.d f19, f13, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x15, x18
fmsub.d f18, f19, f19, f17, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x12, 2415919041
lw x17, 15(x12)
sh3add x17, x18, x17
fmaxm.d f17, f17, f13
csrrs x18, fflags, x0
fmax.d f19, f17, f17
csrrs x14, fflags, x0
rem x13, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
max x14, x15, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
sltiu x16, x13, -412
li x12, 2415919035
li x17, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x19, (x12)
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x16, f16, f19
csrrs x14, fflags, x0
sext.b x16, x15
add x16, x13, x15
divu x14, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x16, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -940
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x16
fmsub.s f14, f17, f13, f14, dyn
csrrs x16, fflags, x0
fmv.w.x f15, x14
csrrs x13, fflags, x0
fence.tso
fsgnjn.s f14, f17, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919055
c.sdsp x20, 8(sp)
fsgnjn.d f17, f20, f20
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1368
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 52
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x18, x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919047
c.ld x15, 8(x9)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x14
fmv.x.d x14, f15
csrrs x15, fflags, x0
fmul.d f14, f16, f16, rdn
csrrs x19, fflags, x0
fmadd.d f20, f18, f19, f18, rup
csrrs x16, fflags, x0
c.ebreak
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x19
fence.i
ctzw x15, x16
divu x14, x15, x16
fnmsub.s f13, f20, f20, f20, dyn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x16, (x12)
addi x16, x20, -834
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x16, x20, 19
li x9, 2415919034
amomaxu.d x17, x17, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x20, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 13(x8)
add x18, x13, x20
fsgnjx.s f19, f19, f19
csrrs x20, fflags, x0
c.addiw x14, 31
li x10, 2415919039
sh x20, 9(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 900677771 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3161669255 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919045
amoor.w.aq x20, x15, (x10)
li x10, 2415919037
lwu x14, 0(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 52
li x9, 2415919040
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x13, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919058
ld x17, 0(x10)
li x9, 2415919061
c.lw x13, 8(x9)
fleq.d x20, f19, f16
csrrs x13, fflags, x0
c.addw x15, x14
fltq.s x16, f16, f17
csrrs x17, fflags, x0
ori x13, x19, -1730
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f15, f13, f13, dyn
csrrs x20, fflags, x0
fmadd.s f16, f18, f17, f18, dyn
csrrs x16, fflags, x0
add x15, x20, x20
li x12, 2415919054
lwu x18, 5(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x16, 2032
ctz x13, x18
fleq.s x15, f20, f19
csrrs x13, fflags, x0
li x11, 2415919058
lb x13, 6(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x13, 18
fcvt.l.d x18, f13, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x12)
fmsub.d f14, f20, f14, f13, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x14, x15, x18
fclass.s x13, f18
csrrs x14, fflags, x0
sltu x14, x17, x18
sllw x13, x14, x14
fcvt.s.wu f15, x15, dyn
csrrs x17, fflags, x0
fli.d f17, 1.75
csrrs x14, fflags, x0
c.mv x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x16
feq.d x17, f16, f16
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.s x20, f18, rtz
csrrs x19, fflags, x0
bseti x19, x16, 5
max x16, x18, x16
fmin.d f19, f18, f19
csrrs x20, fflags, x0
fsub.d f17, f17, f14, rup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
fmax.s f20, f13, f19
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x17, (x12)
li x2, 2415919070
c.ldsp x17, 16(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x19, x18, -1984
fli.s f14, 0.3125
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x15, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x19, 909
fence.i
sub x14, x20, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x20, f16, f20
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 8
li x8, 2415919053
amoand.d x15, x16, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x19, x16
froundnx.s f20, f19, rdn
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 15(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rmm
csrrs x16, fflags, x0
sh3add.uw x18, x20, x20
li x13, 1021272448373837640
csrrc x13, cycle, x13
fli.d f15, 0x1.0p-4
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x14, fflags, x0
li x11, 2415919044
amominu.d.aq x15, x20, (x11)
sext.b x16, x20
li x12, 2415919039
amoadd.w.rl x18, x18, (x12)
sltu x20, x17, x15
fminm.s f16, f18, f16
csrrs x13, fflags, x0
fminm.d f14, f15, f17
csrrs x16, fflags, x0
li x8, 2415919038
amoswap.w.aq x14, x16, (x8)
fli.d f19, 32768.0
csrrs x15, fflags, x0
sraiw x17, x20, 3
fmin.s f13, f20, f14
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x19
sh2add x20, x18, x13
li x8, 2415919034
fsw f17, 3(x8)
csrrs x20, fflags, x0
c.li x16, -28
fence.i
mulhu x13, x20, x13
fsgnjn.d f18, f14, f19
csrrs x18, fflags, x0
fadd.s f15, f20, f18, rne
csrrs x20, fflags, x0
fleq.d x15, f17, f19
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x18, x14, -295
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x19, x17
add.uw x14, x18, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x17, -786
li x10, 2415919048
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x16, (x10)
fcvt.d.l f18, x13, rup
csrrs x18, fflags, x0
li x10, 2415919034
c.ld x13, 8(x10)
fmin.s f18, f13, f17
csrrs x14, fflags, x0
lui x14, 1028096
fadd.d f19, f15, f13, rup
csrrs x15, fflags, x0
fcvt.wu.s x16, f20, rup
csrrs x13, fflags, x0
fnmadd.s f17, f13, f18, f20, rdn
csrrs x13, fflags, x0
fcvt.s.l f19, x15, rmm
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -28
rem x17, x19, x13
li x12, 2415919048
fld f13, 16(x12)
csrrs x18, fflags, x0
fcvt.l.s x16, f15, rdn
csrrs x20, fflags, x0
li x8, 2415919058
flw f15, 3(x8)
csrrs x15, fflags, x0
c.addi x13, -9
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rdn
csrrs x13, fflags, x0
fcvt.wu.d x19, f18, dyn
csrrs x13, fflags, x0
sra x20, x20, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f19, f19, f20, f16, rdn
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1520478697379199345 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1729364801272740228 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x17, x16, x15
c.or x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 25
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fsqrt.s f19, f19, dyn
csrrs x18, fflags, x0
slti x19, x13, 243
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919058
sw x18, 15(x8)
orc.b x20, x17
mulhu x16, x19, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x17, (x10)
c.sub x13, x14
feq.s x18, f15, f20
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rup
csrrs x19, fflags, x0
li x8, 2415919035
amoadd.d.aq x17, x15, (x8)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 10(x9)
li x12, 2415919032
flw f13, 14(x12)
csrrs x19, fflags, x0
sra x18, x18, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x15, x19, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.d f16, f20, dyn
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f19, x19, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x15
fleq.s x13, f17, f15
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
fcvt.l.d x14, f15, dyn
csrrs x13, fflags, x0
bseti x17, x14, 54
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x14
ctzw x17, x13
sll x13, x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x17, x17
c.mv x20, x13
c.addw x15, x14
c.srai x15, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 13(x10)
binv x15, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x16, 12
fleq.d x14, f19, f19
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
sraw x18, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f19, f15, f14
csrrs x16, fflags, x0
fmv.d.x f17, x20
csrrs x13, fflags, x0
fcvt.s.lu f20, x17, dyn
csrrs x15, fflags, x0
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x12, 2415919045
amomax.w x15, x15, (x12)
fminm.s f18, f13, f20
csrrs x17, fflags, x0
sltiu x15, x16, -525
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x10)
li x8, 2415919065
amomax.d.aq x13, x20, (x8)
c.add x17, x19
fcvt.d.s f13, f13
csrrs x16, fflags, x0
fcvt.l.s x17, f13, rdn
csrrs x16, fflags, x0
maxu x16, x20, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x19, x20, x17
ctz x20, x18
sub x16, x20, x15
fsgnjn.d f19, f19, f14
csrrs x13, fflags, x0
maxu x15, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f14, f15
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.ebreak
sh2add x19, x15, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x11)
csrrs x13, fflags, x0
fcvt.l.d x14, f17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x18, x19
subw x13, x14, x18
xori x14, x18, -1005
fadd.d f20, f13, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x18, (x9)
add x20, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x14, 311
fence.i
fence.i
fmaxm.d f15, f18, f16
csrrs x16, fflags, x0
c.li x15, 20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x19, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x16, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
fmsub.d f19, f13, f13, f17, rmm
csrrs x20, fflags, x0
li x8, 2415919069
amoadd.d.aqrl x19, x16, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x13, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x16, x14
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x13, (x8)
bseti x15, x17, 27
c.addw x14, x14
flt.d x16, f14, f18
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x13, x14
fence.i
li x9, 2415919037
amominu.d.rl x15, x13, (x9)
add.uw x19, x14, x20
fmin.s f20, f15, f19
csrrs x15, fflags, x0
c.ebreak
fmv.d.x f15, x18
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x13, x18
mulw x15, x17, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x13, (x11)
fsqrt.s f20, f19, rmm
csrrs x15, fflags, x0
mulhsu x15, x15, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 10
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x17, (x12)
fence.i
fcvt.s.lu f13, x20, rne
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x17, f13, f19
csrrs x13, fflags, x0
fmv.w.x f17, x17
csrrs x13, fflags, x0
fminm.d f18, f15, f13
csrrs x15, fflags, x0
li x11, 2415919070
amoadd.w.aq x20, x15, (x11)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 1(x12)
fence.i
li x12, 2415919065
fld f14, 4(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x14, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 2415919049
c.sd x14, 16(x8)
fmin.s f16, f16, f16
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x14, (x8)
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x13, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x14, (x10)
divw x20, x20, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fmin.s f14, f20, f20
csrrs x17, fflags, x0
c.srai x15, 2
li x10, 2415919046
amomin.w.rl x14, x16, (x10)
li x12, 2415919055
sd x15, 3(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
c.nop
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x20, 56
fdiv.d f17, f15, f17, dyn
csrrs x18, fflags, x0
slti x13, x18, -1179
li x8, 2415919049
c.lw x14, 0(x8)
fadd.s f18, f19, f19, rdn
csrrs x15, fflags, x0
sh3add.uw x17, x16, x18
fli.d f16, 0x1.0p-7
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x13
li x10, 2415919072
amoor.w.aq x20, x14, (x10)
divuw x14, x14, x15
fmv.w.x f16, x13
csrrs x20, fflags, x0
fadd.s f17, f18, f16, dyn
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x17
remuw x17, x15, x19
fle.d x13, f19, f14
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919053
amomin.w.rl x14, x15, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x16, x15, x16
cpop x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x14, x16
li x2, 2415919060
c.lwsp x14, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
add x15, x13, x19
li x9, 2415919042
sd x19, 7(x9)
fcvt.d.wu f20, x20
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919040
amoxor.d.aqrl x13, x15, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x15
sh2add.uw x15, x13, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 16(x9)
li x8, 2415919067
c.lw x15, 4(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 30
li x9, 2415919070
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x17, (x9)
bclri x18, x14, 55
li x11, 2415919052
sb x15, 4(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
sra x18, x20, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x18
fle.s x20, f18, f15
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f15, f14, rup
csrrs x15, fflags, x0
fmsub.d f20, f15, f15, f14, dyn
csrrs x13, fflags, x0
fsub.d f17, f18, f20, rne
csrrs x16, fflags, x0
remw x13, x14, x20
fmsub.s f17, f18, f19, f15, rne
csrrs x18, fflags, x0
fmsub.d f19, f17, f17, f13, dyn
csrrs x13, fflags, x0
sh1add x17, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 1119
li x11, 2415919046
amomin.d.aq x14, x16, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x16, (x8)
sh2add.uw x16, x20, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x13, f13, dyn
csrrs x18, fflags, x0
mulh x20, x14, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x17, -1202
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x13, (x9)
li x12, 2415919061
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x19, (x12)
c.xor x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f15, f15, f18, f18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f17, f16, rne
csrrs x20, fflags, x0
fsub.d f20, f17, f14, rup
csrrs x15, fflags, x0
fmadd.d f18, f17, f19, f17, dyn
csrrs x16, fflags, x0
fmsub.d f20, f20, f20, f15, rup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x15
fcvt.lu.s x14, f13, dyn
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x16
xori x16, x15, -145
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x11)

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