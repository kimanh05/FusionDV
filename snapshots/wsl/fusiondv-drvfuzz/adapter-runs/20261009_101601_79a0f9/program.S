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
li x13, 0xc4592139c675abb0
li x14, 0x62b5259d959b7b3
li x15, 0xacce95578276b603
li x16, 0x2f9ff5e398b78ed6
li x17, 0x786f4471a18321e6
li x18, 0xde4cf9737f2ad4b8
li x19, 0xdda561b5042753c
li x20, 0x8c8d3385a7c20bf1
li x8, 0x9a51cffd765ad163
fmv.d.x f13, x8
li x8, 0xb45a0f62d8cc1cd3
fmv.d.x f14, x8
li x8, 0x7d6dfc8cf22fbe04
fmv.d.x f15, x8
li x8, 0xcc52a1d919e6af92
fmv.d.x f16, x8
li x8, 0xfcecbbd12832b7bf
fmv.d.x f17, x8
li x8, 0xcf0222c9ee4d3f42
fmv.d.x f18, x8
li x8, 0x7e297e9ff51facfc
fmv.d.x f19, x8
li x8, 0x8f6c09b7953deba1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84802135b90f2194
sd x10, 0(x9)
li x10, 0x9a8941d251625015
sd x10, 8(x9)
li x10, 0xd8a25688ccbdd3c1
sd x10, 16(x9)
li x10, 0xdbd17326a3416fc
sd x10, 24(x9)
li x10, 0xd114046146fb054d
sd x10, 32(x9)
li x10, 0x614af28d914a466d
sd x10, 40(x9)
li x10, 0xe3e3d87118d02c8
sd x10, 48(x9)
li x10, 0x36c9afcee7aff1c8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7294435283695123492 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x17, f14, f13
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x14, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
fli.s f16, 1.75
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919055
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x13, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x17, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5226292756324480481 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1974173511167678791 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
srl x20, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f18, f20, f19, f19, rne
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f20, f13
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 11
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x18
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 56
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 1(x12)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x18, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x15, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x19, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x17, x14
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x15, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x18, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, rup
csrrs x15, fflags, x0
fltq.s x15, f20, f13
csrrs x14, fflags, x0
li x12, 2415919038
li x18, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x20, (x12)
fltq.s x15, f15, f20
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.tso
fmaxm.d f16, f16, f19
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x17, 1705
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x19, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x20
fence.tso
feq.d x16, f17, f17
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x15, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x13
li x10, 2415919050
li x20, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x19, x15, (x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x19, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 13
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x17
fmaxm.d f19, f18, f17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x17, x20
li x17, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x16, x19, 1814
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x18, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -1463
fminm.s f18, f13, f19
csrrs x18, fflags, x0
fmaxm.d f13, f20, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x19, x20, 126
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x18, (x10)
c.nop
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x16, x13
fminm.s f13, f20, f19
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
fli.d f13, min
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x13, x18
feq.s x13, f14, f14
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x14, x17
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x11)
fltq.d x16, f15, f19
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x18, 62
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x13, (x8)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 51
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -23
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x20, x19, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x13, x16
li x16, -7941739904854268912
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval2, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x16, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x15, x13
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -22
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 48
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 24
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1980
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 15(x8)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 12(x8)
fence r, iorw
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x20, (x10)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x19, x18
fmaxm.s f14, f18, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x19, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x16, 411
csrrwi x17, cycle, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x17, (x8)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x15
feq.d x18, f16, f16
csrrs x15, fflags, x0
fsgnj.s f13, f19, f19
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x19, x20, -645
li x14, -2804368918749836781
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x14
fminm.d f15, f18, f14
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 4(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
bext x18, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x20, x18, 26
fminm.s f17, f18, f17
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1368
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x20, x19, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.s f19, f15, f15, dyn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1256680738 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rmm
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x20, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, mcause, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, rup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919035
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x19, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x17
fence.tso
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
c.li x16, -5
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x14, (x12)
li x8, 2415919044
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x16, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3572108206 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3077613250 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x17, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rdn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x13, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f15, f16, f13, f13, rne
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x16, (x10)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x17, -843
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, dyn
csrrs x15, fflags, x0
c.nop
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x17
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x14, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x15, x13, -1888
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x19
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -30
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x16, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 21
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x19, -1752
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x13, (x12)
li x8, 2415919067
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x16, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x19, x15
c.lui x13, 0x5
fmsub.d f13, f17, f14, f14, dyn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 8
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 24
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -586
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x11, 2415919070
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x15, x19, -879
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x16, x20, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x19, x18, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 63
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x14, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 6(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x13, x19
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 4(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x13, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x16, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x16, f18, f14
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x14, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1426
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 9(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 209490594 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 385434026 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rne
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x20
fdiv.s f13, f14, f14, rmm
csrrs x15, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, dyn
csrrs x14, fflags, x0
li x10, 2415919062
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x19, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x19, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 17
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x20, x15
csrrsi x17, mtval2, 7
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x14
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 5(x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f19, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 4(x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x17, x15, x13
fltq.s x13, f19, f17
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x14, 30
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fmin.d f14, f19, f19
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rdn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x14, 47
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x17, x16
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x20, -1379
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x20, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x15, x15, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
fmin.d f17, f18, f18
csrrs x17, fflags, x0
fsgnjn.d f17, f15, f15
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -2
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
fminm.s f19, f20, f18
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -975
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f18, f17, f15
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x19, x20, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 11
li x19, 6
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x20, x15
fltq.d x15, f20, f16
csrrs x13, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x11)
fsgnjx.d f16, f20, f20
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x18, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x13, x14, x18
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x13, 888832
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x19, 1834
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
and x17, x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rtz
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 1466
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x19, x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x19
fltq.d x13, f13, f18
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x18
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x18, x13
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x18, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x15, 10
li x12, 2415919066
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x17, (x12)
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x14, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x17
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x19, (x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x20
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x19, f17, f13
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x18, x13, 1123
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 4
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x16, x16, x14
fltq.s x18, f20, f13
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x17, x19, 226
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x15, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x13, x16, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -1
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 62
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x14, (x8)
fence.i
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x15, x15
li x12, 2415919049
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x14, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 0(x12)
li x11, 2415919038
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x18
fli.s f15, 0.5
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rmm
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x20
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x19
li x10, 2415919067
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -5535788002401554424 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2201487899274912476 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x20, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 32
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x14, x19, 264
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x17, -1012
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 46
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x16, 1658
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 4(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 13(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 7(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x13, -1462
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 28
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x15, f14, f20
csrrs x17, fflags, x0
li x8, 2415919067
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x13, (x8)
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x14, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x17, x18
fmaxm.d f20, f19, f13
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x20
li x14, 8882242216053933973
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 741
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x19, 435
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 3(x12)
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f14, 2.5
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x17, (x8)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x17, 46
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x18, x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x14, (x11)
fminm.d f14, f15, f18
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x13, f13, f14
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x17, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x18, x17, (x8)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 15(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, dyn
csrrs x20, fflags, x0
li x9, 2415919041
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x16, (x9)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rdn
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x13, (x11)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 11(x8)
fminm.d f16, f14, f17
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 1(x10)
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x15, (x11)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 7(x9)
csrrs x18, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x16
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 13(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 41
fmsub.s f14, f17, f17, f19, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 9(x9)
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 12(x9)
fsgnj.d f15, f14, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3136491368 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x15, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x19
fli.s f17, 256.0
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x17, 54
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x15, fflags, x0
fnmadd.d f14, f16, f14, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 1(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x18, x15
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x17, x16
li x8, 2415919053
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x15, (x8)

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