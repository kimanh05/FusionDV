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
li x13, 0x798b87ce1e75a484
li x14, 0xcb3fe6667e8b49be
li x15, 0x445a1b0d9e557990
li x16, 0x432e372217ceb55d
li x17, 0x798571807c94e9ce
li x18, 0x14a286d4e45d63ff
li x19, 0x1708cbe20eda583b
li x20, 0x7aa7a30ad7954bb8
li x8, 0xc832330fcf626d3e
fmv.d.x f13, x8
li x8, 0x9a7cf507edafed6
fmv.d.x f14, x8
li x8, 0x2c5645523432e8f2
fmv.d.x f15, x8
li x8, 0xcd791a3d74fadedd
fmv.d.x f16, x8
li x8, 0x4a6f2ef5d609e240
fmv.d.x f17, x8
li x8, 0x3dc5b8fe45ae995c
fmv.d.x f18, x8
li x8, 0x8aac81c5c81ee80
fmv.d.x f19, x8
li x8, 0x4f71a16a140f1c50
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6250566411232e9c
sd x10, 0(x9)
li x10, 0xfbc8df8f191201f1
sd x10, 8(x9)
li x10, 0xa1133a90db90e0a2
sd x10, 16(x9)
li x10, 0xf8372bc75d91f8b
sd x10, 24(x9)
li x10, 0x131e459df73754e4
sd x10, 32(x9)
li x10, 0x35783ba700e59a8a
sd x10, 40(x9)
li x10, 0xf30c5cbb126c0289
sd x10, 48(x9)
li x10, 0x7c04aea4f202b324
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
minu x19, x20, x20
li x10, 2415919065
lb x19, 14(x10)
zext.h x18, x15
fsgnjn.s f18, f16, f16
csrrs x20, fflags, x0
c.addw x13, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f15, f20, f13
csrrs x13, fflags, x0
fmaxm.s f19, f14, f16
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x17, fflags, x0
sh1add.uw x15, x15, x15
fcvt.s.d f19, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919070
amoor.w x19, x15, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -612
c.lui x20, 0x6
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x19, x17
fmaxm.d f15, f16, f19
csrrs x19, fflags, x0
fsgnj.d f16, f18, f18
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
min x13, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x13, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f13, f19, f16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
srl x19, x17, x16
fadd.d f17, f17, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x15, x16, (x12)
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x14, (x8)
fmsub.d f15, f20, f15, f15, rup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x14, x18, x19
sh1add.uw x20, x17, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x16, (x10)
fcvt.s.lu f14, x16, rtz
csrrs x18, fflags, x0
li x12, 2415919037
amoor.w.aqrl x19, x20, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
remw x19, x16, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
fminm.s f17, f20, f16
csrrs x15, fflags, x0
ctz x17, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x14, fflags, x0
fadd.s f15, f20, f17, dyn
csrrs x14, fflags, x0
max x17, x16, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x14, fflags, x0
li x2, 2415919061
c.swsp x17, 12(sp)
fminm.s f20, f20, f20
csrrs x18, fflags, x0
fmax.d f14, f13, f13
csrrs x16, fflags, x0
mulhu x18, x19, x20
fmaxm.s f18, f20, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rne
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x14, -403
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 6(x11)
csrrs x20, fflags, x0
sra x13, x15, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 30
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 24
ori x14, x18, -1877
li x8, 2415919057
fld f15, 13(x8)
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x17, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rtz
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x17
fdiv.d f20, f14, f13, rup
csrrs x16, fflags, x0
fcvt.s.wu f15, x14, rmm
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x18
add.uw x17, x18, x17
fmaxm.d f13, f18, f18
csrrs x20, fflags, x0
li x10, 2415919062
amoand.d x13, x20, (x10)
xor x14, x19, x17
c.srai x13, 6
fli.d f15, 128.0
csrrs x15, fflags, x0
fadd.s f13, f14, f16, dyn
csrrs x14, fflags, x0
srli x13, x14, 51
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x16, 58
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rmm
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x18, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
lui x17, 360448
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x14, (x9)
fnmadd.s f14, f19, f17, f17, rtz
csrrs x18, fflags, x0
fence.i
fnmadd.s f20, f17, f17, f19, dyn
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x18, x17, (x12)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x17
fsgnjx.d f18, f13, f13
csrrs x15, fflags, x0
li x10, 2415919048
amomax.d.rl x15, x17, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x17, 1373
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x14, x14
sh3add x16, x20, x15
li x9, 2415919051
sh x20, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x16, (x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x16
li x10, 2415919070
amomin.d.aqrl x18, x19, (x10)
fle.d x18, f14, f17
csrrs x20, fflags, x0
fltq.s x17, f13, f16
csrrs x13, fflags, x0
fminm.s f17, f16, f15
csrrs x20, fflags, x0
li x10, 2415919046
amominu.w.aqrl x15, x14, (x10)
fround.s f17, f20, rup
csrrs x13, fflags, x0
sltiu x19, x18, 265
sraiw x19, x15, 24
li x8, 2415919058
amoor.w.rl x19, x20, (x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 8(x12)
divu x15, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f13, x15
csrrs x17, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x19, x13, -1104
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x18, 48
mulw x18, x16, x16
fsgnjx.d f17, f14, f14
csrrs x15, fflags, x0
li x11, 2415919059
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033
fsd f16, 5(x9)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919050
flw f16, 14(x9)
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x16, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x20
li x2, 2415919055
c.sdsp x20, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f18, f17, f13, f17, rup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x20, x15, x18
fmul.s f15, f17, f19, dyn
csrrs x17, fflags, x0
fcvt.wu.d x16, f14, rmm
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x17, x16, -184
c.li x13, -14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x16, x15, x15
fadd.s f20, f18, f19, rtz
csrrs x19, fflags, x0
c.xor x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rdn
csrrs x18, fflags, x0
li x10, 2415919045
fld f15, 12(x10)
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x15, x19, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 3(x9)
fmsub.d f14, f15, f19, f19, rtz
csrrs x16, fflags, x0
fmv.x.w x13, f18
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x13
fltq.s x17, f16, f18
csrrs x15, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x13, 513
froundnx.d f19, f13, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 19
fsub.s f20, f17, f17, dyn
csrrs x14, fflags, x0
add x16, x18, x15
fmul.s f17, f18, f20, rup
csrrs x18, fflags, x0
bseti x20, x16, 40
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x19, x14
li x11, 2415919058
lhu x18, 5(x11)
add x14, x13, x13
fclass.d x17, f18
csrrs x14, fflags, x0
fmv.w.x f18, x14
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x16
c.slli x14, 26
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 8501345677871673045
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x19
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 15(x11)
fmadd.s f19, f18, f20, f15, dyn
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x13, 0
fcvt.s.lu f15, x20, dyn
csrrs x20, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 12
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x17
c.add x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 1
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence rw, ior
c.nop
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x15, (x12)
c.and x15, x15
fsgnj.d f14, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
fcvt.d.l f20, x15, rmm
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 12(x12)
csrrs x15, fflags, x0
fmadd.d f15, f16, f16, f13, dyn
csrrs x15, fflags, x0
fltq.d x13, f14, f19
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x14, (x8)
fmax.s f14, f17, f16
csrrs x17, fflags, x0
li x2, 2415919035
c.sdsp x13, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919056
sd x19, 0(x8)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x10)
fmaxm.d f20, f18, f15
csrrs x18, fflags, x0
li x9, 2415919064
c.sd x15, 16(x9)
add x15, x15, x14
li x12, 2415919043
sh x19, 9(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f20, f14, dyn
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 11(x10)
fnmadd.d f17, f17, f14, f19, dyn
csrrs x16, fflags, x0
xor x14, x15, x16
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
fence.tso
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 3(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 55
li x12, 2415919046
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x20, (x12)
subw x15, x19, x14
sext.h x15, x14
fmv.w.x f15, x18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
zext.h x14, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
fmv.d.x f17, x19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x15
c.and x15, x15
cpopw x20, x19
addi x16, x16, 464
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x13
sraiw x15, x20, 17
li x9, 2415919059
lbu x19, 6(x9)
fleq.s x18, f13, f16
csrrs x15, fflags, x0
or x19, x13, x13
fcvt.w.s x13, f14, rdn
csrrs x13, fflags, x0
fdiv.s f16, f15, f13, dyn
csrrs x17, fflags, x0
fence.i
fmv.w.x f20, x18
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x16
flt.d x17, f20, f19
csrrs x18, fflags, x0
fmax.s f17, f13, f13
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 16(x10)
csrrs x18, fflags, x0
fcvt.s.d f20, f15, rdn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x15
li x9, 2415919049
amomaxu.w.aq x19, x14, (x9)
sh2add x19, x14, x19
remw x19, x17, x20
sll x19, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
csrrsi x16, cycle, 25
srliw x19, x14, 30
sh2add x17, x13, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x13
fli.s f16, 8.0
csrrs x13, fflags, x0
li x12, 2415919063
lw x13, 4(x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
fmv.x.d x20, f18
csrrs x19, fflags, x0
li x11, 2415919047
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x14
fcvt.lu.s x18, f14, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f18, x16, rne
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1504
sraw x18, x13, x16
fsub.s f15, f18, f18, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x19, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x15, x14
srl x13, x16, x20
sh3add.uw x20, x19, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x8, 2415919064
amoor.w.rl x15, x14, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, dyn
csrrs x20, fflags, x0
fsgnjn.s f15, f15, f15
csrrs x16, fflags, x0
fmv.d.x f16, x15
csrrs x20, fflags, x0
fmin.d f17, f13, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x20, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f17, inf
csrrs x16, fflags, x0
c.lui x20, 0x9
li x20, 8298776364065032035
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, cycle, x20
fsgnj.d f14, f19, f13
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x17
fence.i
bexti x13, x14, 43
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
sraw x19, x13, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x14
mul x20, x18, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x16
li x9, 2415919041
amoor.w x19, x17, (x9)
orc.b x19, x14
fnmsub.d f20, f16, f15, f16, dyn
csrrs x17, fflags, x0
mulh x19, x17, x20
ctzw x17, x14
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x19, 39
fadd.d f14, f19, f15, rtz
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x14, x15
fli.d f13, 0x1.0p-16
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x15, x13
and x14, x18, x19
slt x17, x18, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x16, x13
li x2, 2415919038
c.sdsp x16, 8(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x15
c.ebreak
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x16, x17
lui x18, 978944
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f18, f20, f14
csrrs x17, fflags, x0
c.ebreak
feq.d x15, f17, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
fcvt.d.w f16, x14
csrrs x14, fflags, x0
fence.tso
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 28
slliw x13, x18, 3
sext.b x15, x13
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
max x17, x19, x19
li x8, 2415919036
amomaxu.d.aqrl x17, x17, (x8)
li x12, 2415919043
amoxor.d.aqrl x16, x17, (x12)
fsgnjx.s f17, f16, f20
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x17, (x11)
c.ebreak
c.sub x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x14, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x15
fli.s f16, 1.75
csrrs x20, fflags, x0
csrrsi x20, dscratch0, 10
li x9, 2415919035
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x18, (x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rne
csrrs x16, fflags, x0
xori x15, x20, -1651
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -23
li x14, -1 # SDModel boundary_value: integer boundary operand
or x20, x14, x20
c.andi x13, -8
fdiv.s f14, f17, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 15(x9)
srlw x13, x20, x20
li x2, 2415919061
c.sdsp x13, 0(sp)
li x12, 2415919066
c.lw x14, 0(x12)
fnmadd.s f14, f15, f17, f15, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919072
amoand.d.aq x18, x15, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x15, (x12)
li x9, 2415919048
c.lw x15, 12(x9)
fclass.s x19, f15
csrrs x14, fflags, x0
fence.i
fsgnjx.s f13, f18, f20
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
li x2, 2415919051
c.swsp x18, 0(sp)
bexti x19, x14, 50
bseti x15, x15, 45
fmul.d f17, f13, f13, rne
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rup
csrrs x13, fflags, x0
c.addw x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x19, fflags, x0
fmaxm.s f16, f16, f13
csrrs x19, fflags, x0
li x9, 2415919069
amomax.d.aq x18, x18, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x16, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
remw x15, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f15, f18, f13
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1777
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x20
fle.s x17, f13, f13
csrrs x14, fflags, x0
fadd.d f18, f20, f14, rup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x13, x17
fcvt.d.s f15, f18
csrrs x15, fflags, x0
ori x19, x16, 1167
fcvt.wu.d x17, f15, rne
csrrs x16, fflags, x0
fcvt.d.s f18, f17
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3097529910 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 875478232 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919043
amoor.d.aq x19, x16, (x11)
fmaxm.d f19, f18, f14
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
fmaxm.s f19, f13, f16
csrrs x17, fflags, x0
bset x20, x20, x19
fcvt.d.w f19, x19
csrrs x19, fflags, x0
fmaxm.s f14, f15, f15
csrrs x15, fflags, x0
li x11, 2415919070
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x13, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x18, f17, f18
csrrs x14, fflags, x0
mul x19, x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fminm.s f14, f20, f18
csrrs x18, fflags, x0
ctz x16, x13
divuw x20, x15, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 26
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 35
li x12, 2415919056
amomin.d.rl x16, x17, (x12)
li x9, 2415919070
lh x20, 15(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x17
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 438
sh3add x17, x13, x16
c.subw x13, x14
sh1add.uw x19, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
mul x15, x14, x19
li x10, 2415919034
lbu x17, 1(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 350255815130725440 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 784430985901977591 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x20, -1125
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x10)
rem x18, x13, x17
fence.i
max x14, x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x16
li x12, 2415919057
c.ld x13, 0(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 32
addiw x18, x20, -931
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x19, x16
feq.d x18, f17, f16
csrrs x16, fflags, x0
c.subw x13, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x15, x19, 868
fround.s f15, f18, dyn
csrrs x20, fflags, x0
c.li x14, -29
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x13, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 55
li x8, 2415919041
sh x19, 3(x8)
li x2, 2415919041
c.ldsp x13, 0(sp)
divu x14, x13, x15
li x2, 2415919037
c.swsp x19, 0(sp)
fsgnj.s f18, f15, f13
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x14
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x17, -3052980117535231904
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x17, cycle, x17
fcvt.d.wu f20, x13
csrrs x13, fflags, x0
li x12, 2415919066
lhu x14, 6(x12)
c.slli x16, 26
li x11, 2415919062
lwu x19, 8(x11)
cpopw x19, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x17, x16
fminm.d f16, f17, f15
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x16, 35
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x15, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0xfffe7
divuw x19, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 36
li x8, 2415919037
amoxor.d.rl x19, x16, (x8)
fence rw, io
sext.b x19, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032
amominu.w.rl x17, x17, (x12)
fminm.d f20, f13, f18
csrrs x15, fflags, x0
c.lui x13, 0xffff8
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x17, x15, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 48
li x8, 2415919066
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x20, (x8)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli.uw x13, x13, 4
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
fminm.d f16, f19, f16
csrrs x13, fflags, x0
c.addiw x16, -22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x14, dpc, 29
fmul.d f17, f20, f19, rtz
csrrs x18, fflags, x0
fence o, iow
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x20, fflags, x0
cpopw x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x18, x13
slli x17, x17, 0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x9, 2415919035
amomax.w.aqrl x18, x17, (x9)
slliw x13, x13, 23
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x8)
fsqrt.s f14, f17, dyn
csrrs x20, fflags, x0
fsub.s f13, f19, f19, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bseti x18, x16, 39
fmax.d f15, f19, f19
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1188
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f14, f13, f13, rdn
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x17
cpop x18, x18
mulw x13, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x19
fcvt.s.d f20, f17, rmm
csrrs x18, fflags, x0
xori x20, x15, -965
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x14, x17
li x10, 2415919044
amomax.d.rl x20, x17, (x10)
fcvt.d.lu f16, x16, rdn
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 56
li x9, 2415919044
fld f14, 2(x9)
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x15
fsgnj.s f19, f20, f14
csrrs x15, fflags, x0
div x20, x18, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x14, 2
li x8, 2415919060
amoswap.w x16, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 0(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x15, x19
li x11, 2415919038
amoswap.d.aqrl x13, x17, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x20
li x12, 2415919050
lb x13, 9(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 782875743873522950 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2760863462497474911 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x18, (x8)
sub x15, x17, x16
fleq.s x17, f15, f13
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 8
fmin.d f13, f18, f14
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 22
minu x15, x18, x15
li x9, 2415919062
sw x13, 10(x9)
c.slli x19, 41
fminm.d f20, f14, f16
csrrs x18, fflags, x0
xor x19, x13, x15
froundnx.d f15, f19, rup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
fcvt.l.d x16, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x12)
csrrs x16, fflags, x0
mul x20, x17, x17
andi x15, x14, 1800
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
li x9, 2415919046
amomaxu.d.aqrl x18, x20, (x9)
li x8, 2415919063
c.lw x13, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 26
c.add x19, x17
fnmadd.s f19, f20, f13, f13, rup
csrrs x20, fflags, x0
fltq.d x20, f19, f13
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x17
add.uw x13, x15, x13
fmul.d f14, f14, f15, rdn
csrrs x13, fflags, x0
remuw x19, x16, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fltq.d x18, f13, f16
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x16, fflags, x0
minu x20, x17, x19
sh3add x13, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x17, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919051
amominu.d.aqrl x16, x13, (x9)
li x10, 2415919049
amoxor.w.aq x14, x15, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x17, x15
zext.h x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f13, f16, f18, f18, rmm
csrrs x13, fflags, x0
fcvt.d.s f18, f14
csrrs x14, fflags, x0
fcvt.s.wu f19, x15, dyn
csrrs x20, fflags, x0
c.li x20, 9
and x14, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.d x14, f13, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 542716692 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1232641663 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f15, f16, f17, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x16
fli.d f18, 1.75
csrrs x13, fflags, x0
sra x17, x19, x15
fence.i
fmaxm.d f14, f17, f15
csrrs x19, fflags, x0
srliw x15, x20, 24
c.and x14, x13
fmv.x.w x20, f18
csrrs x18, fflags, x0
fence.i
froundnx.s f17, f19, dyn
csrrs x13, fflags, x0
li x9, 2415919052
amomin.d.rl x13, x19, (x9)
li x11, 2415919040
c.lw x15, 12(x11)
fli.s f14, inf
csrrs x13, fflags, x0
c.addi x17, -32
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x14, x14
bset x14, x14, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 1
fsub.s f19, f17, f18, dyn
csrrs x18, fflags, x0
sub x17, x15, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x17, x18, 23
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 13(x8)
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x15, -218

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