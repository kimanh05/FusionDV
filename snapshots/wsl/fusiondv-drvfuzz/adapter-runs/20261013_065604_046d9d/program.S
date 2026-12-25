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
li x13, 0x5c6c8a5bd6a9d7fa
li x14, 0xa0c57c5d98054258
li x15, 0x162d652bd6cf0bf6
li x16, 0x4cfb1ed498670bf8
li x17, 0x636be884b98f131c
li x18, 0x8240020cd5764183
li x19, 0xda0af5d07d9d456a
li x20, 0x652e619449f21e58
li x8, 0x7751cc6ea86f7a89
fmv.d.x f13, x8
li x8, 0x5acae3ea587f60c
fmv.d.x f14, x8
li x8, 0x25c47d84e4d97362
fmv.d.x f15, x8
li x8, 0x8906810d447f6fae
fmv.d.x f16, x8
li x8, 0x941c11bb2ac50e3c
fmv.d.x f17, x8
li x8, 0xfe817db510d6c28f
fmv.d.x f18, x8
li x8, 0xa143100e85c126ed
fmv.d.x f19, x8
li x8, 0xf0fa73c75c9afb6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3fb170a9b9adc161
sd x10, 0(x9)
li x10, 0x61311299ac8f7e43
sd x10, 8(x9)
li x10, 0xb4471d6f0535c826
sd x10, 16(x9)
li x10, 0x4a843b72d56b27af
sd x10, 24(x9)
li x10, 0x37a3c18b87c2a0fd
sd x10, 32(x9)
li x10, 0xe22267771a62d5f4
sd x10, 40(x9)
li x10, 0x43a510962f02ff95
sd x10, 48(x9)
li x10, 0x93f4b3013faf50ec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919040
amoor.w.rl x13, x16, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x13, x16, x20
fcvt.wu.d x18, f20, rdn
csrrs x16, fflags, x0
fnmadd.d f17, f18, f17, f13, rmm
csrrs x13, fflags, x0
c.addi x19, -5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x14, x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x20
slti x19, x15, 640
fence iow, ir
fmaxm.d f14, f18, f15
csrrs x16, fflags, x0
fli.d f20, min
csrrs x15, fflags, x0
sh1add.uw x16, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f15, x17
csrrs x18, fflags, x0
c.srli x15, 36
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x13, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x14, f16, f19
csrrs x18, fflags, x0
sh1add.uw x19, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x15
fcvt.l.s x19, f13, rne
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x20, (x11)
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x15
cpop x14, x14
fmaxm.s f16, f18, f20
csrrs x18, fflags, x0
li x10, 2415919066
lh x20, 3(x10)
c.addi x20, 14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
fround.s f17, f16, rmm
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 5(x12)
sraiw x13, x15, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 13(x9)
c.addw x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 2014
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 8(x9)
fence.i
fmaxm.s f17, f13, f18
csrrs x15, fflags, x0
fence.tso
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x16, x19
fcvtmod.w.d x19, f18, rtz
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x14, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, dyn
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x17, x16
fcvtmod.w.d x15, f15, rtz
csrrs x20, fflags, x0
fsqrt.d f13, f18, dyn
csrrs x17, fflags, x0
and x15, x17, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 1(x10)
bclri x16, x16, 13
c.slli x18, 21
fence.i
lui x13, 385024
li x10, 2415919046
amomaxu.w.aq x16, x15, (x10)
fsgnjn.s f18, f20, f16
csrrs x20, fflags, x0
li x10, 2415919035
lb x13, 6(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x13, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x20, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x18
minu x18, x15, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
fminm.d f16, f18, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x15, x17, 40
li x8, 2415919072
amoxor.d.aqrl x18, x18, (x8)
li x9, 2415919068
amomaxu.w x17, x14, (x9)
li x11, 2415919048
amoswap.d.aqrl x20, x17, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fminm.s f18, f18, f20
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x20
addi x20, x19, 730
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x15
bexti x15, x15, 10
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f20, f14, f17
csrrs x18, fflags, x0
bclr x16, x20, x17
fence.i
c.or x14, x13
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 9(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 9
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x15, x18
froundnx.s f17, f18, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rdn
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x19
li x10, 2415919040
sd x18, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f20, 256.0
csrrs x15, fflags, x0
fmaxm.s f17, f15, f20
csrrs x13, fflags, x0
fmul.s f13, f15, f14, dyn
csrrs x13, fflags, x0
fltq.d x19, f15, f19
csrrs x17, fflags, x0
fnmsub.s f19, f18, f13, f13, rne
csrrs x18, fflags, x0
li x2, 2415919039
c.swsp x19, 12(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x20, x15
fminm.s f17, f13, f18
csrrs x18, fflags, x0
fcvt.s.wu f15, x20, rup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 41
sraiw x20, x13, 10
ctz x17, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
bext x17, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2832893130 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x20, x18, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x19, x14
fsgnjn.s f20, f19, f14
csrrs x18, fflags, x0
zext.h x20, x18
fcvt.d.s f17, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.ebreak
fmv.x.w x15, f20
csrrs x14, fflags, x0
csrrci x20, mtval2, 12
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
fcvt.s.wu f15, x15, dyn
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x17
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919064
c.lwsp x18, 4(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x18
sltu x14, x17, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x17, x17
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 13(x9)
flt.s x18, f16, f15
csrrs x16, fflags, x0
fmsub.s f16, f16, f17, f17, rmm
csrrs x20, fflags, x0
srliw x14, x16, 11
c.addiw x13, -12
fcvt.l.d x18, f16, rtz
csrrs x17, fflags, x0
fadd.d f17, f17, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919044
lw x20, 3(x9)
fminm.d f13, f14, f14
csrrs x14, fflags, x0
fround.d f16, f15, rup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 5(x12)
csrrs x20, fflags, x0
li x11, 2415919042
amomin.w.rl x19, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 3
fence.tso
fence.i
ori x19, x17, -253
srlw x15, x19, x15
sub x13, x19, x14
fsgnjx.d f13, f17, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919042
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x16, (x9)
fmul.s f14, f13, f13, dyn
csrrs x17, fflags, x0
ori x20, x20, -1087
andi x17, x20, -1060
li x20, -1 # SDModel boundary_value: integer boundary operand
min x16, x20, x17
fcvt.d.s f18, f20
csrrs x15, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x16, 21
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x14, x15, 63
fsgnjn.s f17, f14, f20
csrrs x14, fflags, x0
fcvt.d.s f17, f13
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
fmsub.d f18, f14, f14, f16, rmm
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
sh3add.uw x17, x15, x16
binvi x15, x17, 34
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x13, x19, x19
fence io, ir
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
sltiu x13, x20, 1943
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 7(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x18, x13, -1095
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fmul.s f16, f16, f14, dyn
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x13, x17, 816
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x15, x15, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 30
fmadd.s f15, f18, f18, f17, rne
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x20, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x16, x14
sub x16, x20, x16
fsqrt.d f14, f20, rup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x13
sh1add x13, x17, x18
mulhu x18, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f13, f16, f18, f19, rmm
csrrs x14, fflags, x0
fsub.d f19, f17, f13, dyn
csrrs x15, fflags, x0
fmin.d f17, f15, f17
csrrs x18, fflags, x0
c.slli x17, 48
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x19, 52
li x12, 2415919049
amomin.d.rl x13, x13, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919038
amoor.w.aq x15, x20, (x10)
fli.s f13, nan
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
add.uw x14, x14, x20
bseti x14, x19, 63
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x15, x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x14, fflags, x0
fence.i
fcvt.s.d f17, f14, rmm
csrrs x18, fflags, x0
lui x16, 860160
sraiw x14, x13, 0
fmul.s f16, f18, f20, rdn
csrrs x14, fflags, x0
li x10, 2415919065
sh x16, 14(x10)
c.lui x17, 0xffff1
sext.h x17, x18
srli x15, x13, 13
li x12, 2415919056
amomin.w x16, x18, (x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
fence.i
fence.i
c.slli x16, 53
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x17, x13
fleq.s x15, f16, f13
csrrs x19, fflags, x0
li x10, 2415919038
fsd f18, 0(x10)
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.xor x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
c.addi16sp sp, 16
mulhu x18, x20, x17
fence.tso
max x18, x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rdn
csrrs x15, fflags, x0
max x16, x16, x15
li x8, 2415919058
lh x14, 12(x8)
li x10, 2415919071
amominu.w.aq x15, x18, (x10)
c.and x13, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
fle.s x16, f13, f17
csrrs x16, fflags, x0
fli.s f16, 1.0
csrrs x18, fflags, x0
li x11, 2415919036
amoadd.d.aqrl x20, x13, (x11)
fadd.s f16, f19, f15, dyn
csrrs x15, fflags, x0
li x12, 2415919065
sd x15, 5(x12)
c.nop
andi x16, x13, -1593
fcvt.d.wu f13, x18
csrrs x20, fflags, x0
li x8, 2415919057
sh x17, 7(x8)
fence.i
c.andi x15, -26
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -854
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f13, f13, f13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sra x13, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fadd.d f13, f18, f20, rdn
csrrs x14, fflags, x0
xori x15, x18, -1897
li x12, 2415919038
amoadd.d.aqrl x20, x14, (x12)
div x13, x17, x20
clz x17, x19
fmax.d f16, f14, f13
csrrs x15, fflags, x0
li x13, 7115594816254523654
csrrc x13, mtval2, x13
fmsub.s f15, f15, f17, f20, rup
csrrs x15, fflags, x0
fcvt.lu.s x16, f18, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.andi x14, 6
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f16, f15, f13
csrrs x19, fflags, x0
flt.d x13, f17, f15
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f15, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x13, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x19, f18, f13
csrrs x13, fflags, x0
li x8, 2415919054
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x13, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x20
c.ebreak
fcvt.lu.d x14, f19, rmm
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rtz
csrrs x14, fflags, x0
li x11, 2415919065
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f17, f14, f14
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 42
li x9, 2415919054
lw x18, 16(x9)
fltq.s x16, f20, f17
csrrs x19, fflags, x0
sll x16, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919041
amoor.w.rl x18, x13, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x14, 9
clzw x18, x16
c.slli x16, 45
sltiu x15, x14, -1447
addw x20, x16, x15
fminm.s f20, f16, f17
csrrs x17, fflags, x0
and x13, x15, x19
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.b x19, x20
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x14
or x16, x14, x17
minu x20, x13, x13
fcvt.d.lu f16, x15, dyn
csrrs x16, fflags, x0
max x19, x13, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x14, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 10
fleq.d x15, f19, f18
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x13, (x9)
fltq.d x15, f19, f13
csrrs x14, fflags, x0
slti x20, x16, 1020
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f15, f13, f18, rne
csrrs x15, fflags, x0
li x12, 2415919049
amoswap.w.aq x20, x19, (x12)
fmul.s f14, f20, f20, dyn
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-7
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x14, (x11)
mulh x15, x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x13
fsgnj.d f18, f14, f14
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x20, fflags, x0
fcvtmod.w.d x15, f18, rtz
csrrs x16, fflags, x0
srai x17, x19, 34
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x18, x13, x14
feq.d x19, f13, f14
csrrs x13, fflags, x0
ori x19, x17, -432
sh3add.uw x18, x19, x20
li x11, 2415919042
sb x18, 8(x11)
flt.d x20, f17, f18
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x16, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x18
fence.i
bext x19, x14, x15
fcvt.s.wu f14, x18, rmm
csrrs x13, fflags, x0
c.add x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1319
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x13, x18, -425
li x12, 2415919057
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x15, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x19, x18
fleq.s x16, f14, f18
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x17
fleq.d x17, f16, f16
csrrs x20, fflags, x0
rem x18, x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 15
li x10, 2415919067
amoxor.w.aqrl x14, x16, (x10)
remu x14, x20, x15
fdiv.d f14, f13, f13, dyn
csrrs x13, fflags, x0
fsgnjx.d f14, f15, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -3
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x17
fence.i
li x12, 2415919057
lbu x14, 4(x12)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x10)
li x8, 2415919057
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x8)
li x10, 2415919046
amoxor.w x19, x13, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, rmm
csrrs x18, fflags, x0
li x9, 2415919058
amomin.w.rl x15, x15, (x9)
c.ebreak
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x19, x14
sh2add x15, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x20, fflags, x0
fcvt.d.wu f19, x18
csrrs x14, fflags, x0
fence irw, orw
mulhsu x18, x17, x14
li x9, 2415919066
amomax.w.rl x16, x15, (x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919058
amoand.d.aqrl x17, x17, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 45
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 15
fdiv.d f20, f15, f14, rdn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x14, x13
slt x16, x19, x17
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 5(x10)
fcvt.l.d x19, f16, rmm
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x20, -309
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
bseti x13, x16, 13
divu x19, x17, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f20, f17, f16, f16, rmm
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
zext.h x14, x13
sext.b x14, x13
fli.s f19, 0.4375
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919060
lh x13, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f18, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x15, x16, 58
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
zext.h x17, x14
fsqrt.d f18, f18, dyn
csrrs x19, fflags, x0
fcvt.l.s x18, f17, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, rmm
csrrs x14, fflags, x0
xori x13, x15, 956
fmax.d f17, f14, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x13, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrsi x14, instret, 6
li x16, 102
csrrw x19, fcsr, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
min x16, x16, x19
srlw x13, x16, x15
c.nop
fence orw, o
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x15, (x11)
fence.i
divu x16, x14, x14
fcvt.l.d x15, f14, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 2(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x19, x14
sext.b x13, x13
fnmadd.s f13, f18, f15, f14, dyn
csrrs x16, fflags, x0
fltq.d x19, f20, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f14, f20
csrrs x19, fflags, x0
fcvt.s.lu f20, x14, rtz
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
li x19, 7844758479565786664
csrrc x17, dpc, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x20, f15, f20
csrrs x18, fflags, x0
fcvt.d.lu f17, x18, dyn
csrrs x14, fflags, x0
sraiw x18, x14, 29
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x20, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x20, (x8)
sext.b x14, x15
li x10, 2415919070
lw x19, 11(x10)
sh2add x14, x14, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x15
clzw x19, x15
sext.h x18, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
max x16, x16, x16
sll x14, x20, x18
rem x18, x17, x17
slt x15, x16, x14
fdiv.s f15, f15, f15, dyn
csrrs x20, fflags, x0
li x12, 2415919057
lw x18, 2(x12)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
sh1add.uw x14, x13, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 44
fmsub.s f17, f15, f14, f18, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x15
zext.h x13, x20
slti x14, x19, -1338
c.addw x13, x13
min x16, x17, x20
li x12, 2415919054
amoor.w.rl x15, x19, (x12)
bclri x16, x19, 3
fli.d f18, inf
csrrs x19, fflags, x0
add.uw x16, x16, x15
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 14(x12)
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x13
c.addi x13, -27
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x13
fmaxm.s f15, f20, f16
csrrs x18, fflags, x0
fsqrt.d f14, f14, rne
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 0
li x11, 2415919068
amominu.w.aq x18, x15, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
or x15, x20, x18
li x9, 2415919058
amoadd.w.aqrl x17, x18, (x9)
c.sub x15, x13
remw x19, x16, x18
li x12, 2415919066
amomax.d.rl x13, x19, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 5
c.lui x17, 0x8
fmul.d f19, f19, f16, dyn
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
srl x17, x18, x13
clzw x17, x16
fcvt.w.d x20, f16, rmm
csrrs x20, fflags, x0
bext x15, x13, x17
li x9, 2415919072
amoand.w.aqrl x18, x14, (x9)
fcvt.l.s x16, f16, rdn
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x18, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x14, 21
c.lui x13, 0xffff2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032
c.sdsp x18, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x11)
c.addw x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
li x10, 2415919063
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x14, (x10)
fmsub.d f13, f16, f13, f19, rmm
csrrs x15, fflags, x0
fmadd.d f16, f13, f20, f18, dyn
csrrs x13, fflags, x0
slti x14, x19, 1303
fround.d f14, f15, rdn
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x18
add x14, x16, x17
fle.s x15, f14, f17
csrrs x18, fflags, x0
fltq.s x15, f13, f17
csrrs x14, fflags, x0
maxu x13, x15, x17
sext.b x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4818299359782968019 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7224261850225591616 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x19, x19, 30
bclri x14, x14, 61
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x20
xor x16, x20, x13
fle.d x13, f19, f19
csrrs x20, fflags, x0
fsub.s f13, f13, f13, rmm
csrrs x18, fflags, x0
li x8, 2415919053
amomin.w.aqrl x20, x16, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 13
mulhsu x13, x16, x19
c.addw x15, x13
fence irw, io
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
div x20, x19, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 16
fnmsub.d f20, f15, f19, f18, rup
csrrs x14, fflags, x0
xori x13, x20, 1446
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x16, x20, x13
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x15, x14, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x11, 2415919065
fld f16, 7(x11)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f17, f18, f17
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x11, 2415919055
amoor.w.rl x15, x13, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1710481657728996228 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7024164122321966879 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f13, f15, f18
csrrs x19, fflags, x0
divuw x16, x15, x20
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 5(x10)
srl x13, x16, x17
orc.b x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x14, x19
fsgnj.d f14, f17, f20
csrrs x13, fflags, x0
c.slli x19, 9
li x8, 2415919069
amominu.d x17, x14, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x20, x17, x18
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 7(x11)
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x11, 2415919065
lw x20, 9(x11)
fmsub.d f14, f18, f18, f19, rup
csrrs x14, fflags, x0
fsub.d f19, f13, f15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x13, x15, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f14, f13, f18, f15, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x19, x17, x16
fmaxm.d f18, f14, f16
csrrs x16, fflags, x0
li x9, 2415919054
lb x15, 16(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x14, 62
maxu x20, x18, x16
bclr x20, x18, x13
bclri x16, x19, 11
sh1add.uw x13, x20, x16
li x9, 2415919057
amoxor.w.rl x16, x16, (x9)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, 27
li x10, 2415919069
lh x14, 15(x10)
li x10, 2415919062
c.sw x13, 8(x10)
li x9, 2415919050
amoswap.w.rl x20, x17, (x9)
fmadd.d f14, f16, f14, f20, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 1(x8)
c.addiw x16, 14
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x18
c.addiw x19, 14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x19
c.li x16, -3
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
fsub.s f19, f16, f16, dyn
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x17, (x9)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 1(x8)
li x12, 2415919046
ld x16, 11(x12)
fnmadd.s f17, f20, f20, f17, rdn
csrrs x15, fflags, x0
sltu x15, x19, x18
fli.s f19, 256.0
csrrs x18, fflags, x0
li x8, 2415919070
amominu.d.aqrl x13, x13, (x8)
c.xor x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x17
li x10, 2415919034
lb x20, 15(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x19
li x10, 2415919062
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x17, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x17, (x10)
li x12, 2415919045
lw x17, 8(x12)
fence.i
fsgnjn.s f15, f14, f14
csrrs x18, fflags, x0
binv x18, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x18, f17, dyn
csrrs x16, fflags, x0
li x11, 2415919062
sh x17, 7(x11)
fnmadd.s f20, f16, f19, f14, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rmm
csrrs x20, fflags, x0
fcvt.wu.d x20, f14, dyn
csrrs x18, fflags, x0
fclass.d x17, f13
csrrs x19, fflags, x0
fminm.d f18, f19, f15
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x20, (x10)
lui x18, 352256
fmaxm.s f19, f15, f18
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x20, (x9)
c.li x16, 7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f20, f19, f17
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.d f15, f16, f18, dyn
csrrs x20, fflags, x0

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