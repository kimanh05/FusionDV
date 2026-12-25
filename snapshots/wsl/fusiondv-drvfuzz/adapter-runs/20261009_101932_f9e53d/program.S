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
li x13, 0x611171887c1847ed
li x14, 0xe94109c02d27c8f4
li x15, 0x9589f5525b676e2a
li x16, 0xdca8abbe2a42cf79
li x17, 0xbc4996c7af2f78f7
li x18, 0xd171c25400ba6864
li x19, 0x98e8ea4bcad2658d
li x20, 0x15fcefb85316f9be
li x8, 0x43bddbc02689df24
fmv.d.x f13, x8
li x8, 0xb543696099f31bda
fmv.d.x f14, x8
li x8, 0x66d42c1239421e0b
fmv.d.x f15, x8
li x8, 0x50bed2bb452fb2fc
fmv.d.x f16, x8
li x8, 0xd866d1f2fc64c99d
fmv.d.x f17, x8
li x8, 0xeb9fb7d9ddeae5db
fmv.d.x f18, x8
li x8, 0xc9c8bf4997816fb4
fmv.d.x f19, x8
li x8, 0x91159b4eda639db7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4a69cb42752f61f0
sd x10, 0(x9)
li x10, 0x731d35c65d77d1c4
sd x10, 8(x9)
li x10, 0x8eb6de8e8860799e
sd x10, 16(x9)
li x10, 0x15652f39e5a1352
sd x10, 24(x9)
li x10, 0xbbbcc205142e03e4
sd x10, 32(x9)
li x10, 0xc498cdbd96c40ca3
sd x10, 40(x9)
li x10, 0xd7a2ee2b66b1b9c7
sd x10, 48(x9)
li x10, 0x41eeeb80937c413d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 16(x11)
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 57
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x20, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
li x9, 2415919049
li x17, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x18, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 50
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 52
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x14, x18, x15
fltq.d x18, f20, f14
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 2(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, rdn
csrrs x15, fflags, x0
fence.tso
lui x17, 905216
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x20
li x8, 2415919047
li x15, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x18, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x13, (x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
min x13, x16, x16
li x12, 2415919069
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x14, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x16
fminm.s f15, f18, f13
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x14
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x16, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x13, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
feq.d x20, f15, f15
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x16, 57
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x18, fflags, x0
fmaxm.d f18, f14, f17
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x14, fflags, x0
li x8, 2415919032
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x19, (x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 62
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 1(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f18, 65536.0
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x17, 11
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x18
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x13, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x15, -1894
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x20, (x8)
fltq.d x13, f14, f18
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919061
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x19, x17, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rtz
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -1026
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x13, x14
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rup
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x13, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x19, (x11)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, -38
fli.d f14, 0.4375
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1380021769 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919067
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x16, (x12)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 14(x12)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x17
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 14(x12)
fleq.s x13, f14, f14
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x13, 1674
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 69887417 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2318992939 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x20, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x14, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x19, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x17, 633
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x15, (x8)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 15(x8)
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fli.s f19, 0x1.0p-3
csrrs x16, fflags, x0
csrrwi x19, dpc, 26
fleq.d x18, f16, f17
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x19, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 29
c.li x20, -8
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rne
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x20, (x9)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 15(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x18, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f19, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x17, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence ow, or
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919072
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 24
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f13, f15, f16, f16, rtz
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x15, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x18
fmaxm.d f19, f18, f16
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x18, x14
c.ebreak
fltq.s x15, f15, f17
csrrs x15, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x16, x19, 24
li x15, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 5(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x17, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x13, x16, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x18, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 48
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x19, 724
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
and x19, x13, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 39
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x15, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x17, (x11)
fli.d f16, 0x1.0p-4
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x18, x19, 54
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x15, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x14, (x10)
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919070
li x19, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x20, (x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f13, f19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
c.lui x15, 0xfffe8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f19, f15, f16
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x15, 7304135711771066608
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, dpc, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x14, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 54
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x13, 61
fence.i
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f13, 0.625
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x20, x17
fli.s f16, 2.0
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x16, x18
fence or, iw
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -1431
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x16
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 4(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 0(x12)
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x14, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x15, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x20, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
fnmadd.s f17, f17, f20, f20, dyn
csrrs x13, fflags, x0
fleq.s x16, f19, f14
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 0(x8)
fnmsub.d f19, f18, f19, f19, rtz
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x13, x14, -202
fmaxm.d f17, f16, f15
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
and x19, x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x16, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x19, -1269
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 14(x12)
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rtz
csrrs x20, fflags, x0
li x12, 2415919068
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x14, (x12)
li x10, 2415919043
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 8(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -556070950703628965 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4759128294666041559 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x16, 0x1
flt.d x17, f20, f20
csrrs x15, fflags, x0
fminm.s f18, f14, f13
csrrs x19, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7280824193109523418 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3265838801905634676 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x16, x20, 53
c.li x14, -29
li x11, 2415919070
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x20, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, 12
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x17, fflags, x0
li x12, 2415919057
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
fle.d x19, f20, f20
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f18, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x16
li x12, 2415919058
li x16, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x19, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 1982
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
fmax.s f13, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x17
fence.tso
lui x13, 618496
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 6(x9)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x14, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x20, (x8)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 12(x11)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x19
fminm.s f15, f19, f20
csrrs x20, fflags, x0
li x10, 2415919061
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f16, 1.5
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bext x15, x16, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x20
c.ebreak
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 26
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 30
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 38
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x20, x19, 45
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fminm.d f17, f14, f20
csrrs x17, fflags, x0
li x16, 9124126276635564227
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x16
fminm.s f15, f15, f14
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x13, 841
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f16, f20, f18, f18, rtz
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x19, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x19, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rne
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x19
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x19
csrrsi x17, dscratch0, 18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 0(x11)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x17, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919034
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x16, (x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x20, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x18, 1643
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 14(x12)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x13
li x12, 2415919057
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x18, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x15, x20, -1617
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x13, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x16, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4092658422 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1731676703 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x17
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 5(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x19, -2
fmax.d f16, f13, f13
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919059
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x16
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x20, x15, 710
fsgnj.s f20, f14, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 1
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x13, x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x20, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x15, x15, 2003
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x13, x17, 32
fleq.s x16, f13, f13
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rdn
csrrs x16, fflags, x0
fltq.s x14, f19, f16
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 49
lui x18, 376832
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 20
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
min x15, x19, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rdn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x20, -777
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 53
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x19, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x19, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x17, 812
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x14, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f19, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 8
fleq.s x18, f16, f19
csrrs x14, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x16, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x17, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3122808002 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x15, 0xffff7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x19
fnmadd.s f17, f17, f15, f15, rdn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x13, x16
fence.i
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x20, (x8)
li x12, 2415919057
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x19, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
add x20, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2689185874310253791 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 13(x12)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x15, x15
fmadd.d f20, f15, f15, f18, rmm
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x18
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 14(x11)
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 4(x12)
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x19, x19, x16
fminm.d f15, f17, f18
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
add x17, x14, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x18, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x13, (x12)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x13, x19, 19
fli.d f13, 0x1.0p-8
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x17
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x15, (x9)
fli.d f14, 3.0
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x20, x19
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f19, f20, f13
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x20, 1879
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 56
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x20, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x14, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x17, fflags, x0
fli.d f20, 4.0
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x20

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