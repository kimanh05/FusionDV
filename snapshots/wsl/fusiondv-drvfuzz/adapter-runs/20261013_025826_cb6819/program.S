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
li x13, 0x69a9b7d37515f3fb
li x14, 0xc27f300b11fa9874
li x15, 0x7558f20d97e7b284
li x16, 0x3ceaf6a6143da28f
li x17, 0x40e732c5db5fa3ca
li x18, 0x2b8ad31de37cea0
li x19, 0x5107bb27769b4ce7
li x20, 0x1b99595aabf3bd4d
li x8, 0x943a6c10a7f9d428
fmv.d.x f13, x8
li x8, 0x64df6aa8516208fc
fmv.d.x f14, x8
li x8, 0x88745296b1a391c3
fmv.d.x f15, x8
li x8, 0x1c933b3d4c315496
fmv.d.x f16, x8
li x8, 0x58f13519e397927f
fmv.d.x f17, x8
li x8, 0xefc255b07893b5bb
fmv.d.x f18, x8
li x8, 0x354c79ac96724d7
fmv.d.x f19, x8
li x8, 0xeeabe9c28f5ace96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcecae1143e7d1c87
sd x10, 0(x9)
li x10, 0xdab47fb72ede4a80
sd x10, 8(x9)
li x10, 0xa1c28d0eea6c9cbd
sd x10, 16(x9)
li x10, 0x5267f2ffafb9c619
sd x10, 24(x9)
li x10, 0xa60cf529e259e08c
sd x10, 32(x9)
li x10, 0x51af41d7f4cf66c0
sd x10, 40(x9)
li x10, 0xb08c424a2249b226
sd x10, 48(x9)
li x10, 0xfed82d2497f45246
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 13
fli.d f20, 1.75
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x14, (x12)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x20, x20, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 50
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3730240067 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2034512467 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 47
fmaxm.d f16, f15, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x15, (x11)
feq.d x16, f18, f18
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 54
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 14(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
sub x15, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 5(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x15, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 10(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x13, x14
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, -31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
max x15, x15, x13
fminm.d f13, f18, f17
csrrs x13, fflags, x0
c.li x14, -21
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x15, (x11)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 3(x9)
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x9)
li x10, 2415919063
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x14, (x10)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x19, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x15
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x16, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rmm
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x18, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -7
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 4(x9)
lui x13, 778240
li x19, 0 # SDModel boundary_value: integer boundary operand
clzw x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 1
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x16
fence.i
fltq.s x16, f15, f18
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 0(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x18, (x10)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
c.li x15, 5
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x19, (x12)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x18, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
li x9, 2415919043
li x15, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x19, (x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x17
li x8, 2415919032
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 24
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x19, (x12)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 6(x11)
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x17, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x15, 1894
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 24
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x17, x20, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x13, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 29
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x13
fli.d f19, 16.0
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 15(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x13, 4
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 7(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x20
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 11(x12)
csrrs x13, fflags, x0
c.lui x19, 0xffff4
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 12(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x17, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, dyn
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 9(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x13, x15, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 13(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x16, x15
fltq.s x16, f16, f15
csrrs x18, fflags, x0
fminm.d f18, f13, f15
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x14
fmaxm.s f13, f20, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -1190
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x17, 894
fmaxm.s f19, f16, f19
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, dyn
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
fltq.d x17, f19, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x19
fence.tso
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x17, 8
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -28
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 1023
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 665781478733527420 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1006818937447380710 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x13, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, dyn
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x20
fence.i
li x10, 2415919047
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x19, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x19
csrrci x20, dcsr, 27
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x20, 1384
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x15, f19, f18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x17
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
fminm.d f15, f16, f19
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 21
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x15, (x12)
fmadd.s f18, f15, f19, f19, dyn
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 52
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, -11
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x18, (x10)
fltq.s x16, f15, f13
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x20, x17
fminm.d f17, f13, f16
csrrs x20, fflags, x0
li x10, 2415919058
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x17, (x10)
li x12, 2415919052
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x20, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x15, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 4(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 29
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f17, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f16, f15, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 31
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x14, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 7
li x15, 1 # SDModel boundary_value: integer boundary operand
bext x13, x15, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rup
csrrs x19, fflags, x0
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
csrrsi x15, instret, 1
fminm.s f16, f18, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 10(x10)
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 14
li x18, 6177585932125950043
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, mscratch, x18
fmaxm.d f17, f18, f14
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x16, fflags, x0
li x12, 2415919054
li x20, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x17, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x16, (x8)
fminm.s f13, f13, f15
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 40
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x17, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x20, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x20, 51
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x19, x18, 256
fli.d f14, 16.0
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f14, f13, f16
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
max x16, x17, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x19, (x12)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 14(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x14, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x19, x18
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 11(x10)
csrrs x19, fflags, x0
li x11, 2415919065
li x16, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -29
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x19, x16
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 5(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x20, x18, 1322
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 12(x11)
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x16, x18, -1162
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 1754
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x20, x13, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 9
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 3(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -21
csrrci x19, dpc, 20
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x19, -667
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 13(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2548267974115088069 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3475595533774392857 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rtz
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 2(x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 5(x10)
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x9)
fence.i
li x11, 2415919034
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x15, (x11)
c.li x17, -7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f17, f17, f20, f20, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x18, 1098
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x13, f19, f18
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 5
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x16, (x11)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x19, x18
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 29
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 26
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 13(x8)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x13, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x17, (x9)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x8)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 11(x8)
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x13, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x18, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919038
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x20, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x13
fmaxm.d f14, f17, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 14(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 50
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x16
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x19, x13
fli.s f17, nan
csrrs x14, fflags, x0
fli.d f16, 0x1.0p-8
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x16, x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3147574789 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 784313870 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919070
li x20, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x15, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x18, x17, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x16, -1069
fnmadd.s f17, f20, f15, f15, rdn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 8(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x13, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 53
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x13, (x8)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f18, f18, f13, f13, rdn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x20, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919072
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x14, (x11)
c.ebreak
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 7(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 20
fli.d f17, 32768.0
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 1(x12)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x13, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, 1279
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x13, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 893
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, dyn
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 13(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x19, -10
fence.tso
fleq.s x20, f18, f17
csrrs x18, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 14(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x16, (x11)
li x11, 2415919058
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x13, (x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 8(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x13, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x14, f13, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x16, x19, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x19, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x19, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919036
li x19, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919044
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x16, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x14, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -3
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 1(x9)
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x15, x14, 1713
fminm.s f20, f18, f13
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x13, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x16, x15, 617
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 4(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x13, x20
fleq.s x15, f16, f18
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x19
lui x18, 716800
li x13, 3851376547846131562
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval2, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x16
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
lui x14, 475136
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x10)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x13, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x10)
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x19
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rup
csrrs x19, fflags, x0
fminm.d f19, f14, f13
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x20, (x12)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
add x18, x14, x16
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 5219384352730686246
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x13, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -13
fltq.d x15, f15, f14
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, -29
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f17, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x14, 1790
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 8(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x13, -1612
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 39
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x14, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x13, f14, f20
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x18, 948
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x15, x19, 11
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x16, x20, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x17, (x12)
fmaxm.s f16, f17, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x16
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 9(x12)
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x14
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 2(x9)
csrrs x17, fflags, x0
fleq.d x18, f13, f18
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 9(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 27
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x20, 22
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x15, -922
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x14, 16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x15, (x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x13, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x20, -695
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -673
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f20, f17, f17, rne
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x15, x13, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x19, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x15, 7
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x14, 31
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x20, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x17, dcsr, 24
li x14, 0 # SDModel boundary_value: integer boundary operand
min x14, x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x18, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x16, 79
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -32
fleq.s x14, f15, f15
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x13
fle.s x15, f13, f13
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x15, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2155483083 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x19, (x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x20, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fltq.d x16, f15, f14
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x19, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x14, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
fmaxm.s f13, f18, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x20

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