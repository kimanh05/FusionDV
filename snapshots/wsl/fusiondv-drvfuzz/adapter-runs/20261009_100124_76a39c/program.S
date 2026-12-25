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
li x13, 0x9725ce2982b99c89
li x14, 0xbf4fcce73d6a8678
li x15, 0x96219811e2d9fc48
li x16, 0xf44b96764dd38bf3
li x17, 0x151fe567844a3182
li x18, 0xf110197c50f91510
li x19, 0x55e8c76e00f8135b
li x20, 0x8cdfac193dd0759f
li x8, 0xb00e8190366be548
fmv.d.x f13, x8
li x8, 0x4406b2bed69f6368
fmv.d.x f14, x8
li x8, 0x562809f51b45b3af
fmv.d.x f15, x8
li x8, 0x5b201161425167e3
fmv.d.x f16, x8
li x8, 0x4a8b25449193c2da
fmv.d.x f17, x8
li x8, 0x7dda5a1e5029a91c
fmv.d.x f18, x8
li x8, 0xaa5b16e2a5389a37
fmv.d.x f19, x8
li x8, 0x86f2596aad062934
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47b6ed9325af2d14
sd x10, 0(x9)
li x10, 0x748676641ff404b8
sd x10, 8(x9)
li x10, 0x6c958e79945854b6
sd x10, 16(x9)
li x10, 0xc9dc50492fca5dd0
sd x10, 24(x9)
li x10, 0xc7ee689e6c2b281e
sd x10, 32(x9)
li x10, 0xf8de3dfc45dff0a1
sd x10, 40(x9)
li x10, 0xfd0cfbf2dd97258b
sd x10, 48(x9)
li x10, 0x98840dc2ef706bb0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x20, x19, 78
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f17, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f14, 4.0
csrrs x20, fflags, x0
fltq.d x18, f18, f19
csrrs x17, fflags, x0
c.andi x15, 14
li x10, 2415919063
amomin.w.aqrl x17, x20, (x10)
fsgnjn.d f18, f20, f20
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x14, x15, x15
fence.i
csrrci x20, fflags, 2
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 851968
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -26
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x20, 17
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x17, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x20, x14, x18
li x11, 2415919062
amominu.w x13, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1243
sltiu x17, x19, -265
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 14
c.add x17, x16
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x15, x19, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x19, (x9)
c.addi x16, 24
fence or, ior
sext.b x14, x15
add.uw x17, x15, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 50
fence.i
ctz x14, x15
li x2, 2415919054
c.sdsp x13, 16(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x19, x13, 31
fmaxm.d f14, f20, f17
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 337
fmv.d.x f20, x17
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x16, fflags, x0
fltq.s x15, f13, f20
csrrs x15, fflags, x0
li x12, 2415919049
sw x15, 11(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x11, 2415919048
sb x14, 1(x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x17
fcvt.d.w f16, x14
csrrs x13, fflags, x0
fclass.s x19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x15, x15, 1459
sub x15, x14, x15
fmax.d f15, f13, f15
csrrs x17, fflags, x0
remu x15, x18, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 16(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x19, x14
fsub.d f13, f13, f17, rne
csrrs x18, fflags, x0
fleq.d x17, f18, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
sll x14, x14, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
fmsub.d f13, f19, f16, f18, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 0
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x14, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 5
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x14, 18
bclr x18, x16, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x9)
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 16
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, dyn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x17, x16, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919047
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x17, (x11)
li x13, -3965726525004999990
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, mscratch, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x18, fflags, x0
clzw x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x20, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x16, f14, f19
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x13, 54
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x15, x16, 44
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 12(x9)
csrrs x20, fflags, x0
fsgnjn.d f20, f16, f16
csrrs x18, fflags, x0
xor x18, x17, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
slli.uw x16, x17, 63
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x8)
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 1
flt.s x19, f16, f13
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033
c.ld x13, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 14(x9)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 3
fcvtmod.w.d x18, f16, rtz
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f17, f18, f16, f18, dyn
csrrs x15, fflags, x0
addi x20, x19, 1313
fence.i
c.li x20, -31
csrrwi x14, instret, 11
fmin.s f13, f13, f13
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f13, f19, f20
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x20, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x13, x20, -430
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 0(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x17, -1819
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x17, f18, f19
csrrs x17, fflags, x0
rem x18, x16, x20
c.li x20, -21
li x10, 2415919068
ld x13, 13(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
orc.b x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x13, 34
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x13, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x17
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 10(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x20, (x9)
li x12, 2415919056
amomaxu.d.rl x16, x15, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 14
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 5(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x14, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x2, 2415919050
c.ldsp x17, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
min x20, x15, x14
csrrwi x20, mcause, 0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 53
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x20, x18
remw x16, x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x14, x13, x16
fmin.d f16, f14, f18
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2022814920495251924 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3189012366734004555 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh2add x18, x17, x20
max x14, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x19, 1497
fcvt.d.s f13, f20
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x17, fflags, x0
sltu x17, x16, x16
fminm.d f20, f20, f15
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x16, (x9)
fence orw, i
sra x17, x18, x16
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x16
remu x13, x20, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rdn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x19, 1478
fmv.x.d x13, f13
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x15, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x8)
csrrs x13, fflags, x0
fence.i
bext x13, x20, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x15
fltq.d x18, f19, f16
csrrs x13, fflags, x0
fmin.d f15, f14, f16
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f14, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x15, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x19, 1958
bset x13, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x19, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2363353186 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2824229604 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x18
ctzw x18, x13
fence.tso
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 3(x8)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -22
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 9(x12)
sltu x14, x20, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x13, (x10)
fcvt.d.lu f18, x18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fmaxm.s f16, f16, f13
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.sub x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x19
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x14, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1419605235 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2883685841 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 7(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x16
sll x20, x16, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rup
csrrs x17, fflags, x0
ctz x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x20, (x9)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 974848
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x13, f19, f15
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x13
li x8, 2415919040
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x20, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rup
csrrs x15, fflags, x0
li x10, 2415919068
fld f13, 15(x10)
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x8)
csrrs x20, fflags, x0
fli.s f19, 0.3125
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x19, 50
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 50
csrrsi x20, dpc, 13
fmsub.d f13, f16, f20, f18, rne
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 8(x8)
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x16, (x8)
li x9, 2415919058
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x17, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x19, 699
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x18, 57
fmin.s f17, f20, f20
csrrs x14, fflags, x0
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
bexti x15, x16, 25
mulhu x16, x19, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 12
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x16, (x8)
fmadd.s f13, f18, f20, f20, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.d f18, f18, dyn
csrrs x18, fflags, x0
li x10, 2415919044
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x17, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
fleq.d x16, f17, f18
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x16, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x14, x15, 716
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x15, -519
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x16, fflags, x0
fminm.d f15, f15, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x17
fmadd.s f19, f15, f18, f20, dyn
csrrs x15, fflags, x0
fcvt.w.s x14, f13, rup
csrrs x14, fflags, x0
li x12, 2415919047
amoand.d.aq x18, x16, (x12)
fcvt.wu.d x14, f13, rup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x14, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x17, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 263
fence.i
fli.d f17, min
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f19, f16, f14
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x19, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919055
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x17, fflags, x0
li x2, 2415919055
c.lwsp x17, 12(sp)
fle.d x17, f17, f18
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 52
flt.d x19, f13, f16
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x13
c.add x15, x18
fli.s f13, 0.75
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 0(x12)
ctz x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x16
ctz x17, x14
fmax.s f16, f13, f13
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -29
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x16, x17, 59
li x2, 2415919033
c.swsp x16, 8(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x18, (x10)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x12)
sllw x14, x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 45
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x20, x16
fcvt.s.wu f20, x18, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
srai x18, x19, 27
feq.s x15, f14, f15
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2272939337411610442 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5037991514251363887 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f14, f15, f20, f17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
fnmadd.s f14, f17, f16, f15, dyn
csrrs x13, fflags, x0
fmv.x.d x18, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x16, x20, -1926
li x14, 1 # SDModel boundary_value: integer boundary operand
min x13, x14, x16
li x12, 2415919054
amoxor.w.rl x13, x19, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f17, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x18, (x8)
fence io, w
fcvt.s.w f17, x15, rmm
csrrs x17, fflags, x0
divuw x14, x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x18, fflags, x0
li x9, 2415919036
ld x16, 2(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x20, (x10)
li x11, 2415919047
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x15, (x11)
li x10, 2415919054
li x19, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x16, (x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 2(x10)
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
fcvt.d.wu f20, x18
csrrs x20, fflags, x0
sh3add.uw x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x17, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f16, f20, f14, f14, dyn
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1307
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x18, x14, x16
li x12, 2415919035
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x20, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 3
fmsub.d f15, f17, f17, f13, rmm
csrrs x14, fflags, x0
fnmadd.s f17, f15, f18, f20, dyn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
add x13, x15, x16
bset x13, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x14, 582
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x14
lui x16, 266240
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x17, -522
li x12, 2415919051
amomin.w x17, x20, (x12)
fnmsub.s f18, f14, f13, f16, dyn
csrrs x15, fflags, x0
maxu x13, x20, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x13, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x20, 35
and x18, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 29
fcvt.w.s x17, f18, dyn
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x14, (x9)
fminm.d f19, f19, f18
csrrs x14, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x18, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x18, x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x16, x14, 1020
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x19
c.lui x13, 0x7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
c.slli x16, 37
li x10, 2415919043
amominu.d.aq x16, x15, (x10)
sh3add.uw x19, x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 58
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x15, 303104
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x16, (x8)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 63
li x10, 2415919048
amoand.w.aq x13, x15, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x18, x17, 4
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x18, fflags, x0
fmsub.s f18, f20, f17, f15, dyn
csrrs x15, fflags, x0
slli.uw x14, x17, 7
addw x16, x15, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f15, x13, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x19, x19, 51
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x14, (x11)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x9)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x20
fence.i
c.or x15, x15
fmv.d.x f13, x17
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x17, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 1262
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x13, fflags, x0
fcvt.wu.s x20, f20, rne
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 0(x9)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
divu x16, x13, x13
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x20
fnmsub.d f15, f16, f13, f16, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x15, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f14, f14
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x13, -835
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f16, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x18, x14, x18
lui x15, 716800
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 0(x11)
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x13, (x12)
li x10, 2415919063
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 46
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 17
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 15(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 18
li x12, 2415919045
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f14, f18, f17, f17, rup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x20, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 19
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 5(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
zext.h x15, x17
fmv.w.x f17, x15
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x8)
flt.d x19, f20, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
lui x14, 192512
fsub.s f13, f20, f20, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x13, x14, 59
binvi x20, x16, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x18, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x14
li x17, 55
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, fcsr, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x16
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 3(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x13, x16
max x13, x15, x15
fminm.s f17, f14, f13
csrrs x14, fflags, x0
fcvt.d.s f14, f20
csrrs x13, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f15, f16, dyn
csrrs x16, fflags, x0
li x8, 2415919054
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x20, (x10)
fli.d f17, 16.0
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x15
li x12, 2415919048
amomin.w.rl x16, x15, (x12)
csrrsi x16, time, 25
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x19, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919036
amoor.d x13, x19, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x15, 1596
sh1add x13, x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x20, (x11)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x20
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 11(x8)
fmadd.d f15, f17, f19, f17, rup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rmm
csrrs x15, fflags, x0
sh2add.uw x16, x19, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x16
c.mv x14, x18
li x11, 2415919057
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x17, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x18, x13
c.li x20, -30
fnmsub.d f17, f13, f13, f18, dyn
csrrs x16, fflags, x0
li x2, 2415919070
c.ldsp x20, 0(sp)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x9)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x19
c.addiw x13, 5
fminm.s f17, f18, f13
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fli.s f14, 8.0
csrrs x19, fflags, x0
andi x18, x17, -1932
lui x20, 237568
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 40
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
clzw x19, x14
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 1(x10)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fmv.w.x f18, x19
csrrs x17, fflags, x0
flt.d x20, f16, f16
csrrs x13, fflags, x0
li x9, 2415919057
amomax.w.aqrl x16, x19, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x13, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x13, x18
fminm.d f13, f17, f19
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 2(x10)
csrrs x14, fflags, x0
li x12, 2415919033
lb x19, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -7748851830297957922
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch1, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, dyn
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x20, x14, -383
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 19
fence iow, ior
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x17, (x11)
fdiv.s f16, f20, f16, dyn
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 5(x8)
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x16, 235
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f17, f15, dyn
csrrs x20, fflags, x0
fmaxm.d f15, f17, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f18, f17, f20
csrrs x18, fflags, x0
fnmadd.d f17, f16, f16, f20, rup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 61
slti x14, x17, -197
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x16, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x13, x16
or x18, x13, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x14, (x11)
xor x18, x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 26
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919066
amoand.w.rl x18, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x15, -2
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x15, x14, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
sllw x20, x14, x13
fleq.d x19, f16, f18
csrrs x18, fflags, x0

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