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
li x13, 0x44ea6141a04af7dd
li x14, 0x6244ae1077d0f346
li x15, 0x1931fc71ffb6e496
li x16, 0xc26120e35aa7baed
li x17, 0xb39307d79198470
li x18, 0x13e0312754b2e409
li x19, 0x64364c7785450ac3
li x20, 0x82059d62011ee09f
li x8, 0x3c46ded8eee2ebd7
fmv.d.x f13, x8
li x8, 0x64565864fb07d102
fmv.d.x f14, x8
li x8, 0x9de319cdb2db156f
fmv.d.x f15, x8
li x8, 0x5bb699d6de951617
fmv.d.x f16, x8
li x8, 0x40f58732ce778867
fmv.d.x f17, x8
li x8, 0x35d4741f9e395d0a
fmv.d.x f18, x8
li x8, 0x50d15b25ea31b420
fmv.d.x f19, x8
li x8, 0xf8cfad0100d9230c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0b5b58f30302ab4
sd x10, 0(x9)
li x10, 0xb663faaf9978a259
sd x10, 8(x9)
li x10, 0x160acb4e8d7cfaea
sd x10, 16(x9)
li x10, 0xbfb170c481d669f
sd x10, 24(x9)
li x10, 0xd8d1bddfffc70563
sd x10, 32(x9)
li x10, 0x84ee98b2fa9d0aad
sd x10, 40(x9)
li x10, 0xdce4dc2e5215f84f
sd x10, 48(x9)
li x10, 0x7b7e8230b303a2f4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 53
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x19, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4163001179162246404 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6543861282552988594 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f16, f14, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x16, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x13, 1678
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x13
fminm.d f15, f15, f15
csrrs x18, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1011
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
fmadd.s f17, f18, f14, f14, rtz
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rne
csrrs x19, fflags, x0
fdiv.d f13, f20, f20, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x16, fflags, x0
fmaxm.s f19, f14, f19
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 4(x10)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x15, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x20, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4726718643601123976 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f15, f14
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x13, x19
fence.tso
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -1
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x14, 175
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x15, x14, -1052
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x18, x16, 30
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
c.lui x13, 0x1f
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 25
lui x16, 81920
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x13, fflags, x0
fmaxm.s f18, f14, f15
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x15, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x14
li x19, 8085483963948644661
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, cycle, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 2(x10)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f20, f15, f16
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x20
fminm.d f16, f13, f15
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f19, f16, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919050
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x20, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 5
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 103
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fminm.d f18, f20, f16
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x20, x14, x20
c.ebreak
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x17, 688
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 41
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x19, (x8)
csrrsi x15, fcsr, 26
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x13, fflags, x0
li x12, 2415919039
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x17, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x16
fence.i
fminm.s f16, f14, f18
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 53
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x15
c.lui x15, 0x6
li x15, -1 # SDModel boundary_value: integer boundary operand
bset x20, x15, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 12(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 55
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x18, (x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
fmadd.d f20, f17, f18, f18, dyn
csrrs x14, fflags, x0
fadd.d f19, f16, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x12)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x12, 2415919063
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x18, (x12)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 6(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5457501361107405002 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6273310287390657391 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fminm.d f14, f16, f15
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x13, x15, -100
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x15, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x14, x17, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x13
fltq.s x20, f13, f16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x18, 124
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x20, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x19, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919055
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x15, (x9)
li x11, 2415919035
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x11)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 15(x10)
fltq.s x18, f16, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -1
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1455
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x19, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x15, -1892
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 7
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x19, x13
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 3(x8)
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x16, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rup
csrrs x17, fflags, x0
li x8, 2415919071
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x18, (x8)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 16(x9)
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 58
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x17, fflags, x0
fmaxm.s f18, f14, f17
csrrs x15, fflags, x0
li x11, 2415919032
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x19, f18, f13
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x20, 848
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x16, x15
fleq.s x16, f13, f16
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, dyn
csrrs x16, fflags, x0
li x10, 2415919051
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x20, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x16, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x14, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x14, x18, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 15(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x15, x14
fleq.s x15, f14, f16
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x14, 61
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 8(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x16, x18, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rmm
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x13, 21
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x15, x14, 31
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x15, x18, -445
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x17, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x13, 31
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 4(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 20
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 3(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -207
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x13, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x16, x19, (x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x9)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x14, (x9)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 3(x11)
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x16, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 5(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x15, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x20, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 2(x8)
csrrs x15, fflags, x0
li x8, 2415919069
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x16, (x8)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x13, x13, 19
li x11, 2415919042
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x20, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x15, x15, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x20, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bext x16, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x16, x18
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 5(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, -511
fence ir, ow
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x20
fminm.d f17, f14, f17
csrrs x15, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 5(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x19, 429
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x15
fence.tso
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
fence.i
fence.i
fnmsub.s f19, f14, f14, f13, dyn
csrrs x13, fflags, x0
fltq.s x14, f14, f16
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x19, x17, (x9)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 10(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x19, x18
c.nop
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 15
fleq.d x18, f20, f16
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x15, x17, (x10)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x14, fflags, x0
fleq.d x16, f13, f19
csrrs x19, fflags, x0
li x9, 2415919070
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x18, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 24
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x17, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x9, 2415919059
li x16, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x17, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x19, x14, -566
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -23
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x17, cycle, 17
fli.s f16, 0.75
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3940037727 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4218241956 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
ori x20, x17, -216
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 12(x8)
csrrs x18, fflags, x0
fsub.s f16, f15, f15, rmm
csrrs x18, fflags, x0
csrrsi x16, instret, 11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x18, x20
flt.d x16, f16, f16
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 20
c.li x19, -18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 2(x12)
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x19, x17, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f17, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x15, 0xd
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x14, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
min x17, x14, x13
fltq.d x18, f17, f20
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x20, x14
fsgnjn.d f14, f19, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x19, 48
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x20, 1430
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x20, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x17
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 8(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x19, 12
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x17, 59
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 1341
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 15(x10)
li x9, 2415919065
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x16, (x9)
fli.s f19, 256.0
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x20, x18
li x10, 2415919038
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x14, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x14, x16, -958
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x20, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 7(x12)
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x20, (x8)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 6(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fleq.d x14, f19, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3554453632312074024 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x19, (x11)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 9(x10)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x18, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fli.d f13, 0.25
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 50
fence.i
li x8, 2415919056
li x20, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x14, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 2(x8)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x14
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x20, x18, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x13, x17
c.lui x20, 0xfffec
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x13, (x12)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x13, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x17, f13, f17
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x17, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x20, -1427
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x14, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x16
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x8)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x13, f14, f18
csrrs x17, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x15, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x19, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x17, x13, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x18, x18, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 2(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x18
fle.s x17, f14, f14
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
min x16, x13, x13
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x16, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x17, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, dyn
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x13, (x11)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1375
fmsub.s f16, f20, f18, f18, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 13(x11)
lui x15, 950272
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 44
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x14, x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x19
fence ow, iow
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 1(x9)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x18, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x14, x14, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x16, x14
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 9(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
and x20, x20, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x15, x13
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x13, x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rne
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 1546
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rmm
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x20, fflags, x0
fltq.d x13, f15, f19
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x18, fflags, x0
c.nop
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 16(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x11, 2415919061
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x19, (x11)
fence.tso
li x8, 2415919043
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x18, 0x10
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x20, 1212
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 24
fence.tso
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x13
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x19, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rtz
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x19, fflags, x0
fence.tso
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x19, x17
li x12, 2415919057
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x12)
csrrs x13, fflags, x0
li x9, 2415919067
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x13, (x9)
fence ir, iow
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x16, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x20, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x19, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x13, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rtz
csrrs x16, fflags, x0
li x19, 2720331196377335328
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 9(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x16, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x13
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x15, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x20, 387
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence r, io
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x16
li x8, 2415919064
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x20, (x8)
fdiv.d f20, f20, f20, rmm
csrrs x15, fflags, x0
fmaxm.d f14, f14, f19
csrrs x14, fflags, x0
fnmadd.s f15, f19, f19, f20, rmm
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 46
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rne
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x13, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x14, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 55
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x17, x16, 181
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x14, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x15, x18
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 8(x8)
li x8, 2415919066
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x13, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x13, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x20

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