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
li x13, 0x55564cf56148c87d
li x14, 0xae7121d81a204793
li x15, 0x9bb1189c666a835e
li x16, 0xb2ea4be8999864da
li x17, 0xe9ab1e3491f8f104
li x18, 0x71bf9970b6db87f1
li x19, 0xf00df5464620839a
li x20, 0x4c7d6c6e17447162
li x8, 0xfa2c0db66d0f4ed0
fmv.d.x f13, x8
li x8, 0xf45fbd5f5a585298
fmv.d.x f14, x8
li x8, 0xe997bf4cc4687ac3
fmv.d.x f15, x8
li x8, 0x6a1d306584266b90
fmv.d.x f16, x8
li x8, 0x1c51c7c94b1cfc5
fmv.d.x f17, x8
li x8, 0x471d0f119c68da4d
fmv.d.x f18, x8
li x8, 0x20791ffc4717e074
fmv.d.x f19, x8
li x8, 0xbafd2dfbd05676be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbe6e05231e67616
sd x10, 0(x9)
li x10, 0xda7b426dbcaa3eab
sd x10, 8(x9)
li x10, 0xbb5079af82c018e5
sd x10, 16(x9)
li x10, 0x21107260badcb789
sd x10, 24(x9)
li x10, 0x98d8e346de3d0e43
sd x10, 32(x9)
li x10, 0x257024f063e32cb6
sd x10, 40(x9)
li x10, 0xf5a102bdc36f42ab
sd x10, 48(x9)
li x10, 0x30f60652eaa9570c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f14, f18, f18, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x17, (x10)
c.lui x19, 0xc
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 22
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x17, x18, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 10(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x19, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 1(x9)
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 174
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 16(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x13
li x9, 2415919039
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x17, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -13
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
fleq.s x19, f18, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x16
csrrci x15, fcsr, 28
fmaxm.d f18, f14, f13
csrrs x19, fflags, x0
c.li x14, -31
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x16, (x9)
li x19, -679348896565090264
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, dpc, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 13(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 16
fminm.s f14, f18, f15
csrrs x19, fflags, x0
li x11, 2415919068
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x14, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x13, -1490
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x15, -1384
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
csrrci x18, fcsr, 10
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x13, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 557
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x18, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x14, x19, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x14, x17
li x18, -9011760062068302325
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x14, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -1
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x16, (x11)
fli.s f17, 0.3125
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 30
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x14, (x11)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 3(x9)
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 5(x8)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 7(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x19, (x10)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x13, -508
fsgnjn.s f15, f19, f19
csrrs x19, fflags, x0
fmaxm.d f20, f13, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x16, x17, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 11(x9)
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x17, (x11)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 7(x8)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence rw, orw
fltq.s x17, f17, f14
csrrs x13, fflags, x0
fltq.d x19, f18, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x20
li x10, 2415919044
li x19, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x15, (x10)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 49
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x9)
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 16(x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x13, 972
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x15, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x18, x18
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 6(x11)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 10(x9)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x8, 2415919053
li x13, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 9(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x16, 93
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fli.s f20, inf
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x20, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919038
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x16, (x11)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 14(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919051
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x13, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 54
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rdn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x15
c.lui x14, 0xfffe7
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 23
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x13, x17, 43
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 8(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rdn
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -2022
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x15, x16, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x11)
csrrs x19, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f16, f16, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x13, 12
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1695
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x18, x19, 33
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x15, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x16, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1952
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x13, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x16, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, dyn
csrrs x18, fflags, x0
li x8, 2415919069
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x15, (x8)
li x8, 2415919046
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x18, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x15, (x11)
c.lui x17, 0x1f
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 1
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x20, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x20
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
li x11, 2415919037
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x18, (x11)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x19, 15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 2(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x19
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 15(x9)
csrrsi x18, dpc, 0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 0(x9)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f15, f14, f17, f17, dyn
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x18, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
fnmsub.d f15, f19, f18, f18, dyn
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x18
fmsub.s f19, f15, f15, f14, rmm
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x19, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 1(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3929751854 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x18, f17, f17
csrrs x18, fflags, x0
csrrsi x20, fcsr, 26
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x17, x18, 10
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rne
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
fleq.d x14, f14, f14
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919059
li x19, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x16, (x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x14, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x18
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x14, x15, x14
li x11, 2415919070
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x18, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x18, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x19, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x15
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
li x8, 2415919067
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x14, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.i
fltq.d x20, f13, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fminm.d f14, f13, f17
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
fsgnjn.d f14, f15, f15
csrrs x18, fflags, x0
fli.d f15, inf
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x16, 510
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 13(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 16(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x17, -578
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x17, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x18, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
fminm.d f14, f16, f15
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 3(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x19, (x8)
li x10, 2415919068
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x18, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x15, (x8)
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fence.i
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x10)
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
min x19, x13, x13
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 11(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -722
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1426
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
c.ebreak
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rtz
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
ori x14, x20, 1111
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 14(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f13, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 7(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x19, 25
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.li x13, 10
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x15, fflags, x0
fminm.d f15, f15, f14
csrrs x17, fflags, x0
li x12, 2415919063
li x17, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x13, (x12)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x18, x19
c.li x14, -2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x10)
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 38
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x19, 1038
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x19, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 8
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x17, (x9)
fminm.d f19, f18, f20
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x20, (x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x13, x14, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
max x15, x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x20, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
or x19, x17, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x13, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x18, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 12(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rdn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x20, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x18
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x18, 34
fence.i
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 14(x11)
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x16, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x17, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x20, f15, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, 8
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 58
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 993
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 1(x9)
fmaxm.d f20, f20, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x17, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f19, f20
csrrs x20, fflags, x0
fence.tso
fence irw, or
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2793608467 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2128400940 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x16, x20
fnmadd.d f14, f20, f14, f14, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x16, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x20, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
fleq.s x18, f20, f14
csrrs x18, fflags, x0
li x9, 2415919071
li x14, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x19, x18, 1568
feq.d x14, f19, f19
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
fence iw, i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f19, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x16, -883
fmaxm.s f19, f19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x13, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x16, (x9)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x13, 9
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, fflags, x13
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 29
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 12(x12)
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x19, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 29
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x18
csrrsi x13, mtval, 17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 13(x8)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, dyn
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f18, 3.0
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rtz
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 34
feq.d x16, f19, f19
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 9(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x20, 30
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x18, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x14, -907
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 2(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 48
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x19, 4
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x19, x16, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1604
c.nop
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
fleq.d x17, f13, f16
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x14, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1437532902764506624 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -6682931779518649581 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x13
li x9, 2415919071
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x16, (x9)
fmaxm.d f19, f20, f18
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f19, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
and x13, x20, x18
fmin.s f15, f18, f18
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 5(x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 8(x8)
fence ow, or
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, instret, 29
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 10(x10)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 7
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 31
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x16, x20, 38
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x16, x16, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 16(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f19, f15
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x15, x17, 35
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x20, x14, 50
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x14
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x16, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x14, x13, (x8)
fmadd.d f13, f18, f14, f14, rne
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f19, f20, f20, f18, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x17, (x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919054
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x16, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x16
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x14, 43
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x14, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x19, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f13, f13, f18
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rtz
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x18, fflags, x0
li x20, 3184493031253699408
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, dpc, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x17, x13
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 12(x11)
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x15, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1638860419475799350 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1589180138371207736 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1443
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x18, 1966
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 12(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
csrrsi x17, dpc, 30
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x17, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 3
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x19, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2032483616 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1972326169 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x18, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x20, -384
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrci x14, instret, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0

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