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
li x13, 0xc3d8818e9715418c
li x14, 0xeae731772348a447
li x15, 0x8752fe1cce4bb488
li x16, 0xc69e2eedfb671e27
li x17, 0x5abe3955c828e895
li x18, 0x6244665db032d4b2
li x19, 0x8f4d16bdc3b04ec4
li x20, 0xbef0d7659c3ca58c
li x8, 0xfeb8c49df47419ac
fmv.d.x f13, x8
li x8, 0x7bb6dac824957a9e
fmv.d.x f14, x8
li x8, 0x225c007c40489cdb
fmv.d.x f15, x8
li x8, 0x564dccf48a886cc0
fmv.d.x f16, x8
li x8, 0xe1e6bc7ade81994a
fmv.d.x f17, x8
li x8, 0x3d6d512824b9c5ed
fmv.d.x f18, x8
li x8, 0xa632243b9b1c3c91
fmv.d.x f19, x8
li x8, 0x3d83c6109511a5e9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89d130980c007a54
sd x10, 0(x9)
li x10, 0x91aa4ac83d27ce0b
sd x10, 8(x9)
li x10, 0x9f9dcf8dacc546b0
sd x10, 16(x9)
li x10, 0x4ea0c9d403ed62ca
sd x10, 24(x9)
li x10, 0x72591bfa4d31db02
sd x10, 32(x9)
li x10, 0xf18088d2c207d630
sd x10, 40(x9)
li x10, 0x96130afc7e9f29cf
sd x10, 48(x9)
li x10, 0x9e101b9469043319
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
fclass.s x15, f14
csrrs x13, fflags, x0
addw x16, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -18
fltq.d x13, f16, f14
csrrs x20, fflags, x0
fcvt.s.w f15, x18, rdn
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 5(x11)
csrrs x13, fflags, x0
li x12, 2415919060
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x14, (x12)
srliw x17, x14, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rtz
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x13
c.nop
fcvt.d.w f19, x19
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -24
li x11, 2415919037
amominu.w.rl x18, x20, (x11)
fminm.d f18, f17, f19
csrrs x13, fflags, x0
sh3add.uw x15, x16, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 47
li x11, 2415919057
sb x19, 10(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f20, f18, f19, f15, dyn
csrrs x18, fflags, x0
sraw x17, x15, x20
fleq.s x19, f14, f18
csrrs x13, fflags, x0
fence.tso
sltiu x13, x14, -1246
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x17, x20
fadd.d f19, f13, f15, dyn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x20, (x8)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x8)
fcvtmod.w.d x15, f15, rtz
csrrs x17, fflags, x0
mulw x17, x14, x20
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 36
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f19, x13
csrrs x18, fflags, x0
xor x18, x19, x20
sh1add.uw x16, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x15, x16
clz x19, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 1(x8)
sh1add x13, x18, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x17, (x12)
c.and x14, x15
li x11, 2415919045
lbu x18, 0(x11)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
fli.d f20, 1.0
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0x1c
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x14, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919065
amoxor.w.rl x16, x13, (x11)
fmv.d.x f19, x19
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4642378034053362886 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9204600390299692613 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 10(x10)
csrrs x20, fflags, x0
c.lui x19, 0x18
divw x19, x19, x15
li x2, 2415919056
c.lwsp x20, 16(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
or x15, x20, x14
flt.s x13, f13, f14
csrrs x13, fflags, x0
froundnx.s f17, f13, rne
csrrs x14, fflags, x0
li x9, 2415919055
fld f15, 0(x9)
csrrs x20, fflags, x0
li x9, 2415919060
amomin.w x17, x18, (x9)
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x13, (x8)
c.ebreak
c.slli x19, 26
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 29
li x12, 2415919048
lw x20, 11(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x14, fflags, x0
sext.h x18, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x16, fflags, x0
fmax.d f13, f19, f19
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x17
c.and x14, x15
divw x15, x17, x15
remuw x16, x15, x13
fle.s x18, f20, f15
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x20, fflags, x0
fcvt.d.w f15, x13
csrrs x20, fflags, x0
xor x15, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x16, x16, x14
sh3add.uw x17, x13, x16
c.xor x15, x14
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x11)
sh2add x19, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x13, -819
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x20, x16, x13
fnmadd.s f14, f14, f17, f17, dyn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
c.srli x13, 41
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x17
fmax.d f13, f19, f18
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x14, -831
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x15, (x8)
c.mv x14, x20
li x10, 2415919048
amomaxu.w.aqrl x13, x15, (x10)
fminm.d f14, f20, f14
csrrs x18, fflags, x0
c.lui x20, 0xfffe4
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x20
li x2, 2415919051
c.swsp x18, 12(sp)
fence.i
min x16, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x14, x13, x19
fmaxm.s f17, f18, f13
csrrs x13, fflags, x0
remw x16, x13, x19
c.and x14, x13
c.lui x20, 0x1d
bclri x16, x17, 48
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x15, (x9)
fdiv.d f19, f13, f16, dyn
csrrs x18, fflags, x0
addiw x17, x20, -1045
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x17, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x13, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f16, f18, f20, f14, rup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x20, -613
bset x13, x20, x14
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rne
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x16, -1334
fcvt.s.lu f20, x17, rmm
csrrs x17, fflags, x0
li x12, 2415919051
lwu x17, 8(x12)
minu x14, x19, x15
li x12, 2415919043
amoadd.d.aq x20, x17, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x20, x14
fcvt.w.d x19, f18, rtz
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x13, f14, f15
csrrs x18, fflags, x0
ctzw x15, x17
li x8, 2415919034
amoadd.d.aq x14, x14, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x15, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 63
fli.s f15, 2.0
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 9(x8)
sh2add.uw x17, x18, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x19, x19, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 48
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x15, (x11)
c.andi x15, 28
cpopw x19, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x15
li x10, 2415919049
c.sd x15, 16(x10)
sub x19, x19, x20
bclr x16, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x13, 51
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x19, 1761
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x13
fround.d f19, f18, rdn
csrrs x13, fflags, x0
li x10, 2415919070
amominu.w.rl x13, x19, (x10)
slt x16, x13, x13
sh2add.uw x20, x15, x20
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x16, -345
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x16, x17
li x10, 2415919058
amoor.d.aq x20, x15, (x10)
addw x15, x13, x18
binv x13, x18, x15
andi x19, x13, -1425
fli.d f18, 256.0
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x18, (x12)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrsi x20, mtval2, 18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 60
li x11, 2415919055
amomaxu.w.aqrl x18, x16, (x11)
li x10, 2415919071
li x20, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x16, (x10)
fsgnjx.d f17, f19, f19
csrrs x14, fflags, x0
fmv.d.x f14, x20
csrrs x16, fflags, x0
slli.uw x13, x19, 26
sh2add.uw x15, x19, x15
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x11)
fmaxm.s f14, f19, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f20, f14, f16
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x17, x15, x16
mul x18, x18, x13
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 8(x10)
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rmm
csrrs x13, fflags, x0
remu x16, x19, x17
fnmsub.d f20, f16, f20, f15, dyn
csrrs x13, fflags, x0
fround.d f19, f14, dyn
csrrs x18, fflags, x0
c.lui x13, 0xfffff
csrrci x13, dscratch1, 13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x19, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x20, f13, f16
csrrs x14, fflags, x0
divw x18, x15, x19
fcvt.d.l f20, x19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x17, x20, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x17, x14
fence.i
fmv.w.x f16, x19
csrrs x15, fflags, x0
ctz x16, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 0(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 5
froundnx.d f14, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919048
c.ld x15, 0(x12)
fcvt.d.s f18, f18
csrrs x20, fflags, x0
c.ebreak
minu x19, x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
add x13, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x18, 0xffff9
li x12, 2415919051
amomin.w.aq x20, x17, (x12)
binvi x15, x15, 9
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x16, x15
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x8)
fsgnjx.d f18, f13, f13
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 60
flt.d x18, f15, f15
csrrs x19, fflags, x0
fcvt.wu.d x14, f16, rmm
csrrs x17, fflags, x0
feq.s x15, f16, f17
csrrs x16, fflags, x0
fmul.s f19, f14, f20, rne
csrrs x13, fflags, x0
fmv.x.w x18, f19
csrrs x16, fflags, x0
fleq.s x13, f15, f20
csrrs x19, fflags, x0
li x9, 2415919065
amoor.w x18, x19, (x9)
fsgnjn.d f19, f17, f17
csrrs x15, fflags, x0
c.addiw x17, -8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x16, x15, x13
fcvt.lu.s x19, f19, rdn
csrrs x15, fflags, x0
li x10, 2415919056
fld f20, 9(x10)
csrrs x16, fflags, x0
li x8, 2415919045
lb x20, 4(x8)
ori x16, x15, 1921
rem x13, x14, x15
binvi x14, x20, 43
li x8, 2415919060
flw f18, 10(x8)
csrrs x13, fflags, x0
fmsub.s f16, f15, f19, f13, dyn
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 49
or x15, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, rdn
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 7(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rdn
csrrs x15, fflags, x0
mul x16, x15, x17
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 4(x12)
fmaxm.d f13, f17, f16
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x13, x13
rem x14, x13, x16
sll x19, x20, x14
sext.h x14, x16
divw x17, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x20, x15, 1765
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x14, x16
fle.s x16, f15, f15
csrrs x13, fflags, x0
li x8, 2415919065
amoor.w x17, x20, (x8)
li x9, 2415919072
flw f13, 4(x9)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rtz
csrrs x18, fflags, x0
li x10, 2415919035
lbu x15, 0(x10)
li x8, 2415919062
c.lw x14, 8(x8)
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x14, x19, x16
c.ebreak
c.andi x14, 23
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x19
rem x18, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x13, -1836
sh2add x14, x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x13
ori x15, x14, -1796
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x19
fmin.d f15, f20, f15
csrrs x16, fflags, x0
fmaxm.d f15, f19, f15
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 29
li x11, 2415919037
fsd f18, 7(x11)
csrrs x14, fflags, x0
li x10, 2415919044
sb x15, 8(x10)
flt.s x15, f20, f15
csrrs x18, fflags, x0
fcvt.wu.d x19, f15, rmm
csrrs x15, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x19, 366
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x19, (x12)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
fclass.d x17, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1346163304 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1537445664 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence i, iw
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x18
li x10, 2415919068
sd x14, 9(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x17
sltu x20, x20, x16
fcvt.s.w f13, x19, rne
csrrs x13, fflags, x0
fsgnjx.d f20, f13, f17
csrrs x15, fflags, x0
fminm.s f13, f18, f15
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x15, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x15, (x8)
fmv.x.w x13, f15
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x17, x14
sh3add x13, x20, x19
fsqrt.d f15, f17, dyn
csrrs x16, fflags, x0
sh3add x17, x19, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x17
li x10, 2415919046
c.sw x14, 0(x10)
add x19, x13, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x14, 26
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x9, 2415919063
amoor.w.rl x14, x20, (x9)
fminm.d f19, f13, f13
csrrs x18, fflags, x0
fmadd.s f19, f16, f18, f20, rne
csrrs x13, fflags, x0
fmv.w.x f14, x15
csrrs x15, fflags, x0
cpop x20, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x16, x13
li x11, 2415919069
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x17, (x11)
addi x20, x16, 1572
fmaxm.s f19, f17, f17
csrrs x19, fflags, x0
fli.d f14, 128.0
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 715
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x20
fminm.d f17, f16, f13
csrrs x13, fflags, x0
fence.i
fence.i
fnmsub.s f17, f16, f15, f18, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rne
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 62
lui x20, 884736
fence.tso
li x9, 2415919069
amomax.d.aqrl x17, x15, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, dyn
csrrs x13, fflags, x0
fcvt.lu.d x19, f17, rmm
csrrs x13, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x16, (x11)
fnmsub.s f20, f19, f14, f14, rtz
csrrs x18, fflags, x0
li x8, 2415919068
amoswap.d x20, x18, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x20
c.add x18, x17
fence.i
c.li x20, -14
fcvt.d.s f18, f20
csrrs x17, fflags, x0
fcvtmod.w.d x17, f14, rtz
csrrs x16, fflags, x0
ctzw x17, x19
li x18, -7855333393473100767
csrrw x16, dscratch1, x18
li x10, 2415919046
amoswap.d.aq x20, x15, (x10)
li x10, 2415919065
lbu x19, 13(x10)
or x18, x16, x14
li x11, 2415919040
li x15, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x14, (x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x17, x14
fmv.w.x f16, x16
csrrs x18, fflags, x0
fmsub.d f13, f19, f14, f19, dyn
csrrs x18, fflags, x0
c.lui x16, 0x1b
csrrci x17, instret, 11
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 11(x8)
fsgnjn.s f20, f13, f15
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
max x14, x20, x20
fsgnjn.s f13, f13, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f16, f19, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x13, 12
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x13, (x9)
sh1add x18, x17, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x13
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x15, 61
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 0.3125
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x13, 53
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x16, x19, x18
divu x14, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x16
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rtz
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x14, (x11)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x20
fcvt.s.lu f19, x19, dyn
csrrs x17, fflags, x0
bext x13, x15, x18
min x17, x16, x14
li x9, 2415919062
ld x13, 6(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x18
srai x16, x20, 61
bclri x19, x19, 32
fmul.d f20, f13, f17, rdn
csrrs x13, fflags, x0
li x10, 2415919045
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x14, (x10)
c.addiw x14, 19
li x10, 2415919050
fsw f20, 10(x10)
csrrs x13, fflags, x0
bseti x18, x19, 6
min x18, x14, x15
fcvt.d.lu f13, x17, dyn
csrrs x16, fflags, x0
maxu x19, x15, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x20, x18, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x16, (x12)
fltq.d x13, f20, f17
csrrs x14, fflags, x0
fcvt.d.s f20, f14
csrrs x13, fflags, x0
fcvt.d.l f17, x13, rmm
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fmul.s f14, f20, f20, rmm
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x20, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
sext.h x18, x16
fmv.x.d x14, f15
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x15
fence.tso
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x15
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 11(x10)
fcvtmod.w.d x20, f13, rtz
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 11(x9)
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919058
c.lw x15, 16(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x20, x14
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x13
li x11, 2415919071
lbu x18, 2(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 4404628021016933216
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x17
li x10, 2415919069
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f15, f18, f13
csrrs x17, fflags, x0
fmin.s f19, f13, f18
csrrs x17, fflags, x0
fadd.d f14, f18, f17, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
fcvt.w.s x16, f20, rmm
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x15
c.addw x15, x14
fround.s f15, f20, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x18, x18, x16
c.li x14, 8
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x20, -700
srlw x17, x17, x18
li x8, 2415919069
amomax.d.aq x14, x13, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rmm
csrrs x19, fflags, x0
sh1add.uw x18, x18, x20
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 13(x10)
fle.s x20, f14, f14
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x14, (x10)
sltu x18, x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
fclass.d x20, f13
csrrs x15, fflags, x0
li x12, 2415919059
amominu.d x13, x17, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x13, x18, -1670
fcvt.wu.d x13, f19, rup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 19
fmax.d f20, f14, f16
csrrs x19, fflags, x0
li x2, 2415919051
c.swsp x16, 8(sp)
remw x17, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x17, x18, (x9)
c.and x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rdn
csrrs x20, fflags, x0
srlw x15, x19, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x17
feq.s x15, f20, f20
csrrs x15, fflags, x0
fcvt.d.w f20, x14
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 5(x9)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 3(x8)
csrrs x19, fflags, x0
fltq.d x15, f13, f16
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 23
li x10, 2415919040
amoxor.w.rl x18, x13, (x10)
li x11, 2415919048
amomax.w.rl x20, x13, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x18, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x17, (x10)
c.mv x13, x18
li x20, 9104978374089421116
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x20
li x11, 2415919054
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x16, (x11)
fcvt.d.s f15, f19
csrrs x16, fflags, x0
mul x19, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 18
li x9, 2415919050
flw f20, 16(x9)
csrrs x20, fflags, x0
li x12, 2415919050
fsd f19, 2(x12)
csrrs x16, fflags, x0
li x10, 2415919068
lhu x13, 9(x10)
ctz x20, x13
feq.s x13, f13, f18
csrrs x14, fflags, x0
fadd.d f16, f15, f20, rup
csrrs x16, fflags, x0
flt.s x20, f20, f17
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x20, x15
fround.d f20, f14, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f17, f19, rup
csrrs x14, fflags, x0
fcvt.d.wu f18, x19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
sh3add x19, x20, x13
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.b x16, x14
c.or x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f13, x14
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x19, x19
xor x19, x14, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x11, 2415919062
amoswap.d.aqrl x19, x15, (x11)
li x12, 2415919047
amoswap.w x19, x16, (x12)
fence orw, rw
fsub.s f14, f19, f18, rtz
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, dyn
csrrs x18, fflags, x0
min x14, x20, x17
feq.s x17, f19, f14
csrrs x14, fflags, x0
binv x16, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x13, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
sh3add.uw x20, x19, x13
c.ebreak
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x20, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
fsgnj.s f13, f20, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 675306551 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1264948059 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x13, x14
fcvt.w.d x15, f17, rne
csrrs x19, fflags, x0
li x12, 2415919062
lbu x14, 4(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x18, 52
li x2, 2415919056
c.lwsp x20, 0(sp)
sh1add.uw x17, x19, x16
zext.h x19, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x18, (x9)
remu x16, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x16, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraiw x16, x14, 22
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x19, fflags, x0
fadd.s f20, f17, f18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f20, x18, rmm
csrrs x15, fflags, x0
fminm.s f20, f14, f13
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
div x15, x20, x16
slt x18, x14, x20
addiw x18, x13, 230
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rdn
csrrs x20, fflags, x0
clzw x17, x18
fsqrt.s f17, f15, rdn
csrrs x13, fflags, x0
c.srli x13, 53
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 8(x11)
fclass.s x18, f15
csrrs x15, fflags, x0
c.nop
fltq.d x13, f13, f19
csrrs x17, fflags, x0
binvi x14, x20, 36
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rup
csrrs x19, fflags, x0
sraiw x15, x15, 22
li x2, 2415919068
c.lwsp x15, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
max x17, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 11
flt.s x17, f20, f16
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x19, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x20, 1338
mulh x18, x15, x16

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