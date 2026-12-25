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
li x13, 0xe3978b92cde7b468
li x14, 0x9f3fd5e3f7498343
li x15, 0x84c8f58925f57b1e
li x16, 0x6b8c4220aefb28ef
li x17, 0xad52181a038bf08
li x18, 0xc4a3469cfe0e6e9f
li x19, 0x910ef3be06cec2b
li x20, 0x3fd04c4966d2f5e6
li x8, 0x3f6bb16423fe6127
fmv.d.x f13, x8
li x8, 0x8018d8c06c4c506
fmv.d.x f14, x8
li x8, 0xac178fc47dc64d7b
fmv.d.x f15, x8
li x8, 0xdb8d8ad9f0805ec7
fmv.d.x f16, x8
li x8, 0x889624c7cc2c39d7
fmv.d.x f17, x8
li x8, 0x384727864a4d4274
fmv.d.x f18, x8
li x8, 0x42cf56d7c0048915
fmv.d.x f19, x8
li x8, 0xb341a5c79be2c148
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc967a2427c4a388d
sd x10, 0(x9)
li x10, 0x1f8cb466b695a865
sd x10, 8(x9)
li x10, 0xa53be1fc4470c3a1
sd x10, 16(x9)
li x10, 0x4d30d0b146855f78
sd x10, 24(x9)
li x10, 0xf9d3ff9bfada72f0
sd x10, 32(x9)
li x10, 0xf53d5f6e47d5fbd9
sd x10, 40(x9)
li x10, 0xabea8d56f425267c
sd x10, 48(x9)
li x10, 0x44f5018ff7b42131
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
li x10, 2415919061
li x13, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x17, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x18, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x14, f14, f13
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -30
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x13, x15, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x14, x16, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rdn
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x20, (x12)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x9)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f16, f13, f20
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 48
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x19
fltq.d x19, f18, f16
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x16, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f13, f15
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x17, x18
fence.i
fleq.d x14, f18, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x19, 917504
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 9(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x17, 552
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x17, 30
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1204675341801609621 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -8201119617858815117 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x20, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
fmsub.d f18, f20, f20, f17, rne
csrrs x20, fflags, x0
fminm.d f16, f16, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f13, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x17
li x10, 2415919041
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x20, (x10)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 16(x8)
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 9(x11)
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x16, fflags, x0
fmaxm.s f18, f20, f19
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, dyn
csrrs x17, fflags, x0
li x17, 559617473240874874
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x12)
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x19
c.lui x19, 0xffff6
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x13, (x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x17, x13, 395
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 11(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 47
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -23
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fminm.d f18, f20, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x9)
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x14, x14
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 7(x8)
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x19, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x15, -235
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x14, x14, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f18, f16, f16, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add x19, x14, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x20, x14, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x18
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
fmadd.s f15, f19, f19, f18, rmm
csrrs x17, fflags, x0
fminm.d f13, f16, f20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f18, inf
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f19, f19, f13
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x16, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x17
lui x15, 1011712
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
csrrsi x15, fflags, 30
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x19
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 60
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 9(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x20, x19, x13
fltq.d x16, f14, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f13, f17
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x13, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x13, (x11)
li x18, 1589822249076740692
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x18
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 14(x8)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsub.s f14, f16, f16, dyn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 13(x8)
fltq.d x19, f16, f13
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x16, (x10)
li x10, 2415919054
li x18, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x14, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919072
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x16, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x15
fence.i
csrrci x15, time, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 3
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x12)
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x19, x16, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x20, 1149
fminm.d f18, f15, f14
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x19, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x13, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x16, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x14, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
slli x20, x20, 22
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x13, (x11)
c.li x14, 14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x18
c.ebreak
fltq.s x16, f19, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919070
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x13, (x8)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 10(x8)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 10(x12)
csrrs x20, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 4(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1697771571 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 711715080 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919062
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 4(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x13, 487
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -180
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 55
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7402855812116351209 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -5742669315369583187 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2169997462535756599 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x15, (x12)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 13(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 3(x8)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 2
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x19, x17, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 30
li x20, 0 # SDModel boundary_value: integer boundary operand
min x16, x20, x17
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 7(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x18
fleq.d x20, f13, f20
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x15, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x15, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x20, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x14, 58
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x14, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x17, x19, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x14, x17
li x12, 2415919052
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x19, (x12)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x13
li x11, 2415919057
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x11)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 3(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x13, x16, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x20, x17, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x16, x19, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x18, x15, x14
c.lui x15, 0x1
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, dyn
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 13(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 7
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x13
fltq.s x15, f16, f18
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 3(x10)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x12)
fmadd.d f19, f16, f16, f20, rdn
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
or x13, x20, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 36
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -1504
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
li x10, 2415919070
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x19, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
min x13, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x14, -1890
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x20, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x19, -639
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 37
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919058
li x15, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x12)
fltq.s x20, f17, f14
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x17, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x15, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 10(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x20, x13, 37
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x20, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x20, 342
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x19, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rmm
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x15, (x11)
c.li x17, 0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 12(x11)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 5(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x19, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x19
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x18, (x11)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
fence.tso
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x20, x19, 9
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x17, x19, x20
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f16, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919047
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 4(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 16(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x17
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x18, (x10)
fmaxm.d f15, f18, f14
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 0(x10)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rne
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x16, -9
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 3(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f16, f15, f15, dyn
csrrs x13, fflags, x0
fli.d f20, 8.0
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x17, x19
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 6(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x14, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x17, (x8)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 5(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -3
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 33
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x20, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x14, (x10)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 32
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x16, x20, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x17, x14, 59
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x16, 44
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x18, -584
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x19, x20, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x15, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x19, -273
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 1038
li x10, 2415919049
li x20, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x15, (x10)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 5(x8)
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 661
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -492
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f18, f18, f18
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1287
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x13
fleq.s x16, f15, f20
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 40
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x15, (x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, 6
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x18, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x15, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x16, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x19, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x19, x14, x19
li x14, 86477503018733297
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x15, x14, -741
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x14, (x11)
fence.i
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 14(x12)
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x20, (x11)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x13, 6
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x16, 7
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919067
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x18, (x10)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 15(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 0(x10)
li x10, 2415919067
li x14, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x19, (x10)
fleq.d x16, f19, f14
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x16, (x11)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x15, 116
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x18, (x11)
fltq.d x15, f15, f20
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rmm
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 2(x12)
fence.tso
lui x20, 274432
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 20
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 5(x8)
csrrs x20, fflags, x0
flt.d x16, f14, f14
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x13, x16
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 3(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
or x18, x13, x13
li x12, 2415919062
li x13, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x9)
fence.i
fminm.d f18, f16, f19
csrrs x13, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x15, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 13(x10)
fminm.s f15, f20, f20
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 44
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x15, 409600
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x14
fli.s f13, 0x1.0p-7
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x16, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -1322
fli.s f17, 2.5
csrrs x14, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x17, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x15, x19
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
c.li x15, 20
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x16, 61
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x20
lui x14, 188416
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 13(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f19, f18
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x14, x18, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rdn
csrrs x18, fflags, x0
li x11, 2415919035
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 53
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x10)
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x20, -1945
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x19, x19
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsub.d f20, f15, f15, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.d x19, f16, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0x10
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x19, x18, 24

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