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
li x13, 0xda3665f1b2b44f29
li x14, 0x4ab99dffc7078101
li x15, 0x49f1c344ac3e8f16
li x16, 0xa357a886aa5ba478
li x17, 0x1e9d845eb747cd99
li x18, 0x8016ed7dc62d533a
li x19, 0x75ef38a6a9ecea4e
li x20, 0x773b7331276fbceb
li x8, 0x93db884771b60b21
fmv.d.x f13, x8
li x8, 0xc6dcab6333a57a4
fmv.d.x f14, x8
li x8, 0x5c7409ac0e179170
fmv.d.x f15, x8
li x8, 0x41a537aada3f0fcb
fmv.d.x f16, x8
li x8, 0x49e652c58f8b89a8
fmv.d.x f17, x8
li x8, 0xcc660f922ef15634
fmv.d.x f18, x8
li x8, 0x10980925b582b87f
fmv.d.x f19, x8
li x8, 0x4e57f862d05940c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcc6a8cbae4127156
sd x10, 0(x9)
li x10, 0x8f0c7a9e4b04725c
sd x10, 8(x9)
li x10, 0xe01584a5622fa4a4
sd x10, 16(x9)
li x10, 0x9e8dd1f3f6571ad1
sd x10, 24(x9)
li x10, 0xc38ba188a801b491
sd x10, 32(x9)
li x10, 0xf250b82dc0d78545
sd x10, 40(x9)
li x10, 0x431586f20c1fc0ca
sd x10, 48(x9)
li x10, 0xec2aea8235b4e71b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrsi x19, dpc, 4
sext.h x16, x14
li x10, 2415919069
amoswap.d x13, x16, (x10)
bext x16, x16, x15
fnmsub.d f19, f19, f19, f13, rup
csrrs x14, fflags, x0
fcvt.d.lu f18, x20, rdn
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x19, fflags, x0
bclri x16, x15, 39
fminm.s f19, f17, f19
csrrs x19, fflags, x0
fmv.w.x f14, x14
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x17, x14
li x11, 2415919063
c.ld x13, 0(x11)
srliw x20, x18, 31
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
sraw x15, x17, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x18, x16, (x9)
li x11, 2415919068
sb x15, 4(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919067
c.lw x14, 0(x9)
li x12, 2415919071
fsw f20, 1(x12)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 8(x12)
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 36
fnmadd.s f13, f16, f18, f16, rtz
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x15, x14, 62
fleq.d x15, f15, f13
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x15
fle.d x17, f15, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 15(x9)
sext.h x14, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x15, 36
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 3(x8)
min x17, x17, x15
fcvt.s.lu f13, x19, rtz
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 5(x11)
csrrs x19, fflags, x0
ctz x18, x20
fence.i
flt.s x16, f20, f19
csrrs x14, fflags, x0
fsgnj.s f15, f17, f20
csrrs x20, fflags, x0
xor x16, x18, x15
li x8, 2415919046
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x14, (x8)
fcvt.d.lu f16, x15, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x20, (x12)
fence.i
slli x20, x17, 33
mulhu x13, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5132195363010581417 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x11, 2415919070
amoand.w x17, x14, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x16, x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fleq.s x15, f15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x14, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x15
lui x13, 184320
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x14, -798
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f18, f20, f13, dyn
csrrs x14, fflags, x0
fleq.d x17, f15, f17
csrrs x19, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x20
lui x14, 290816
fltq.s x15, f15, f19
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x15
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ow, iw
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x15
fleq.s x18, f17, f16
csrrs x13, fflags, x0
fltq.d x19, f19, f18
csrrs x18, fflags, x0
c.addiw x13, -16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x16, x13, (x11)
fmax.s f17, f15, f13
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x19, -1920
fcvt.l.d x18, f17, dyn
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 8
fnmsub.s f15, f14, f19, f19, dyn
csrrs x14, fflags, x0
remw x16, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 6
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
fltq.d x18, f19, f16
csrrs x18, fflags, x0
clz x15, x20
c.ebreak
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -237
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x18, f14
csrrs x15, fflags, x0
li x11, 2415919045
c.sd x13, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x16, fflags, x0
binv x16, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x13
fmsub.d f20, f20, f18, f18, dyn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 15
bclr x16, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6348451770500598967 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x19, fflags, x0
fsqrt.s f17, f16, dyn
csrrs x15, fflags, x0
li x9, 2415919035
c.sd x15, 16(x9)
csrrwi x18, dscratch0, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x15
slti x13, x17, 1008
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x16
fmv.x.w x18, f16
csrrs x17, fflags, x0
addi x15, x16, 1046
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4197836272263780799 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9123409143122020411 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f16, f17
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
div x16, x13, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 8(x12)
csrrs x17, fflags, x0
sext.h x16, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x19, 38
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 52
li x12, 2415919069
amomaxu.d.rl x13, x18, (x12)
fmv.w.x f17, x20
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f20, f13, f16, f19, rup
csrrs x14, fflags, x0
fleq.s x19, f20, f18
csrrs x20, fflags, x0
max x13, x13, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7751890905947044539 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5360991359482179891 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x18, x17, 1255
srl x14, x20, x18
li x9, 2415919049
lw x15, 6(x9)
rem x13, x20, x16
fminm.d f16, f13, f14
csrrs x19, fflags, x0
li x10, 2415919058
amoxor.w x17, x18, (x10)
sh3add x20, x17, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x15, x15, -365
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x18, x20, x17
li x10, 2415919035
ld x17, 2(x10)
fltq.s x15, f16, f14
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x14
li x12, 2415919054
amomaxu.w.rl x16, x19, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 0(x10)
mulhu x16, x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
mulw x16, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 791137111 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1106907761 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x15, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 9
li x11, 2415919059
sh x13, 10(x11)
fmul.s f17, f19, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 2(x10)
li x12, 2415919048
lhu x18, 12(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 16
fence.i
lui x19, 577536
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
fround.d f19, f14, rtz
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x16, x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x20, x16, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x13, (x12)
sext.h x14, x14
c.sub x14, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 8(x12)
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x14, x14, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x16, x19, x16
fnmadd.d f13, f17, f17, f14, dyn
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x9)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 5(x9)
sext.b x17, x14
c.slli x18, 12
and x14, x20, x18
orc.b x16, x18
fltq.s x15, f13, f13
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
minu x16, x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, -8
flt.s x20, f19, f13
csrrs x17, fflags, x0
fmul.d f19, f17, f17, dyn
csrrs x14, fflags, x0
fsub.s f18, f16, f19, rup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x9, 2415919064
amoor.w.aqrl x19, x16, (x9)
fence.i
slliw x17, x19, 14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x13, (x12)
li x9, 2415919046
amoor.w.rl x20, x17, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x16, 10
li x8, 2415919054
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x15, (x8)
fmin.d f15, f18, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f13, x13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x19, f19, rtz
csrrs x17, fflags, x0
fleq.d x19, f16, f13
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x19, (x10)
subw x14, x15, x19
fdiv.d f13, f19, f13, rdn
csrrs x14, fflags, x0
slli.uw x18, x13, 33
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f13, f13, f13, dyn
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x19, x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x17, x18
li x8, 2415919057
fld f18, 2(x8)
csrrs x13, fflags, x0
c.addi x13, 19
li x11, 2415919064
c.ld x15, 16(x11)
binv x13, x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x8, 2415919046
ld x19, 13(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x17
flt.d x15, f14, f16
csrrs x13, fflags, x0
li x11, 2415919036
lb x18, 7(x11)
c.li x17, -29
fence.i
ctzw x13, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x16, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 26
cpopw x20, x16
fclass.s x13, f15
csrrs x19, fflags, x0
li x2, 2415919071
c.swsp x13, 4(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x15
li x11, 2415919056
sb x15, 8(x11)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x16, f14, f15
csrrs x14, fflags, x0
fence.i
c.nop
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x13, (x10)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x12)
csrrs x17, fflags, x0
fli.s f16, 0.625
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x17, 57
fleq.s x14, f19, f20
csrrs x15, fflags, x0
fadd.d f18, f19, f15, rmm
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x9)
csrrci x13, fflags, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919035
li x13, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x19, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f16, x18
csrrs x15, fflags, x0
li x8, 2415919057
fld f18, 8(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f13, f14, f17
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x18
c.xor x13, x14
li x12, 2415919063
amominu.w.aqrl x14, x13, (x12)
fmaxm.s f20, f15, f15
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f17, f15, f19
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919063
lb x13, 4(x12)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x20, (x11)
fmadd.d f13, f13, f13, f13, rtz
csrrs x14, fflags, x0
slti x17, x16, 1310
fcvt.d.w f15, x18
csrrs x13, fflags, x0
sltiu x16, x18, -34
bclr x16, x18, x17
fence r, ir
mulhu x13, x20, x16
fsgnjn.s f19, f16, f16
csrrs x20, fflags, x0
binvi x15, x17, 19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x14, x20
csrrwi x19, dscratch0, 25
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 946
c.addi16sp sp, 16
fround.s f13, f14, dyn
csrrs x15, fflags, x0
fleq.s x17, f20, f16
csrrs x14, fflags, x0
fleq.d x13, f17, f17
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x13, 1607
li x2, 2415919058
c.swsp x13, 4(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x15, (x12)
c.and x14, x13
c.ebreak
fmv.w.x f18, x14
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x17, -577
li x9, 2415919068
sd x18, 7(x9)
fltq.d x14, f18, f13
csrrs x13, fflags, x0
fround.d f16, f19, rtz
csrrs x16, fflags, x0
srlw x14, x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 29
li x8, 2415919065
sh x19, 6(x8)
li x12, 2415919061
amomaxu.d.aq x16, x18, (x12)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 10(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x13, fflags, x0
fminm.s f16, f20, f19
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x13
flt.d x18, f15, f18
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rne
csrrs x14, fflags, x0
li x10, 2415919049
sw x18, 10(x10)
fsgnj.s f14, f14, f20
csrrs x20, fflags, x0
fsgnjn.s f13, f13, f20
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x19, x20
slt x13, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919047
amomax.w.aqrl x13, x16, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x16, x18, x17
fmsub.s f19, f15, f20, f16, dyn
csrrs x18, fflags, x0
fence io, iorw
li x2, 2415919047
c.sdsp x18, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x13, x13, x15
ctz x17, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 1(x9)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 2(x10)
csrrs x18, fflags, x0
fence.i
c.ebreak
li x9, 2415919065
sd x13, 15(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
or x20, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
min x19, x19, x13
xor x17, x15, x19
c.li x20, 4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.s x18, f19
csrrs x14, fflags, x0
fminm.s f20, f16, f17
csrrs x17, fflags, x0
li x2, 2415919060
c.swsp x18, 4(sp)
sllw x14, x17, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x19, x19, 6
c.and x14, x15
divu x19, x15, x15
add.uw x13, x20, x14
lui x14, 159744
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fcvt.wu.d x15, f15, dyn
csrrs x13, fflags, x0
fcvt.s.d f15, f20, rne
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x19, 2
divuw x19, x20, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
mul x17, x20, x19
fltq.d x20, f19, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6494694899800346275 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x18, f17, f13
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x14, x19, x17
froundnx.d f18, f14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x14, x14, x18
li x10, 2415919069
amominu.d x19, x14, (x10)
mulw x18, x17, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x15, (x8)
feq.s x20, f20, f16
csrrs x18, fflags, x0
li x12, 2415919066
lh x19, 13(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f19, f19, f14, rtz
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x15, -876
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x19, (x9)
li x11, 2415919038
fld f16, 12(x11)
csrrs x19, fflags, x0
addi x14, x17, -15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
fmsub.d f17, f13, f18, f17, dyn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x15, x14
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2415919043
lb x20, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919072
lw x15, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x14, fflags, x0
fdiv.d f20, f14, f16, rup
csrrs x13, fflags, x0
maxu x15, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 35
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
fli.d f13, 256.0
csrrs x14, fflags, x0
fltq.d x13, f15, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x15, x17, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x14, x20
srliw x13, x20, 22
fcvt.wu.d x14, f19, rdn
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x14, x15
fle.s x19, f20, f18
csrrs x13, fflags, x0
fadd.d f17, f16, f16, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 29
fcvt.d.w f15, x16
csrrs x13, fflags, x0
divw x20, x18, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
slliw x18, x16, 1
fence o, r
c.or x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x16, (x11)
fcvt.l.s x20, f20, rup
csrrs x15, fflags, x0
li x8, 2415919056
amoor.d x17, x18, (x8)
slli x14, x20, 23
fround.s f14, f20, dyn
csrrs x17, fflags, x0
binvi x16, x17, 44
li x12, 2415919032
amoand.d.aq x18, x13, (x12)
sh1add x13, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x18, f18, dyn
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 60
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 216
li x10, 2415919063
amoadd.w.aq x17, x15, (x10)
fli.d f17, 0.375
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
c.srai x14, 9
cpop x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bset x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x14, x19, x16
sext.h x17, x18
sh3add.uw x19, x18, x17
fence.i
li x8, 2415919066
amominu.d.aq x20, x13, (x8)
fmadd.s f19, f18, f14, f15, dyn
csrrs x19, fflags, x0
fmadd.d f20, f15, f13, f14, dyn
csrrs x18, fflags, x0
fence.i
fence.i
c.or x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x15, x18
sh1add x18, x14, x14
li x9, 2415919049
amoand.w.aqrl x18, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x18
fnmsub.s f17, f17, f13, f19, rne
csrrs x19, fflags, x0
sraiw x16, x14, 21
fmax.s f17, f14, f18
csrrs x13, fflags, x0
li x12, 2415919037
flw f16, 5(x12)
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x16, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x16
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x13
fmaxm.d f18, f18, f18
csrrs x15, fflags, x0
fleq.s x19, f17, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
sh2add.uw x16, x17, x14
li x11, 2415919040
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x13, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fsub.d f20, f19, f14, dyn
csrrs x14, fflags, x0
froundnx.s f17, f18, rup
csrrs x20, fflags, x0
mul x19, x14, x19
sltiu x18, x15, -293
fleq.s x17, f17, f15
csrrs x14, fflags, x0
srl x16, x19, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 724992
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fltq.d x18, f17, f15
csrrs x18, fflags, x0
li x2, 2415919043
c.sdsp x15, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x20
fcvt.s.wu f17, x16, rmm
csrrs x18, fflags, x0
li x10, 2415919066
amoadd.d.aqrl x13, x19, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2835069611 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1320646297 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x19
li x9, 2415919038
amomaxu.d.aq x13, x18, (x9)
li x12, 2415919058
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x13, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919051
amoor.w.rl x14, x13, (x10)
feq.d x16, f20, f20
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x17, x17
li x12, 2415919041
amomin.w x13, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x15, x13
fmin.d f13, f13, f13
csrrs x18, fflags, x0
fmv.x.w x19, f18
csrrs x18, fflags, x0
sext.b x16, x13
fence.i
li x2, 2415919039
c.swsp x18, 12(sp)
li x12, 2415919039
lh x17, 13(x12)
minu x19, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x17, x13, x14
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x19, x20
srlw x18, x13, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rtz
csrrs x18, fflags, x0
fence orw, iw
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x19, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x13, (x11)
fence.tso
rem x20, x14, x16
c.and x14, x15
fdiv.s f15, f14, f20, rup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x14, x13, 449
li x16, 1 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 45
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x15, x15, 1233
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x16
c.and x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x15, (x9)
li x12, 2415919067
amoswap.w.aqrl x18, x18, (x12)
fdiv.d f16, f18, f19, rup
csrrs x16, fflags, x0
srlw x17, x13, x18
fence.i
fsgnjn.s f17, f19, f19
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x20
li x9, 2415919060
lhu x18, 4(x9)
fsgnjn.s f16, f14, f13
csrrs x17, fflags, x0
li x11, 2415919057
flw f18, 7(x11)
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x19
fnmsub.s f15, f16, f18, f18, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f13, f18, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x13, x13
fmaxm.s f16, f17, f17
csrrs x19, fflags, x0
binvi x17, x14, 53
fmul.s f17, f17, f13, dyn
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -781
fmax.s f13, f15, f13
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 2(x10)
csrrs x15, fflags, x0
li x18, 1107338524
csrrs x16, dcsr, x18
fltq.d x20, f17, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919056
sb x17, 12(x9)
fli.s f15, 0.375
csrrs x19, fflags, x0
li x12, 2415919049
amomaxu.w.rl x16, x20, (x12)
fmaxm.s f20, f20, f14
csrrs x14, fflags, x0
slti x15, x14, -2042
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x14
li x11, 2415919054
amominu.d.aq x19, x13, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
c.nop
fmaxm.d f19, f17, f14
csrrs x18, fflags, x0
li x11, 2415919055
sh x16, 2(x11)
slliw x16, x13, 23
bclri x13, x15, 35
divw x13, x16, x20
c.addi x19, -21
xori x17, x14, 747
fnmadd.d f19, f18, f13, f14, rup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x16
fcvt.s.l f19, x19, rne
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x18, -1922
li x12, 2415919068
sb x16, 15(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 55
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 63
li x9, 2415919058
fsd f19, 8(x9)
csrrs x19, fflags, x0
andi x15, x19, 1640
fadd.d f14, f16, f20, rmm
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x18, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x15, (x10)
mul x17, x18, x17
fence.i
zext.h x14, x17
and x18, x13, x15
remw x15, x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x19
c.and x14, x14
fli.d f13, 8.0
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x9, 2415919047
amomin.d.rl x19, x18, (x9)
fli.d f14, 1.0
csrrs x19, fflags, x0
orc.b x14, x18
fsgnj.d f18, f13, f13
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x13, fflags, x0
fltq.s x15, f16, f20
csrrs x15, fflags, x0
li x10, 2415919068
amominu.w.aq x13, x15, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x19, x15
li x9, 2415919045
amomax.d.aq x13, x20, (x9)
fmin.s f16, f19, f19
csrrs x14, fflags, x0
li x13, 0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x13
fli.s f20, 2.0
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 6
fmaxm.s f15, f18, f20
csrrs x17, fflags, x0
subw x14, x19, x13
fdiv.s f19, f13, f14, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fsqrt.d f17, f16, rmm
csrrs x13, fflags, x0
xor x18, x15, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x20
fsub.s f18, f18, f13, dyn
csrrs x14, fflags, x0
fclass.d x20, f13
csrrs x18, fflags, x0
minu x15, x13, x17
li x12, 2415919033
fld f13, 11(x12)
csrrs x19, fflags, x0
fcvt.d.wu f15, x18
csrrs x20, fflags, x0
c.slli x18, 24
fminm.d f16, f13, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x20, 1597
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0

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