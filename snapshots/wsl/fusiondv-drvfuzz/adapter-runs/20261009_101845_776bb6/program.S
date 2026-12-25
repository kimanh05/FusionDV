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
li x13, 0x65f276eec4ef5907
li x14, 0xe83bdfd85892ebe9
li x15, 0xda7df1150944157b
li x16, 0x3cf912a09713dc4a
li x17, 0xdfe00bdd01c5fe18
li x18, 0x9cf1890c0f1ee16a
li x19, 0xad8c652e6315b0cb
li x20, 0x90362127480a8379
li x8, 0xa334662308b6b5e4
fmv.d.x f13, x8
li x8, 0x8a8d06688310a877
fmv.d.x f14, x8
li x8, 0xaaaad3939a23e259
fmv.d.x f15, x8
li x8, 0x42891c342179ccb9
fmv.d.x f16, x8
li x8, 0xdb3dc0c1858e31ed
fmv.d.x f17, x8
li x8, 0x57090377b24a61f8
fmv.d.x f18, x8
li x8, 0x1eea2d3c5263d2c0
fmv.d.x f19, x8
li x8, 0xc844da7e19202dd2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b131d7da158a65e
sd x10, 0(x9)
li x10, 0x5c89cea3e0dd30d1
sd x10, 8(x9)
li x10, 0x1f470f6c57ed7022
sd x10, 16(x9)
li x10, 0x46dec11e09c1d355
sd x10, 24(x9)
li x10, 0xc591ef0277d9b05a
sd x10, 32(x9)
li x10, 0x7b0ab10d788e6a53
sd x10, 40(x9)
li x10, 0x53585acff76db1f8
sd x10, 48(x9)
li x10, 0x1db5c07cef8b1851
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x19, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 9(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5022003354243548227 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6707336892470387615 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919069
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 9
fltq.s x14, f15, f16
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x13, -307
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 11(x11)
li x15, 39
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 1772
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x18, x18
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x16
fli.s f16, 0x1.0p-7
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x16, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x16, -1579
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x14, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 41
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x17, (x11)
fleq.s x19, f18, f14
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x17, 469
fminm.d f20, f17, f15
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 37
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x20
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 14(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x20
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x17, x14, (x8)
c.nop
fli.d f18, 0.875
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 19
fmaxm.s f14, f20, f17
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x20, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 28
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x20, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x15, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x18, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x19, -1918
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919043
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x19, (x8)
lui x19, 126976
fli.d f13, min
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x17, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x15, x16, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x16, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 9(x10)
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x14
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x18, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x13, (x10)
fleq.s x18, f13, f14
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x13, 62
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x20, x17, -802
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fmaxm.s f17, f14, f13
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 11(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x16, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
fltq.s x19, f19, f13
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x14, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919039
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x13, (x11)
fence.i
lui x19, 454656
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 5(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x20, f15, f13
csrrs x17, fflags, x0
csrrwi x17, instret, 31
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x18, -598
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 9(x11)
csrrs x14, fflags, x0
li x16, 3
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x17, x19, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1207469254 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
or x17, x19, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x19, (x10)
c.li x16, -4
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsgnj.s f16, f20, f20
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x17, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 20
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 1(x11)
csrrs x20, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4080725258 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
binv x16, x17, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x20
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 7(x11)
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
fence iw, ow
csrrci x14, instret, 24
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
fleq.d x17, f14, f19
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x17, x20, 805
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x14, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x19, 35
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x14, -1177
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x20, x18
li x10, 2415919034
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x13, (x9)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 10(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x20, x13, x16
fltq.s x20, f18, f20
csrrs x20, fflags, x0
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x14, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x14, 1271
fltq.d x15, f16, f15
csrrs x17, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x17
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x20, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x13, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x19, (x11)
feq.s x14, f17, f17
csrrs x15, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 13(x10)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x19, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 3(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x15, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence i, io
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x15, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 9(x9)
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x18, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fmaxm.s f14, f13, f17
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 57
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f18, f13, f13, f20, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 26
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2349862091 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f16, f20
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 1898
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence ir, o
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3109306338 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2181131492 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 6(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 17
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 13(x11)
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x17, x16
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 7(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rne
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x10)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 7(x9)
csrrs x13, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x11)
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 16(x10)
fli.d f17, 128.0
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x15, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, 25
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 3(x11)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x15, 629
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 0.875
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 2
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x17, -313
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x17, 63
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x20
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x12)
csrrs x19, fflags, x0
fli.d f13, nan
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f17, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x18, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x16, 1196
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x19
fmax.d f13, f16, f16
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x15, x20, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x17
c.ebreak
c.li x19, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x16, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x20, x13, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 4(x12)
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x17, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x14, x13
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 8(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 14
lui x17, 77824
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 21
li x12, 2415919046
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x17, (x12)
fltq.s x15, f17, f19
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 16(x10)
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x19, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x20, x18, -365
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x19, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3926505747225043655 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1926034178209163696 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919050
li x15, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x14, (x10)
fminm.d f14, f13, f19
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 13(x8)
csrrs x14, fflags, x0
fminm.s f14, f17, f15
csrrs x13, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x14
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 7(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f14, f13, f14
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 23
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x19, (x10)
fle.s x14, f20, f20
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 13(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x15, x16, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fminm.d f14, f13, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.tso
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 4(x8)
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 3(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 1594
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x13, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x19, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x16, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 8(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 1
c.nop
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x18
c.lui x16, 0xfffeb
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 8(x8)
li x10, 2415919060
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x16, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 2
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 15(x12)
fminm.s f18, f18, f19
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x17, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x20, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x19, x14, x20
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919049
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x19, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 16795129 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2408677919 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -822
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x9)
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rne
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x16, x13, 17
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x20, x18, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x14, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f13, f15, f15, f19, rup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3875093723054156988 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, dyn
csrrs x20, fflags, x0
fltq.d x14, f15, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
and x19, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x18, x19, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 16(x10)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x17, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rne
csrrs x16, fflags, x0
fence.i
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x17, x18
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 5(x8)
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x18
li x12, 2415919048
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x8)
fmaxm.d f14, f16, f15
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x13, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rtz
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 63
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x17, -563
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x19, (x10)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x18, x13, -792
fnmadd.d f20, f18, f14, f14, rtz
csrrs x19, fflags, x0
fminm.s f17, f17, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x16
li x8, 2415919063
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x14, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 45
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x20, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x18, x20, 846
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x17, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x16, f18, f20
csrrs x15, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 14(x8)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x18, 57
li x8, 2415919049
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x13, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x16, (x8)
fleq.s x16, f19, f13
csrrs x20, fflags, x0
c.lui x20, 0x2
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 2
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 40
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 10(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x20, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 8(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x14, f13, f13
csrrs x20, fflags, x0
fence orw, o
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x13, -1668
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 13(x11)
c.lui x18, 0xfffff
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 41
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x20, 2
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x18, x16, 15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x19, x16, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -133
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919038
li x15, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x20, (x10)
li x12, 2415919055
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x13, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x14, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x18, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x15, fflags, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3032713552 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x15, (x8)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x16, (x9)
feq.s x15, f18, f18
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x10)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x20, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x18, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x18, x14
fence.i
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
and x19, x16, x15
fmul.d f17, f19, f19, dyn
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x16, 51
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, dyn # Post data-sensitive cleanup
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