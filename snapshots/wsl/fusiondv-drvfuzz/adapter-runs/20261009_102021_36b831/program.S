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
li x13, 0x53a81ff77caa70e5
li x14, 0xbe110fafbc97b005
li x15, 0xad2bc25eaef7bda0
li x16, 0x1a415dcd93f8138f
li x17, 0x8ebd0f5be7562596
li x18, 0xe7f18f99aa84ccbe
li x19, 0xf153719e4a4d2720
li x20, 0xf9dadacc38cb508c
li x8, 0x403fdfc56081d031
fmv.d.x f13, x8
li x8, 0x8807132b747baace
fmv.d.x f14, x8
li x8, 0xc5149c53fb4ebb7e
fmv.d.x f15, x8
li x8, 0x9bc9d5613f0387db
fmv.d.x f16, x8
li x8, 0xe7417582a7447371
fmv.d.x f17, x8
li x8, 0xe98bba2918700f94
fmv.d.x f18, x8
li x8, 0xf27cb7542a0d73df
fmv.d.x f19, x8
li x8, 0x1979c73b92ff908e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3afb8d395d75c2a7
sd x10, 0(x9)
li x10, 0x3dae51f242800bd8
sd x10, 8(x9)
li x10, 0xf756f60d299e5c5c
sd x10, 16(x9)
li x10, 0x54678085d031b93b
sd x10, 24(x9)
li x10, 0x3548d8b21de48cb
sd x10, 32(x9)
li x10, 0x1eb9a185733b19cd
sd x10, 40(x9)
li x10, 0x3a43e4ad14f68e5d
sd x10, 48(x9)
li x10, 0x35c0623cf087cddb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 31
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x18, x15, x14
binv x18, x19, x16
fence.i
div x17, x17, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
fence.i
fcvtmod.w.d x17, f13, rtz
csrrs x17, fflags, x0
addw x19, x20, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 42
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x8, 2415919070
lh x20, 2(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 4
mul x16, x14, x17
remw x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f14, f14, f15
csrrs x15, fflags, x0
li x9, 2415919072
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x20, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x19
li x11, 2415919039
amomin.d.rl x13, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bseti x19, x16, 41
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x18
li x10, 2415919046
sw x14, 15(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
max x18, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x19
sltu x20, x18, x13
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 8(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x16, (x11)
fleq.s x17, f14, f15
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f18, f19, f18
csrrs x14, fflags, x0
li x8, 2415919043
fsd f17, 4(x8)
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x15, x17
fcvt.s.wu f15, x13, dyn
csrrs x16, fflags, x0
remw x13, x18, x19
fcvt.s.l f15, x18, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x13, (x8)
add.uw x15, x18, x13
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x19, 786
bext x16, x15, x14
fsgnjx.d f20, f16, f13
csrrs x16, fflags, x0
fleq.s x17, f19, f20
csrrs x13, fflags, x0
fence ior, rw
mulhu x15, x15, x18
li x10, 2415919033
amoswap.d.rl x13, x17, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x15, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fclass.d x18, f14
csrrs x14, fflags, x0
li x10, 2415919072
amoxor.d.aqrl x15, x19, (x10)
li x9, 2415919046
amominu.w.aqrl x15, x18, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x20
c.xor x13, x14
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 7(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x15
sltiu x13, x19, -533
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x14, x14, x14
slliw x15, x20, 7
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rne
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x15
c.li x17, -16
li x8, 2415919070
sh x20, 8(x8)
sllw x13, x19, x13
fround.d f13, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x15, x17, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
and x17, x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x18, (x11)
or x19, x14, x16
c.andi x13, -26
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x13, fflags, x0
fcvt.d.s f20, f16
csrrs x20, fflags, x0
addiw x15, x16, -1453
fltq.d x15, f14, f19
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x18, x16
sra x13, x18, x13
c.or x14, x13
divw x16, x17, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
or x14, x16, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x19, x13
li x10, 2415919053
sh x18, 7(x10)
bclr x13, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 11(x12)
fli.d f18, 32768.0
csrrs x16, fflags, x0
fmv.d.x f18, x16
csrrs x19, fflags, x0
slli x16, x16, 27
fleq.s x13, f19, f20
csrrs x13, fflags, x0
fminm.d f16, f15, f15
csrrs x19, fflags, x0
divu x16, x20, x13
li x8, 2415919049
amoand.w x14, x14, (x8)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x10)
csrrs x14, fflags, x0
fmv.x.d x14, f13
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 46
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f14, x19
csrrs x16, fflags, x0
sra x15, x18, x17
fmv.x.d x15, f15
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x13
c.add x15, x14
fminm.d f20, f20, f16
csrrs x17, fflags, x0
li x10, 2415919063
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x18, (x10)
srli x20, x16, 35
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rmm
csrrs x18, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 13(x10)
fence or, iw
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x18, x20
ctz x17, x16
fmul.d f19, f20, f19, rdn
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919047
amoswap.w.aq x20, x19, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x15, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 1(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919069
fsw f13, 11(x11)
csrrs x13, fflags, x0
orc.b x19, x16
orc.b x20, x13
fmv.x.w x20, f16
csrrs x17, fflags, x0
fmv.x.d x13, f14
csrrs x13, fflags, x0
sub x17, x13, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f14, f14, rup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f13, f19, f20, rdn
csrrs x18, fflags, x0
li x9, 2415919070
amoand.w.aqrl x14, x20, (x9)
fcvt.l.d x16, f17, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x13, x14
fsqrt.s f20, f19, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x18, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f17, f14, dyn
csrrs x16, fflags, x0
c.sub x15, x15
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
add x17, x14, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x16, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x14, fflags, x0
c.slli x19, 29
fcvt.d.lu f19, x13, dyn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x16, x15
binv x15, x14, x14
fcvt.l.d x15, f13, rdn
csrrs x19, fflags, x0
fence.i
fmin.s f14, f15, f13
csrrs x16, fflags, x0
c.xor x15, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x17, x20, -53
sltu x20, x14, x20
c.slli x16, 28
li x12, 2415919050
amoand.d.aq x19, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x14, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x16, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919040
amoor.w.aqrl x15, x17, (x11)
sext.b x16, x14
fadd.s f13, f17, f17, dyn
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
andi x18, x18, -1001
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x17, x15
li x10, 2415919053
flw f19, 7(x10)
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x18
fcvt.s.w f20, x17, dyn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x15
srlw x17, x16, x18
feq.s x15, f13, f14
csrrs x20, fflags, x0
and x13, x19, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x18
c.lui x15, 0xfffee
fle.s x17, f20, f14
csrrs x13, fflags, x0
fleq.s x16, f14, f16
csrrs x17, fflags, x0
fli.d f20, 1.75
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x17
remu x18, x20, x16
lui x17, 622592
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 1(x10)
bexti x14, x15, 61
c.andi x14, -7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
li x8, 2415919034
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x20, -11
li x9, 2415919040
c.sd x13, 16(x9)
clz x15, x19
c.slli x17, 15
fleq.s x16, f15, f17
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x20, (x9)
li x10, 2415919039
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x17, (x10)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 9(x8)
fsgnjx.d f17, f14, f19
csrrs x17, fflags, x0
li x12, 2415919062
amomin.w.aqrl x17, x15, (x12)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x14
c.nop
li x12, 2415919070
amominu.w.rl x15, x16, (x12)
lui x16, 950272
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rup
csrrs x14, fflags, x0
fltq.d x20, f14, f15
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x14
fsgnj.s f15, f15, f14
csrrs x17, fflags, x0
lui x19, 786432
slli x15, x16, 52
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -1
c.add x20, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x13
bexti x14, x13, 37
fround.d f17, f14, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919057
c.swsp x14, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f15, f20, f19, rdn
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x13, x13, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x20, (x9)
li x10, 2415919051
lh x15, 9(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x15
xori x16, x19, -318
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x13
fcvt.d.w f19, x13
csrrs x16, fflags, x0
flt.s x18, f18, f15
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
fsgnjn.s f18, f13, f13
csrrs x13, fflags, x0
c.addiw x13, -9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919068
amoor.d.aq x14, x14, (x11)
subw x13, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x19, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x16, (x10)
li x8, 2415919057
fld f17, 6(x8)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f15, f14, f20, f16, dyn
csrrs x19, fflags, x0
csrrwi x18, dscratch1, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x16
fltq.d x13, f15, f19
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x13, 244
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x18, x18
fmsub.s f19, f14, f15, f14, dyn
csrrs x13, fflags, x0
bseti x17, x19, 24
fsgnjn.s f13, f19, f14
csrrs x13, fflags, x0
li x8, 2415919032
sh x18, 9(x8)
li x12, 2415919036
c.sw x14, 8(x12)
bseti x18, x17, 40
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
sub x17, x17, x15
li x9, 2415919033
c.sw x13, 0(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
binv x19, x17, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x13, x18, (x8)
subw x20, x19, x15
sllw x15, x15, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x20, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x16, fflags, x0
fleq.d x20, f18, f13
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
zext.h x19, x15
bclr x15, x16, x15
sra x14, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x17, fflags, x0
fsgnjn.d f16, f15, f15
csrrs x17, fflags, x0
sext.h x14, x16
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 15(x11)
fleq.s x19, f13, f18
csrrs x18, fflags, x0
li x9, 2415919040
amoxor.d.aqrl x18, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919070
sd x19, 6(x8)
fcvt.wu.s x18, f17, dyn
csrrs x13, fflags, x0
c.srli x15, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x18
and x20, x17, x15
fround.d f17, f18, dyn
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x18, (x9)
li x10, 2415919032
amoxor.d.aq x15, x19, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 2033
sllw x13, x17, x17
fclass.d x16, f13
csrrs x15, fflags, x0
sh1add.uw x19, x18, x16
li x8, 2415919070
amoor.w.aqrl x17, x20, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x16, x19, 8
fmv.d.x f20, x20
csrrs x15, fflags, x0
li x11, 2415919046
lb x18, 15(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x19, f18, f19
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
min x17, x19, x16
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
minu x13, x20, x18
c.subw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
minu x13, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x15, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x18, -21
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 37
addw x19, x14, x18
li x9, 2415919058
amoxor.w.rl x13, x19, (x9)
li x12, 2415919071
c.sw x13, 8(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x13, x19
li x11, 2415919072
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x15, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x19, 442
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 57
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x20, x18, x20
c.andi x15, -23
bclri x16, x20, 16
fence.i
feq.d x14, f19, f20
csrrs x15, fflags, x0
fdiv.s f16, f13, f15, dyn
csrrs x17, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x18, fflags, x0
remuw x20, x19, x16
slt x19, x19, x15
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x11)
c.sub x14, x14
li x11, 2415919070
lbu x18, 8(x11)
fnmadd.s f19, f17, f13, f16, rup
csrrs x19, fflags, x0
fcvt.lu.s x14, f15, dyn
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x16, x17, -627
clz x15, x19
sext.h x15, x17
sltu x20, x18, x13
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x19
c.andi x15, -12
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x17, x15, 76
c.slli x18, 23
li x9, 2415919039
lh x18, 14(x9)
sra x15, x17, x18
feq.s x18, f15, f19
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x16
lui x17, 790528
li x11, 2415919056
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x20, (x11)
fmaxm.s f16, f19, f18
csrrs x19, fflags, x0
c.add x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x16, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -809
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1841
and x18, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f13, f19, rdn
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x16
fleq.s x19, f18, f13
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 59
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fleq.d x17, f16, f15
csrrs x19, fflags, x0
maxu x16, x18, x19
fli.s f19, 1.75
csrrs x15, fflags, x0
li x2, 2415919067
c.sdsp x19, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f16, f20, f19
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x18
slliw x18, x14, 5
c.srai x13, 46
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add x14, x18, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x13, x19
addiw x14, x13, -394
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x13, x19, x20
csrrsi x20, frm, 25
minu x18, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bseti x14, x16, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919041
sw x17, 6(x11)
li x8, 2415919052
fsw f20, 9(x8)
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 53
c.addw x15, x15
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f16, f20, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919037
amomaxu.w.aqrl x17, x18, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x19, 1882
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x13
sraiw x13, x17, 15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x13, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x14, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x13
sra x15, x20, x16
slti x19, x16, -1869
li x17, 1795717715447065796
csrrc x20, dscratch0, x17
add x18, x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x13, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x20, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 44
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x18, x16, x14
fcvt.s.w f18, x15, dyn
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x19
fmul.s f17, f17, f18, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f13, f16, f15
csrrs x14, fflags, x0
fnmadd.s f17, f19, f20, f20, rne
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x14, fflags, x0
fnmadd.d f20, f19, f19, f19, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
sh2add.uw x17, x16, x16
c.addiw x15, -5
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 4
sh1add x15, x20, x14
sh3add.uw x13, x19, x18
feq.d x17, f19, f17
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f19, f17, f15, rne
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x13
li x10, 2415919041
amoswap.d x20, x14, (x10)
mulhu x14, x17, x18
fcvtmod.w.d x19, f14, rtz
csrrs x19, fflags, x0
fle.d x16, f19, f14
csrrs x13, fflags, x0
fmax.d f15, f16, f18
csrrs x14, fflags, x0
feq.s x13, f17, f17
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x19
or x17, x18, x17
add x15, x20, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x14, x20
li x2, 2415919053
c.ldsp x13, 8(sp)
li x12, 2415919039
amomaxu.d.aq x18, x15, (x12)
fcvt.s.wu f17, x13, rtz
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x18, x13, x17
li x10, 2415919070
amominu.w.aq x15, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 73848310 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 676557813 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f14, x20
csrrs x20, fflags, x0
bclri x18, x16, 54
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x14, 36
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x8, 2415919060
sd x18, 3(x8)
li x10, 2415919072
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x14, (x10)
fminm.s f16, f19, f19
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rne
csrrs x13, fflags, x0
fleq.d x18, f19, f16
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, 8
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 39
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x13, x18, -1768
li x12, 2415919033
lb x16, 4(x12)
fcvt.d.wu f19, x14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x15, x19, x15
clz x18, x17
fleq.s x15, f14, f14
csrrs x18, fflags, x0
fdiv.d f15, f18, f15, dyn
csrrs x19, fflags, x0
csrrwi x15, mcause, 12
c.or x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x19, 398
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x12)
fsub.s f17, f18, f14, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x15
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2305353763027396371 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4262441302734456625 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1934
fmsub.d f18, f16, f13, f20, rdn
csrrs x15, fflags, x0
fence.tso
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x9)
li x8, 2415919053
li x19, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x13, (x8)
c.add x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f14, f16, f18, dyn
csrrs x19, fflags, x0
fence.i
min x19, x20, x16
li x11, 2415919051
c.sd x15, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x11)
csrrs x19, fflags, x0
fence.i
fround.d f13, f13, rne
csrrs x20, fflags, x0
fence.i
li x2, 2415919065
c.lwsp x16, 4(sp)
c.srai x13, 18
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x11)
fle.s x18, f13, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x11, 2415919067
amoswap.w.aq x13, x19, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x20, fflags, x0
feq.s x17, f15, f20
csrrs x19, fflags, x0
fmul.s f20, f19, f16, rdn
csrrs x18, fflags, x0
subw x18, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x13
fcvtmod.w.d x20, f18, rtz
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x15
fcvt.d.l f18, x14, rtz
csrrs x14, fflags, x0
fleq.s x13, f19, f13
csrrs x17, fflags, x0
remuw x18, x16, x20
fnmadd.d f20, f19, f20, f20, dyn
csrrs x20, fflags, x0
fsgnj.s f17, f20, f18
csrrs x13, fflags, x0
li x11, 2415919043
fsw f15, 8(x11)
csrrs x13, fflags, x0
slti x18, x18, 37
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f15, f16, f16
csrrs x16, fflags, x0
feq.s x15, f20, f13
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x13, x20
fmul.s f14, f18, f16, rmm
csrrs x13, fflags, x0
fmin.d f17, f15, f18
csrrs x13, fflags, x0
li x9, 2415919058
sb x17, 3(x9)
li x12, 2415919045
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x18, x20, x13
fnmsub.d f14, f14, f20, f16, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x20
fence.i
sext.b x17, x20
fence.i
csrrci x20, mscratch, 15
fence.i
addi x18, x19, -971
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x14, x20, 41
li x8, 2415919040
amominu.w.aq x19, x17, (x8)
li x11, 2415919032
amomin.w.aq x14, x18, (x11)
ctz x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, -980
fcvt.lu.d x17, f19, rne
csrrs x18, fflags, x0
li x9, 2415919063
amoxor.w x15, x17, (x9)
li x8, 2415919039
amomax.w.aq x18, x14, (x8)
fence.i
fleq.d x17, f20, f15
csrrs x18, fflags, x0
div x16, x19, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x19, x20, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 62
fmin.d f15, f15, f13
csrrs x14, fflags, x0
flt.s x13, f13, f13
csrrs x13, fflags, x0
fence.i
li x11, 2415919062
amomin.w.aqrl x16, x18, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x17, x18
c.add x20, x16
srli x20, x13, 20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
fcvt.d.lu f19, x20, rne
csrrs x20, fflags, x0
froundnx.s f19, f17, rup
csrrs x15, fflags, x0
fadd.d f17, f14, f14, dyn
csrrs x18, fflags, x0
fence.tso
c.lui x20, 0x1e
c.or x14, x13
or x20, x17, x13
li x10, 2415919040
amoxor.w.aq x18, x19, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.s f14, f15, f16
csrrs x18, fflags, x0
fsgnjn.s f19, f14, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
clzw x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x12)
li x11, 2415919033
amomin.d.aqrl x19, x18, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -3967601554423013792
csrrs x19, dpc, x15
fnmsub.s f17, f15, f13, f20, rne
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x15, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 28
fmsub.d f15, f14, f18, f20, rup
csrrs x13, fflags, x0
fmv.x.w x19, f17
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 8(x12)
fmv.d.x f13, x19
csrrs x13, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
min x15, x20, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x20
remu x20, x18, x13
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f13, x14, rne
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
zext.h x19, x17
fcvt.s.w f14, x20, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x15, f16, f17
csrrs x19, fflags, x0
fminm.d f20, f17, f14
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919039
c.ld x15, 0(x12)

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