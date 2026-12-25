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
li x13, 0xd91caa96cf42dc2
li x14, 0xde37e59e6f2a18e4
li x15, 0x2418649c0cdefa21
li x16, 0x9c1f8f1b278cb70
li x17, 0x316a78ee1d8ffb2c
li x18, 0x47dbc9dd36fa197d
li x19, 0xfbe84e6538a9032d
li x20, 0x3e052a2f5d56466d
li x8, 0xae6ffbde3d755ea
fmv.d.x f13, x8
li x8, 0x3eb08242a7fcd5e7
fmv.d.x f14, x8
li x8, 0x282ac2a239cd3585
fmv.d.x f15, x8
li x8, 0xf3b0a7d34e5ee571
fmv.d.x f16, x8
li x8, 0xa84acc7178daedca
fmv.d.x f17, x8
li x8, 0x2029aa23ae295458
fmv.d.x f18, x8
li x8, 0x84f86b911ce980a7
fmv.d.x f19, x8
li x8, 0x5f39a071b10245bd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd6f947b25769dd0e
sd x10, 0(x9)
li x10, 0x7d8448af0dba6f52
sd x10, 8(x9)
li x10, 0x2348b78c8055ed01
sd x10, 16(x9)
li x10, 0xfb2ec965c3553762
sd x10, 24(x9)
li x10, 0x870cb701c1e475c7
sd x10, 32(x9)
li x10, 0x9540de53bf3cee99
sd x10, 40(x9)
li x10, 0x6ec394b1232da38a
sd x10, 48(x9)
li x10, 0x9d8c9b62d6e8910b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
c.addw x13, x15
fsgnjn.d f14, f15, f16
csrrs x16, fflags, x0
li x10, 2415919056
amominu.w.rl x18, x17, (x10)
sllw x15, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 29
c.li x18, 14
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919063
amoand.w x17, x14, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x16, (x9)
li x11, 2415919044
li x15, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x15, (x11)
andi x18, x18, 1813
li x11, 2415919067
amomaxu.d x13, x16, (x11)
addw x13, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
zext.h x20, x17
fminm.d f16, f20, f15
csrrs x16, fflags, x0
li x8, 2415919050
sb x20, 13(x8)
cpop x19, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x20, fflags, x0
fminm.d f19, f13, f15
csrrs x13, fflags, x0
fcvt.lu.s x18, f16, dyn
csrrs x13, fflags, x0
fmv.x.w x17, f19
csrrs x20, fflags, x0
li x9, 2415919043
lhu x16, 1(x9)
fcvt.s.w f15, x18, rtz
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 31
li x20, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x16, x13, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
fsqrt.d f17, f14, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
sext.h x15, x14
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 9(x10)
li x2, 2415919071
c.sdsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x15, (x8)
fcvt.d.wu f13, x19
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 5(x9)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 1(x10)
ctzw x13, x13
li x20, 11
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
fence.i
fle.s x20, f15, f13
csrrs x13, fflags, x0
c.or x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x17, (x11)
froundnx.s f20, f20, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x18, x18, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x13, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x15, x14, -387
fnmsub.s f20, f17, f17, f13, rtz
csrrs x15, fflags, x0
fcvt.d.w f20, x19
csrrs x19, fflags, x0
li x9, 2415919060
c.ld x14, 8(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x20, x17
fcvt.s.wu f17, x13, rup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x15, x16
c.ebreak
srl x13, x16, x18
srli x15, x15, 46
fcvt.l.d x18, f15, rne
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x18, x19, -1462
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x20
fmsub.d f16, f13, f14, f16, dyn
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x20, x19, x14
binvi x17, x18, 8
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x15
divu x20, x13, x18
c.addiw x15, 11
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x8)
li x9, 2415919070
lbu x13, 6(x9)
sext.h x16, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x18
fcvt.s.d f13, f15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4612695905829271579 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3129731352930895502 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x15, f16
csrrs x17, fflags, x0
addw x19, x19, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fround.d f14, f20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
max x13, x16, x15
mul x19, x14, x20
fli.d f17, -1.0
csrrs x16, fflags, x0
flt.s x20, f19, f17
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fsqrt.d f16, f14, rup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x20, x19, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x15, x16, x14
add.uw x17, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x16, x13
flt.d x18, f20, f16
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fleq.s x15, f16, f17
csrrs x19, fflags, x0
bseti x20, x14, 5
fcvt.s.lu f17, x20, rtz
csrrs x18, fflags, x0
sh2add.uw x17, x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x17, x19, -1978
fminm.s f14, f20, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x17, x18
c.lui x19, 0x18
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x10)
fmaxm.d f13, f13, f14
csrrs x15, fflags, x0
fround.s f16, f15, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x20
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x13, 1
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, frm, x13
ctz x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x13, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
clz x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x20, f19, f15
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 16(x9)
mulh x15, x16, x15
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 11(x12)
li x8, 2415919042
amomax.w.aq x16, x13, (x8)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x20, x14
fleq.s x20, f14, f19
csrrs x15, fflags, x0
ctzw x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x13
fnmadd.d f13, f19, f17, f19, rdn
csrrs x16, fflags, x0
fmaxm.s f14, f18, f16
csrrs x16, fflags, x0
fli.d f13, 0.25
csrrs x14, fflags, x0
fsgnjx.s f14, f19, f15
csrrs x16, fflags, x0
li x12, 2415919034
ld x19, 6(x12)
li x10, 2415919045
c.sw x15, 8(x10)
li x8, 2415919051
fsw f13, 12(x8)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x15, x13, 24
addiw x19, x19, 499
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 2(x12)
csrrs x16, fflags, x0
fcvt.d.w f20, x16
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x10)
li x12, 2415919069
amominu.w.aqrl x16, x19, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x19, 0xffffc
feq.d x13, f18, f15
csrrs x14, fflags, x0
fcvt.lu.d x16, f16, dyn
csrrs x15, fflags, x0
or x17, x14, x18
fmax.s f15, f13, f19
csrrs x19, fflags, x0
sh3add.uw x20, x19, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
xori x18, x13, -636
addiw x14, x13, -1237
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x14, x16
fmv.x.d x16, f19
csrrs x19, fflags, x0
li x12, 2415919062
c.lw x14, 0(x12)
bexti x16, x16, 35
fcvt.d.l f19, x19, dyn
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x20, -2002
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 2(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x20, x16, x18
fence.i
li x2, 2415919048
c.sdsp x18, 16(sp)
fcvt.lu.d x16, f13, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x17, (x10)
feq.s x19, f20, f15
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -17
feq.d x16, f13, f20
csrrs x15, fflags, x0
fcvt.s.d f17, f15, rup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
fcvt.s.lu f18, x17, dyn
csrrs x20, fflags, x0
li x9, 2415919035
li x15, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x14, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x17
lui x14, 647168
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 3(x8)
csrrs x20, fflags, x0
bseti x18, x16, 60
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x16
sh1add.uw x17, x19, x19
fclass.d x16, f14
csrrs x17, fflags, x0
fcvt.s.l f19, x19, rne
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 10(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x20, f15, f16
csrrs x14, fflags, x0
li x11, 2415919039
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x18, (x11)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x17
minu x13, x19, x17
ctzw x17, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 5(x9)
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x15, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x13, x18
li x11, 2415919054
amomin.d.aqrl x13, x17, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x13, x18, -1545
li x11, 2415919061
fld f17, 11(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 8
li x10, 2415919072
amominu.d x14, x20, (x10)
fli.s f17, 1.75
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 22
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x14, (x10)
li x9, 2415919066
fsw f19, 7(x9)
csrrs x16, fflags, x0
rem x20, x14, x16
orc.b x17, x13
fcvt.d.w f20, x16
csrrs x16, fflags, x0
feq.d x15, f20, f13
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x14, x19, 18
li x11, 2415919067
amoadd.w x19, x16, (x11)
li x9, 2415919050
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x17, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x16, x20
add.uw x15, x17, x16
li x8, 2415919051
amoor.d.aqrl x16, x20, (x8)
fltq.s x14, f15, f15
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x13
fence.i
li x12, 2415919033
amomaxu.d.aqrl x14, x13, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x17, (x11)
fcvt.d.s f15, f19
csrrs x18, fflags, x0
fence.tso
c.xor x13, x14
fence i, iorw
c.ebreak
fdiv.s f17, f14, f18, rdn
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x18, x19, -1849
remuw x13, x18, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x19, x15
sraiw x13, x14, 14
fcvt.w.d x13, f14, rtz
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x16, x18, x15
li x11, 2415919056
lb x20, 9(x11)
fmv.x.d x13, f18
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 13(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 27
li x8, 2415919047
amoxor.d.aqrl x16, x16, (x8)
li x18, -5125422474075327920
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x18
srlw x17, x16, x19
li x12, 2415919045
lb x19, 1(x12)
li x12, 2415919072
fsd f17, 8(x12)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x19, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x20, x20, x13
fleq.d x13, f19, f19
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x19
li x12, 2415919039
lb x18, 6(x12)
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x15
fleq.s x19, f16, f18
csrrs x16, fflags, x0
fence.i
mulw x17, x16, x18
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x13, (x12)
sub x20, x17, x14
bexti x15, x18, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 1511
mul x14, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1782840910 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1893920184 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f15, f13, f18, rne
csrrs x19, fflags, x0
cpop x19, x13
fmin.d f13, f16, f18
csrrs x19, fflags, x0
fsub.s f16, f20, f13, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x18
li x10, 2415919054
amomax.d.aqrl x20, x15, (x10)
fli.s f15, 0.3125
csrrs x19, fflags, x0
mulw x19, x20, x18
fcvt.lu.s x14, f15, rtz
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x16
cpop x16, x19
fsgnjn.s f20, f14, f13
csrrs x17, fflags, x0
sext.b x20, x14
fmaxm.s f19, f18, f16
csrrs x18, fflags, x0
li x8, 2415919064
lwu x19, 7(x8)
li x10, 2415919037
c.lw x13, 4(x10)
sll x20, x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rup
csrrs x17, fflags, x0
xori x16, x17, -13
fsub.d f20, f16, f13, dyn
csrrs x14, fflags, x0
fsub.s f14, f19, f19, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919064
amomin.w x18, x18, (x11)
csrrsi x15, mscratch, 14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -10
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x16
fmv.d.x f13, x20
csrrs x17, fflags, x0
li x10, 2415919050
amoswap.w.aqrl x20, x13, (x10)
fence.i
fmaxm.s f15, f19, f19
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x18, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x15, (x12)
li x9, 2415919047
amominu.w.aqrl x16, x19, (x9)
c.add x18, x13
c.andi x15, -5
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
li x11, 2415919049
lhu x14, 1(x11)
c.addiw x15, 28
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x18, fflags, x0
slli x19, x16, 20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x14, x15
flt.d x19, f17, f18
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x14, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 16(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x18, x19, x19
li x10, 2415919067
amomin.d x20, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919062
c.lw x15, 0(x8)
li x10, 2415919063
amoor.d x15, x16, (x10)
sh2add x20, x20, x15
c.slli x19, 45
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x10)
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x20, (x11)
fltq.s x19, f18, f14
csrrs x14, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, dyn
csrrs x15, fflags, x0
cpop x19, x20
li x10, 2415919044
amoand.d.aqrl x17, x14, (x10)
min x14, x15, x20
fltq.d x19, f20, f13
csrrs x18, fflags, x0
sh1add x15, x13, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x17, fflags, x0
sh2add.uw x15, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x16, x19, -828
li x10, 2415919061
li x14, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919051
amominu.w.aqrl x14, x14, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x18, (x8)
li x10, 2415919072
amoadd.d.rl x13, x17, (x10)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 12(x8)
mulhu x17, x13, x13
fence.i
c.srai x14, 14
fcvt.wu.d x18, f17, rup
csrrs x17, fflags, x0
li x11, 2415919060
amoswap.w.aqrl x14, x18, (x11)
fsgnj.d f20, f14, f18
csrrs x14, fflags, x0
fence.i
fence.tso
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
remuw x17, x14, x20
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sh2add x16, x13, x17
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 7(x9)
fcvt.lu.s x15, f16, rdn
csrrs x15, fflags, x0
min x14, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033
fsd f14, 14(x10)
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 20
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x20
remw x13, x14, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -1232
fence.i
subw x13, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919069
c.ldsp x15, 16(sp)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
addw x16, x14, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x16
srliw x16, x14, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x17
sll x18, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
orc.b x17, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x20, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x15
fsgnj.s f15, f15, f16
csrrs x15, fflags, x0
sltu x14, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2766831591 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1567628881 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x14, x13
fcvt.l.d x16, f18, dyn
csrrs x18, fflags, x0
sh3add x17, x19, x15
fli.d f20, nan
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 15(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0xffff0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
andi x20, x14, -360
srli x17, x20, 22
fmaxm.s f18, f14, f14
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
fcvt.s.l f15, x16, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x14, (x10)
fmv.x.w x13, f15
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
slti x16, x19, 26
c.addi x20, -2
csrrci x14, dscratch0, 8
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x17
c.nop
fmadd.s f15, f15, f18, f20, dyn
csrrs x17, fflags, x0
c.addi x13, -12
bseti x13, x16, 23
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x18, x19, x17
srl x15, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x20, (x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srli x19, x18, 21
slli.uw x17, x14, 28
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rup
csrrs x17, fflags, x0
c.ebreak
li x8, 2415919065
lbu x20, 2(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x14
bexti x13, x15, 51
c.xor x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x15, x13, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1448749192169296520 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2296339363058871362 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919064
lhu x14, 12(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919059
c.sdsp x20, 8(sp)
li x10, 2415919065
lbu x14, 7(x10)
li x12, 2415919047
c.sw x13, 12(x12)
mulhsu x16, x17, x20
addi x17, x13, -1030
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -762
csrrwi x16, mtval, 2
cpop x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f14, f13, f15, f15, dyn
csrrs x16, fflags, x0
fcvt.wu.d x15, f16, rdn
csrrs x19, fflags, x0
sh3add.uw x19, x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x13, x16, 1418
c.li x18, -7
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x20, fflags, x0
fcvt.lu.d x14, f13, dyn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x16, (x12)
fsgnjx.s f15, f15, f15
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x13, x18
li x10, 2415919057
amominu.d.aq x18, x20, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x14, f18, rdn
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x15
xor x17, x14, x14
feq.d x15, f14, f13
csrrs x18, fflags, x0
sltu x16, x16, x17
fence.i
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
fltq.s x20, f17, f13
csrrs x15, fflags, x0
bexti x19, x20, 57
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x18, x19
li x8, 2415919039
amomaxu.d x17, x15, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
bseti x19, x16, 63
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f15, f16, f20, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x16, x18, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x19
c.subw x15, x13
fcvt.d.wu f17, x13
csrrs x18, fflags, x0
addiw x14, x19, -1941
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x17
fcvt.wu.s x20, f19, rdn
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -16
fmul.s f20, f16, f13, rmm
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 13
li x12, 2415919049
lbu x17, 5(x12)
remuw x13, x19, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x19, -1847
mulw x15, x18, x14
lui x16, 942080
fmul.s f15, f19, f15, dyn
csrrs x13, fflags, x0
divu x20, x15, x16
bseti x19, x17, 20
fcvtmod.w.d x16, f15, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f15, f15, f20, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f15, f17, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032
lbu x18, 0(x8)
fcvt.s.d f13, f14, rdn
csrrs x20, fflags, x0
fltq.s x17, f20, f16
csrrs x18, fflags, x0
fcvt.l.s x15, f20, rmm
csrrs x19, fflags, x0
li x14, 6410389061635744463
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x14
sh3add x20, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x16, (x11)
fcvt.l.d x16, f14, rup
csrrs x17, fflags, x0
li x8, 2415919058
li x14, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x16, (x8)
fminm.s f14, f18, f15
csrrs x14, fflags, x0
li x10, 2415919049
amomin.d x14, x16, (x10)
remw x15, x13, x16
li x11, 2415919049
flw f18, 4(x11)
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x11)
csrrs x20, fflags, x0
fcvt.d.w f13, x20
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f16, f14, f17, f15, rtz
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x13, x18, 4
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x19
sub x20, x17, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x16, x17, x16
c.addw x15, x15
fli.d f16, 0x1.0p-4
csrrs x15, fflags, x0
fmv.x.w x20, f20
csrrs x19, fflags, x0
fmaxm.d f18, f18, f18
csrrs x16, fflags, x0
fcvt.l.d x19, f14, rdn
csrrs x17, fflags, x0
fcvt.d.lu f19, x19, rne
csrrs x18, fflags, x0
fleq.d x19, f19, f14
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 1(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rne
csrrs x19, fflags, x0
fcvt.lu.d x18, f19, rtz
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x15, 15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rdn
csrrs x17, fflags, x0
sltiu x13, x16, -112
fmul.s f19, f20, f18, dyn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033
flw f19, 1(x12)
csrrs x20, fflags, x0
fmul.s f14, f14, f13, rtz
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x20
fence.i
li x11, 2415919042
sb x13, 5(x11)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 16(x10)
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x14, 20
fsgnj.s f18, f17, f19
csrrs x20, fflags, x0
c.addi x18, -1
feq.s x13, f19, f19
csrrs x14, fflags, x0
fcvt.s.lu f15, x15, rdn
csrrs x18, fflags, x0
fltq.d x18, f15, f17
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
fence.i
minu x13, x20, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x19, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
mulhu x18, x19, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f17, x13, dyn
csrrs x17, fflags, x0
li x8, 2415919062
amoor.w.rl x19, x18, (x8)
fence iow, ior
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rup
csrrs x16, fflags, x0
froundnx.d f15, f14, dyn
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x14, x14, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1760
c.mv x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x14, x16, x20
subw x16, x18, x16
fsqrt.d f20, f13, rdn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 23
c.and x13, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 17
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.wu.s x17, f19, dyn
csrrs x15, fflags, x0
fsqrt.d f19, f16, dyn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x20
fcvt.lu.d x15, f18, dyn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x13, -1910
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x19
xor x16, x17, x13
binvi x15, x17, 15
lui x20, 442368
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x20, x13
fminm.d f14, f15, f15
csrrs x14, fflags, x0
divu x16, x14, x17
fence.i
li x10, 2415919060
amoadd.w.aq x19, x18, (x10)
li x12, 2415919046
c.lw x13, 8(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x16, fflags, x0
fmv.d.x f17, x15
csrrs x18, fflags, x0
fsub.s f13, f15, f16, dyn
csrrs x15, fflags, x0
li x2, 2415919055
c.ldsp x18, 0(sp)
fsub.s f18, f16, f13, rtz
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x19, x13, x17
sllw x18, x15, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x16
lui x19, 634880
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
addi x15, x15, 1076
fmaxm.s f15, f17, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f20, x18, rdn
csrrs x15, fflags, x0
binvi x16, x18, 10
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x19
bexti x17, x14, 40
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x20, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x14, (x10)
c.lui x15, 0x10
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.w f13, x16
csrrs x16, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x15, x14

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