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
li x13, 0xf08f7010090461e4
li x14, 0xfda74c62951f4ec7
li x15, 0xbf03c76973ec180a
li x16, 0x517668e24850741c
li x17, 0xde7d5a5628f97f98
li x18, 0xc36204e56e403d28
li x19, 0xe152812736f7d18a
li x20, 0x6263102a76638084
li x8, 0x4b47ee045c61df5d
fmv.d.x f13, x8
li x8, 0x63696d4a8e460421
fmv.d.x f14, x8
li x8, 0xa2edf2356db01605
fmv.d.x f15, x8
li x8, 0xc0e5d04ee0fefc44
fmv.d.x f16, x8
li x8, 0x312e63b56a9eb742
fmv.d.x f17, x8
li x8, 0x62e6c23188dde467
fmv.d.x f18, x8
li x8, 0x9cf6818c26e66206
fmv.d.x f19, x8
li x8, 0x78e9a8deda776573
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x11f1f5bf2e76b06d
sd x10, 0(x9)
li x10, 0x9ee4ae432bd6f2b9
sd x10, 8(x9)
li x10, 0x3e6130fd1b468f57
sd x10, 16(x9)
li x10, 0x64073049e4f87587
sd x10, 24(x9)
li x10, 0xf52713e4019c775
sd x10, 32(x9)
li x10, 0xbf8ba83ea35029e8
sd x10, 40(x9)
li x10, 0x5b1e8a693de752e7
sd x10, 48(x9)
li x10, 0x8e3e7565c75cc78a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fminm.s f16, f14, f14
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x13, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x20, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 56
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x10)
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1648
li x9, 2415919061
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x14, (x9)
fmadd.d f18, f20, f15, f15, rtz
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x18
c.ebreak
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, 12
fminm.d f17, f19, f14
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 9
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x18
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x14, x18, -282
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919041
li x18, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x14, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x14, 416
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x19, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence i, ow
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rtz
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 18
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 55
c.ebreak
fminm.s f14, f17, f18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 6(x11)
fmsub.d f14, f19, f17, f17, dyn
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 21
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x13
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 13(x11)
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x16, x15, x15
fmsub.s f15, f17, f17, f13, rne
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x10)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, 5
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x16, x14, 4
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x20, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x17, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x18, (x8)
fmaxm.d f13, f14, f13
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x19
c.li x17, -26
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x20
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x19
c.ebreak
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x14, (x10)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.s x15, f18, f16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 25
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x15, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x16, x18, -387
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x16, (x12)
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 28
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 28
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 16(x11)
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x14, x20, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x17, x16, x13
c.ebreak
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x18
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
fleq.s x17, f20, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 28
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 46
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x8)
c.lui x16, 0xe
lui x16, 442368
li x14, 26
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 8
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x19, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x13, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
fltq.s x18, f14, f17
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x18
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 7(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x14, 25
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x17, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, dyn
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 14(x9)
csrrs x20, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x20, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 54
li x10, 2415919072
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x17, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
and x18, x13, x15
fltq.d x17, f20, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 7(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
and x18, x18, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 16(x9)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 22
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x20, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x14, x14
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x12)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x17, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x16, 8
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x16
fence.i
fmaxm.s f13, f14, f14
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 4(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x19, (x9)
li x14, -5905059724323926255
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, cycle, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x17, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
li x13, 2253742284120182675
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f15, f14, f16
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 3(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x18, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fli.d f14, 16.0
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x19, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x13
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 10(x10)
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x15, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 11(x9)
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x15, x17
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x14, 47
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 11(x9)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
li x18, 125
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, fcsr, x18
fminm.s f17, f13, f17
csrrs x15, fflags, x0
li x13, 5938649389491737670
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 4(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 3
li x11, 2415919045
li x15, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x13, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 9(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 5
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x14, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x17, 233472
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rtz
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 3
li x19, -1 # SDModel boundary_value: integer boundary operand
or x17, x19, x17
fence.tso
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rdn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x14, (x11)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 57
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x17, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 26
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x19, (x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x16, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 3(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x19, (x11)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 3(x12)
csrrs x14, fflags, x0
fltq.s x16, f17, f14
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x19, x14
c.li x15, 31
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x14, 1229
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
and x15, x17, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x17, -715
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x19, 39
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x16, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 140
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919072
li x18, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2493478101 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1739985426 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x14, x20, 788
fminm.d f20, f13, f15
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 6(x10)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x15, x14, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 6
c.lui x17, 0xffffa
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x20, x14, 1404
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x13
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 9(x12)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 6(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x15, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 962
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x15, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 6
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f17, f15
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x8)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x15, fflags, x0
li x10, 2415919043
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f16, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 281
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x20, f18, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 9
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 58
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x13, x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 707696076 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -1486
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 14(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 16(x12)
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x11)
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x18, x16, x15
fence io, w
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 26
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 23
fminm.d f13, f17, f16
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x16, -522
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x17, x16, 575
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 54
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x19
li x10, 2415919037
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x19, (x10)
fmaxm.d f13, f14, f19
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -3
li x13, 71
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 10
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 6(x8)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 4(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x19
fence.i
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x11)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x15, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x16, (x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x16
li x12, 2415919040
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x19, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x16
li x10, 2415919033
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x14, (x10)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 9(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
fsub.s f19, f14, f14, rup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f20, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x19, x19, -1085
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x19, dscratch0, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x18, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x16, 1580
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fleq.d x16, f14, f13
csrrs x14, fflags, x0
fli.s f15, 0x1.0p-4
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f20, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, rtz
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 8
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
fence i, ir
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x20, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x14, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x18, (x9)
c.li x15, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
csrrci x14, fcsr, 31
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x19, 1 # SDModel boundary_value: integer boundary operand
and x13, x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x18, x17, x20
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x15, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, 4
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 0(x11)
lui x13, 319488
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x15, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x14, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x15, -577
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x18, x16
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x19, f18, f13
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -985
li x8, 2415919072
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x19, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x15, x17, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x11, 2415919052
li x13, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x13, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, dyn
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 22
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x16, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x19, x20, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 53
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x17, 651
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x20
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -336
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x19, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -378832415877902849 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4445690398869698994 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x14, 81920
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 5(x8)
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x18, (x11)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 16(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 1
fsgnjn.s f18, f13, f13
csrrs x20, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x19, 831
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 16(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x18, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 59
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1637330844481547529 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x19
fence r, w
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 10
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x20, x13, 61
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x10)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 6
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x18, (x12)
lui x15, 630784
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x18
li x11, 2415919045
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x18, (x11)
li x12, 2415919038
li x14, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x17, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x15, -633
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x16
li x11, 2415919032
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x14, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x15, (x12)
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 6(x10)
fadd.d f14, f19, f19, rdn
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rmm
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x18, x15, -203
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
minu x18, x16, x17
fence w, io
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x15, x15
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 15(x12)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 42
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x14, fflags, x0
fmul.s f17, f14, f14, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x17, 8
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 20
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x8)
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rne
csrrs x19, fflags, x0
fsgnj.s f15, f20, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x15, (x11)
li x9, 2415919034
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x18, 993
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x13
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x19, x14, 687
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x16, x17, -1932
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x20, 50
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x13, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x20, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x15, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x15, x13, 1896
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x18, (x11)
fnmadd.d f19, f20, f20, f13, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -725
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x13, x16, 1906
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
fmaxm.s f15, f20, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x20, x15
li x10, 2415919050
li x17, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x14, (x10)
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x16, (x9)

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