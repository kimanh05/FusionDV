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
li x13, 0xfc07e98382eb82a6
li x14, 0x9b2b84930e9b3092
li x15, 0xcb136577e382b203
li x16, 0x50ae2606b3de4f7c
li x17, 0xd30de6adfb3131c6
li x18, 0xb2ee182eb632f979
li x19, 0xbc9fb2c1ee074be1
li x20, 0x44c815a7f572d9eb
li x8, 0x3b50dc7d6daf4f30
fmv.d.x f13, x8
li x8, 0x11843eac5545c43f
fmv.d.x f14, x8
li x8, 0xa7283dabc6de6739
fmv.d.x f15, x8
li x8, 0xa6251ec544a83192
fmv.d.x f16, x8
li x8, 0x99578bfabbc73e22
fmv.d.x f17, x8
li x8, 0xaec3b6c1590d9d27
fmv.d.x f18, x8
li x8, 0x9862c0cd397d0b8b
fmv.d.x f19, x8
li x8, 0x7387e4b4e6e11a28
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5db6832b2b9eab25
sd x10, 0(x9)
li x10, 0xe5115c671d6d11bd
sd x10, 8(x9)
li x10, 0x71b7f4804e844a01
sd x10, 16(x9)
li x10, 0x3fedcc786ea177af
sd x10, 24(x9)
li x10, 0x1e3b50d624505663
sd x10, 32(x9)
li x10, 0xbac0be8ea2eb339f
sd x10, 40(x9)
li x10, 0x6175560f66cb132
sd x10, 48(x9)
li x10, 0x8204c7303460ab1b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x14, x14
fsgnjn.d f16, f20, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 45
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x16, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x18
li x13, 202277801373166056
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 1115
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x15, fflags, x0
fli.d f15, 0.4375
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x18, (x9)
li x9, 2415919040
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x20, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 355
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 25
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 12(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x13, fflags, x0
feq.s x15, f19, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919058
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x13, (x11)
fleq.d x14, f18, f15
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x14, x13, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x14, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x17, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x13, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x17, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x17
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x20, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rdn
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x13, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x17, (x11)
fmaxm.d f13, f16, f16
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x19
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x18, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 24
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 17
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 6(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x19
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x8)
csrrs x16, fflags, x0
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x14
c.li x18, 5
fleq.s x17, f16, f14
csrrs x20, fflags, x0
fminm.s f20, f14, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2693414795 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 135558811 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x18, x14, x17
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x16, -1985
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 55
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x15, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x20
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -1239
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x18, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 27
fence.i
fminm.s f13, f13, f20
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -199
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 7(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x17
fence.i
li x11, 2415919068
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x13, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x13, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x17, x17, -443
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f20, f13, f13
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence i, orw
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x19, -277
li x8, 2415919060
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x19, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x20, x15, 29
fltq.d x20, f18, f20
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -9
fminm.d f13, f14, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 3(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x16
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
fmaxm.d f20, f17, f18
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 8.0
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x14
c.lui x17, 0xffff2
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x15, x13, 265
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x17
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 9(x9)
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 35
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x18, 1627
fminm.s f15, f19, f17
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x17, x15, -1128
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, -335
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x14
li x12, 2415919068
li x13, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x14
li x20, 7538298972857580350
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, instret, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f13, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x13, 42
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x19
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 14(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x17, x20, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x18, x13, 953
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x19, (x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x15, x19, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x15, -1147
fmin.s f20, f20, f20
csrrs x18, fflags, x0
li x11, 2415919060
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x20, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f17, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f13, -1.0
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x16, x15
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x20, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x17, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x19, 798
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x14, x20
li x12, 2415919057
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x18, (x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrwi x18, dpc, 4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x17, 55
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 10(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x15, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x17, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rmm
csrrs x20, fflags, x0
fli.s f18, 0.3125
csrrs x18, fflags, x0
li x9, 2415919057
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
fleq.d x19, f18, f16
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x15, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x20
fmul.s f13, f19, f19, rtz
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x15, fflags, x0
li x11, 2415919051
li x19, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x19, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x15, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x16, x16, x15
fmaxm.s f14, f15, f17
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 4(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -2
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x13, x14, -1171
fltq.d x18, f15, f14
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -248
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x17, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x15, 1444
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x13
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 15(x11)
c.lui x17, 0x9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x19, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 1
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f16, f13, f15
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 8(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x20, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f17, f17, f17, f13, dyn
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x14, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, -7
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 26
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
add x13, x16, x19
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x9)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 6
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x15, (x12)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 4(x8)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 5(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x15, -1718
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x14, x16, -1288
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f20, f20, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x8)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x16, x17
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 1(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x16, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, 1975
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x12)
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x19, (x9)
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f13, f15
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x20
li x20, 1141376256
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x20, 403
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x15
fleq.d x17, f15, f19
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x20
c.lui x16, 0xffffe
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x18, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x16, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 9
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x11)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x17, -398
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x14, (x10)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x17, x19
fmaxm.d f17, f15, f14
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x19
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 5(x11)
li x15, 20
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, fflags, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1591311349 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2297682848 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x13, x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x17, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 43
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 44
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rmm
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x18, 6
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2310246284370243289 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5228226532691217215 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f18, f20, f13
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x17
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x18, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -14
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 10(x10)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 12(x11)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 62
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x14, (x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 4(x9)
csrrci x14, dcsr, 11
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x19, x18
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x13, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x19, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 17
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919067
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f18, f14, f14, rne
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x16, x19, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
fltq.d x20, f15, f20
csrrs x20, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 14(x10)
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 16(x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x13, x18, x13
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x10)
fmaxm.s f17, f20, f15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 10(x9)
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x15, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x15
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f13, f16, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, dyn
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 10(x8)
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x14, (x9)
c.ebreak
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x14, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 3(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 14
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
fleq.s x14, f15, f17
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x20, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x11)
fli.s f17, 1.75
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x16, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
fli.d f20, 2.5
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x11, 2415919055
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x13, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 14(x9)
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x16, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
fmaxm.s f13, f14, f19
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f16, f18, f18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x18, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.lui x17, 0xffff8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x18, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x15, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 26
li x15, 1 # SDModel boundary_value: integer boundary operand
max x18, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 2
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f16, f13, f13
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x19, x15, x17
fltq.s x15, f13, f18
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x19, x14
fence.i
fleq.s x16, f16, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 12(x10)
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x20, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x18, (x9)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x16, (x8)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 2(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence i, r
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x16, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 14
lui x17, 249856
fli.d f18, 0x1.0p-8
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x20, (x11)
fmaxm.s f18, f14, f14
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5964446440548974389 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 5236296168591551048 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fli.s f20, -1.0
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x14, (x9)
fltq.s x20, f14, f18
csrrs x17, fflags, x0
li x11, 2415919041
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x15, (x11)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8498236932182239 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 3(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rne
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
fli.d f20, 0.3125
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919040
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x20, (x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 3(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x13, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x20, 463
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 1(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x20, 43
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x13, (x10)
fltq.d x20, f18, f17
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x13, x15, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 17
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x14, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x13, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x18, x17
fsgnjn.d f16, f18, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x13, x15, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x20
fnmsub.d f14, f20, f14, f14, dyn
csrrs x18, fflags, x0
fleq.d x20, f14, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 5(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x14, (x11)
c.li x16, -5
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 12(x11)
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x19, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x17, x14, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x20, 0x9
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x18, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x16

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