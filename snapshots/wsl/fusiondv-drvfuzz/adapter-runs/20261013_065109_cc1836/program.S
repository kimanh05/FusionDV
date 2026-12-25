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
li x13, 0x6857ad9efcc8aa1d
li x14, 0x3baa62a1dc7ad2dc
li x15, 0x53ba8dde5e31be88
li x16, 0xf02583278a586ee5
li x17, 0xa3f781b4605618b3
li x18, 0x429e6486b3ece73e
li x19, 0x740830539216b02
li x20, 0x3fcb18bea0578d7f
li x8, 0xe6f44da1c809c249
fmv.d.x f13, x8
li x8, 0x3173fd4a68eb1ac2
fmv.d.x f14, x8
li x8, 0x1e9e5e2a4ddd754
fmv.d.x f15, x8
li x8, 0x1fa14690ae515759
fmv.d.x f16, x8
li x8, 0x9fe088a351679cce
fmv.d.x f17, x8
li x8, 0xb46d61463bbeaf29
fmv.d.x f18, x8
li x8, 0xd0554cb67720a72d
fmv.d.x f19, x8
li x8, 0xfca73c69669a5e39
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c4e675eeab6b4b4
sd x10, 0(x9)
li x10, 0x72c92be4391f4b6c
sd x10, 8(x9)
li x10, 0xaacb4c5af9fc072a
sd x10, 16(x9)
li x10, 0xfc069f2c3d0a8148
sd x10, 24(x9)
li x10, 0xb385b4f986be1dc5
sd x10, 32(x9)
li x10, 0x1cfb305700b94edd
sd x10, 40(x9)
li x10, 0x8730e25466a4341a
sd x10, 48(x9)
li x10, 0x7ba9de9d58f1b7e6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x20, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x16, 46
fltq.d x13, f15, f15
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f15, f20, f14, f14, dyn
csrrs x13, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 3(x12)
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x13, (x12)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x19, (x10)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x9)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rtz
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x17, -1255
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f16, f19, f19
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x20, x14, -21
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x20, x13, 47
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x13, x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x19
lui x13, 843776
fli.d f17, 0.375
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 7(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x14, 1332
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x15, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 63
li x11, 2415919047
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x18, (x11)
fminm.d f15, f15, f13
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x15, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 42
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 13(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2995256439 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 825038195 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x20, x16
li x12, 2415919050
li x15, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x17, (x12)
fence ior, ow
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x14, x14
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 14(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
min x13, x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x14, -1219
li x11, 2415919051
li x13, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x11)
li x13, 915047901319008238
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x17, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 42
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x17, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
c.li x20, -21
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x17, -351
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 791944827 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4284162216 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f18, f17, f17
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 6(x8)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x15, x16, 0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence.i
li x9, 2415919056
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x16, (x9)
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 6(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x19, 41
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x13, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fadd.s f19, f16, f16, dyn
csrrs x20, fflags, x0
fmaxm.d f17, f19, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f15, f19, f19
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x20, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 22
fltq.s x14, f19, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x18, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x18, x13, -1737
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x13
fence.i
csrrsi x14, instret, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f18, f15
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x17
fmul.d f16, f19, f19, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x17, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
add x18, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x19, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
add x20, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 21
li x17, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x10)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f19, f13, f13
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x14, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x14, 43
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x20, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x20, (x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x10)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x17, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x15, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x20
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x19, x14
fli.d f18, 65536.0
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 1512
fence.i
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 57
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x17, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.s x15, f14, f14
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rne
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x17
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x9)
csrrsi x20, fflags, 16
fmaxm.s f19, f16, f17
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x17, -407
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x9)
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x19, x14, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x13, 315
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x14
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x20
li x12, 2415919032
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x17, (x12)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 4(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x17, (x10)
li x12, 2415919069
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x19, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x15, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 12(x8)
csrrs x16, fflags, x0
fmax.d f16, f19, f19
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x13, 1006
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -4
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 37
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x17, (x11)
li x8, 2415919063
li x20, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x18, (x8)
fmadd.d f18, f19, f19, f19, rdn
csrrs x20, fflags, x0
fminm.d f15, f14, f18
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x19, f19, f13
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x18, -1421
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x19
c.lui x13, 0xfffee
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 5(x8)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x14, x17, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x20
fmaxm.s f18, f14, f20
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rup
csrrs x15, fflags, x0
fence.tso
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 3(x12)
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x15, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x16
fdiv.s f13, f15, f15, rne
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f13, f14, f14
csrrs x18, fflags, x0
fleq.d x17, f15, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f18, f18
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 52
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x17, x13, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x19, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rdn
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x16
fli.s f18, 65536.0
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x20, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x20, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x19
lui x15, 942080
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x13, 679936
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x19, x16
fli.s f20, 256.0
csrrs x20, fflags, x0
fltq.s x17, f19, f16
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 43
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 52
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x17, 44
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x14
c.lui x14, 0x5
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x17, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x18, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x19, x20, 709
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 16(x9)
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x17
fence rw, orw
c.li x17, -11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x16, x13
fminm.s f14, f19, f14
csrrs x19, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x20, x18, x14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x9, 2415919063
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x13, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919042
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x16, (x8)
li x10, 2415919041
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x20, (x10)
fence rw, or
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f18, f19, f19, f14, rne
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 10(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x20, (x9)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x18
fle.s x14, f17, f17
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 1(x10)
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bext x19, x17, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x14, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x15, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x18, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x17, 791
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x14, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x16, 62
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x17, 44
fltq.d x15, f19, f16
csrrs x14, fflags, x0
fence.i
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rmm
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 6(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x19, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x15, x18, 1846
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f19, f19, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x14, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x14, x19, 309
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x19, x14
c.li x20, 21
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 25
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 48
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 16(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, instret, 16
fmsub.s f17, f14, f15, f15, rtz
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 31
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f13, f17, f17, f13, dyn
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 6(x9)
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1748
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 40
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 33
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919040
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x14, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x16, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 14
li x19, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
fence.i
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
or x20, x15, x20
fence ow, r
fnmsub.s f13, f18, f18, f14, dyn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x19
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x16, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x19, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x18, x17, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x19
fleq.d x20, f19, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x19, 56
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 15(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 7(x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x12)
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x13, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -31
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x14, x19, x15
fence.tso
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x15, 7638390961095081397
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
add x17, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x17
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 15(x11)
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x17, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x15, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x16, 56
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3714547788172973042 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5001366874676810192 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 40
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 32
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, dyn
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x17, 491
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x15
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -1151
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 3(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 15(x9)
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 5
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x18, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x14, x17, x18
fnmsub.s f20, f20, f19, f19, rmm
csrrs x13, fflags, x0
fli.s f16, -1.0
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x18, 1232
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x10, 2415919033
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x19, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
fence.tso
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 1865
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x15
li x8, 2415919040
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x8)
li x17, 1141518476
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x20, dcsr, x17
fltq.d x18, f14, f20
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x19, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x20
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 7(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x20, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x19, 1
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 0
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x17, x18, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x14
fdiv.d f13, f15, f15, dyn
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x13, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x18, 1837
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x20, x14
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rdn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x18, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x20, x13
fence.tso
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -104
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x16, x17, 32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x13, (x10)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x13, x13, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x20
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 7(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x15, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x17, 815
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x14, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rne
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x16, x18, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 28
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x17, x20
lui x15, 593920
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x17, x20, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x16, x13, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7420522296797004474 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5472460558979710874 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 14(x12)
li x10, 2415919061
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x14, (x10)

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