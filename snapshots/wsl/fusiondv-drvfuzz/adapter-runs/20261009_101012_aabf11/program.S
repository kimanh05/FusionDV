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
li x13, 0x3231d89ba803bb97
li x14, 0x717353e816c60570
li x15, 0xcf6a50e8ada66735
li x16, 0x132f44169335d114
li x17, 0x13e8c38c86e883fc
li x18, 0xa936f692ef88def7
li x19, 0xfe6b75818ab495f4
li x20, 0xed1d0473e93654e2
li x8, 0xbdc54ecada9b852f
fmv.d.x f13, x8
li x8, 0x4a93d38301cf92b0
fmv.d.x f14, x8
li x8, 0xf4c49d4264f36de1
fmv.d.x f15, x8
li x8, 0x2c625bb646b85150
fmv.d.x f16, x8
li x8, 0xbdf7aabb34bf2152
fmv.d.x f17, x8
li x8, 0x2ff585d92b457e94
fmv.d.x f18, x8
li x8, 0xd2c0063c1344bbc8
fmv.d.x f19, x8
li x8, 0x2fe5396c34d05275
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62bcbbc4e049ee57
sd x10, 0(x9)
li x10, 0x33e232920b23790a
sd x10, 8(x9)
li x10, 0xa87a7a4e595da246
sd x10, 16(x9)
li x10, 0x40c3528e4f25ee80
sd x10, 24(x9)
li x10, 0x95db6c696640a3ae
sd x10, 32(x9)
li x10, 0xe32fee7c38a62f85
sd x10, 40(x9)
li x10, 0x644ef817b07dbccd
sd x10, 48(x9)
li x10, 0x77a6a59ebe91c264
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.d f18, f20, f15
csrrs x19, fflags, x0
fle.d x14, f20, f18
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
fli.d f13, 1.0
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 11(x9)
li x12, 2415919058
amoadd.d.rl x18, x19, (x12)
li x15, 4388997315681343019
csrrw x14, time, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 0(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x14, x13
clzw x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x13, x18, (x10)
bclri x16, x18, 63
sllw x16, x18, x13
c.ebreak
fcvt.s.l f14, x16, dyn
csrrs x16, fflags, x0
addi x15, x18, 806
fnmsub.d f16, f15, f15, f17, dyn
csrrs x16, fflags, x0
fcvt.w.s x14, f16, dyn
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x12)
fmax.d f17, f16, f17
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x19, (x11)
fminm.d f13, f15, f20
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 21
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
sllw x15, x14, x13
fleq.d x17, f15, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f13, f18, f18, rne
csrrs x19, fflags, x0
fnmadd.s f16, f17, f18, f15, dyn
csrrs x13, fflags, x0
sltu x20, x16, x19
fsgnjn.d f18, f18, f18
csrrs x19, fflags, x0
li x9, 2415919050
amominu.d.aqrl x13, x15, (x9)
max x20, x18, x13
fence.i
addi x18, x18, 63
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x20, x16
fcvtmod.w.d x13, f19, rtz
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -1412
clz x19, x18
c.andi x13, 25
fmsub.s f15, f14, f15, f15, rup
csrrs x15, fflags, x0
srli x17, x20, 53
ctzw x13, x14
fsgnj.d f18, f18, f14
csrrs x14, fflags, x0
fsqrt.s f17, f15, dyn
csrrs x14, fflags, x0
li x8, 2415919063
fld f14, 10(x8)
csrrs x16, fflags, x0
fcvt.s.lu f17, x18, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
orc.b x20, x15
div x19, x14, x15
fleq.s x20, f15, f13
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x20, x13, x14
subw x13, x14, x14
sra x20, x19, x18
lui x17, 905216
div x13, x17, x14
bset x18, x17, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 11(x11)
c.or x13, x14
addi x14, x16, 344
fmadd.s f16, f16, f16, f15, rne
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.b x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x17, x17
fcvt.d.w f16, x15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
c.mv x16, x20
c.srai x13, 45
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x20, f20, f16
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 5
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x14, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919037
fld f18, 13(x10)
csrrs x13, fflags, x0
li x12, 2415919051
amominu.w.rl x18, x14, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x20
fminm.d f16, f15, f19
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x17, x15, x18
li x12, 2415919045
lwu x18, 3(x12)
fsgnj.s f17, f13, f13
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add x17, x14, x20
fcvt.s.wu f13, x18, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x19, x16
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 4(x10)
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x18, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x13, x20, x16
remw x16, x17, x19
remuw x14, x18, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x13, x16, x18
li x8, 2415919046
sd x13, 9(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x17, x17
li x11, 2415919038
sw x15, 9(x11)
fmaxm.s f14, f16, f15
csrrs x20, fflags, x0
c.add x16, x20
divu x18, x20, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
fcvt.s.lu f17, x20, rup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x20, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x18, x17
fnmsub.d f15, f17, f18, f13, rne
csrrs x13, fflags, x0
c.addw x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 57
fcvt.w.s x16, f15, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
sh1add x14, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f17, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f18, x16, dyn
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x18, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x13, x20
li x10, 2415919049
sb x20, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x20, f19, f16
csrrs x20, fflags, x0
fence.i
sra x14, x17, x17
li x8, 2415919039
amomaxu.d.aq x18, x19, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x16, fflags, x0
lui x13, 569344
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x17
li x12, 2415919066
lw x17, 7(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x14
fleq.d x20, f13, f16
csrrs x14, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
cpop x18, x16
mulh x18, x15, x16
c.andi x13, 31
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 9(x10)
csrrs x16, fflags, x0
divw x14, x13, x16
fcvt.w.s x20, f14, rup
csrrs x18, fflags, x0
fnmadd.s f19, f13, f16, f16, rne
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x16, x18
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 7(x12)
fsub.s f18, f15, f16, rmm
csrrs x17, fflags, x0
fclass.d x14, f18
csrrs x17, fflags, x0
divw x14, x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x15, 1606
li x2, 2415919049
c.ldsp x19, 8(sp)
li x8, 2415919033
amomaxu.w.aqrl x18, x15, (x8)
fmul.d f18, f16, f16, rdn
csrrs x15, fflags, x0
sh3add x20, x20, x16
li x12, 2415919047
c.ld x13, 8(x12)
li x10, 2415919046
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x15, (x10)
fleq.d x19, f16, f20
csrrs x20, fflags, x0
add.uw x14, x13, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x18, x20
li x9, 2415919061
amoxor.d.rl x15, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 0x1.0p-4
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3548567172 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1185568623 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
srliw x14, x17, 4
fsgnj.s f14, f16, f17
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f19, f16, dyn
csrrs x16, fflags, x0
add.uw x14, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 5(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x19, (x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.h x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f19, f14, f14, rup
csrrs x16, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x20, x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x15, fflags, x0
fminm.s f17, f18, f18
csrrs x20, fflags, x0
mulw x19, x16, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 48
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1901
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 46
bseti x14, x14, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x15, (x12)
fsqrt.d f14, f20, dyn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 21
fminm.d f14, f20, f14
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -1
sext.h x18, x16
lui x15, 675840
li x8, 2415919043
c.sd x15, 0(x8)
sra x17, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x18, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x16, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x20, x13, (x12)
fcvt.s.lu f15, x13, rmm
csrrs x16, fflags, x0
fence.i
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 3(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x19, x19, x19
li x12, 2415919061
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x13, (x12)
divuw x14, x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x17, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 46
remw x13, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5691510985093991885 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6945033298805755038 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919048
amomin.d.rl x15, x19, (x8)
fcvt.d.lu f18, x16, dyn
csrrs x13, fflags, x0
c.li x16, 6
li x12, 2415919054
amoxor.d x13, x14, (x12)
fcvt.l.s x19, f14, rne
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x15, -1977
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x13
c.addi16sp sp, 16
fminm.s f14, f13, f19
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 8922176922036652830
csrrw x13, mtval2, x14
srl x18, x16, x17
li x11, 2415919054
amomax.d.rl x18, x16, (x11)
li x8, 2415919072
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x15, (x8)
c.li x18, 25
fmax.s f14, f16, f16
csrrs x20, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f16, f14
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -5
fence.i
fle.d x19, f13, f13
csrrs x18, fflags, x0
froundnx.s f15, f16, dyn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 13
fli.d f20, -1.0
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x14, 34
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x13, x13, -743
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 13(x12)
froundnx.d f17, f18, rdn
csrrs x16, fflags, x0
c.addi x14, 29
li x9, 2415919071
c.sw x14, 4(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 2(x12)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x19, x20, -747
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x16, fflags, x0
sh2add.uw x13, x15, x15
fcvt.lu.s x20, f14, dyn
csrrs x18, fflags, x0
c.subw x14, x15
c.li x20, -14
fence.i
ctzw x20, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rmm
csrrs x13, fflags, x0
div x16, x19, x14
li x8, 2415919036
amoor.w.aq x16, x13, (x8)
fminm.d f16, f14, f15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x12, 2415919033
amoor.d.rl x14, x13, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x17, x13
fclass.s x20, f14
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x19, (x9)
remu x17, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
xori x19, x18, 1847
flt.s x13, f17, f20
csrrs x14, fflags, x0
clzw x18, x17
fadd.d f17, f20, f14, rne
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x19, x16, (x12)
srli x18, x18, 35
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f13, f18, f18
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x14
fence ior, iw
slli.uw x19, x14, 40
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x14
fmadd.d f19, f17, f18, f19, dyn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x19, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x13, x19
ctz x16, x18
c.addiw x15, -12
divuw x17, x19, x20
remw x20, x16, x14
c.sub x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x14, x18, x17
fadd.d f17, f20, f14, dyn
csrrs x15, fflags, x0
fleq.s x19, f18, f15
csrrs x14, fflags, x0
fsqrt.s f15, f13, dyn
csrrs x18, fflags, x0
li x10, 2415919037
lw x17, 11(x10)
fence.i
fleq.d x14, f20, f15
csrrs x15, fflags, x0
li x9, 2415919054
amoadd.w x17, x19, (x9)
sll x15, x16, x18
fence r, r
fadd.s f18, f19, f18, rtz
csrrs x20, fflags, x0
fleq.d x18, f14, f16
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 37
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 10(x11)
csrrs x14, fflags, x0
fmaxm.s f20, f19, f15
csrrs x16, fflags, x0
addw x13, x17, x20
remw x17, x19, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
mul x17, x19, x20
fltq.s x18, f18, f13
csrrs x19, fflags, x0
sll x15, x17, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x17, x18, (x10)
sh3add x14, x19, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x18
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x17, (x9)
fence.i
li x13, -4689771202096141714
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x19
sltu x13, x13, x13
fsub.d f14, f16, f19, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x19, x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
bext x20, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x14
sraw x13, x16, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x20, x15
fsgnjn.d f16, f16, f18
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x15, x18, x18
csrrwi x19, mtval, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f16, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
fli.d f17, nan
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fltq.d x13, f18, f16
csrrs x14, fflags, x0
li x11, 2415919050
amomin.d x17, x15, (x11)
li x10, 2415919042
amomin.d.aq x16, x14, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x17, x18, -481
slti x17, x18, 841
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x20, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x18, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x14
li x11, 2415919051
sh x13, 16(x11)
fence.tso
clz x14, x14
fli.s f16, 16.0
csrrs x14, fflags, x0
fround.s f15, f14, dyn
csrrs x20, fflags, x0
c.lui x13, 0x19
sltu x16, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4215691300 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 457868514 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x11)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 3(x8)
srl x15, x17, x15
fsgnj.s f19, f19, f18
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
clz x20, x17
li x10, 2415919049
amoadd.d.aq x14, x19, (x10)
c.li x17, 14
fence.i
fcvt.lu.d x19, f15, rtz
csrrs x16, fflags, x0
rem x20, x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f14, x14
csrrs x15, fflags, x0
fcvt.s.d f14, f18, rmm
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 1832
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x15, x18
li x11, 2415919070
c.sw x15, 0(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x20, x14
sh2add.uw x18, x19, x16
froundnx.d f15, f17, rmm
csrrs x20, fflags, x0
c.xor x15, x13
addi x16, x14, 566
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 19
fmaxm.d f17, f15, f17
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -1781561848653090092 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6198600341049482469 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x17
fmadd.d f15, f14, f14, f18, dyn
csrrs x13, fflags, x0
c.add x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f13, f17, f13, rup
csrrs x19, fflags, x0
fmsub.s f14, f17, f17, f15, dyn
csrrs x14, fflags, x0
fence.i
addw x14, x20, x17
feq.s x15, f19, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x17
fsub.s f20, f20, f20, rtz
csrrs x19, fflags, x0
fcvt.l.s x14, f16, rne
csrrs x18, fflags, x0
fmaxm.s f20, f16, f18
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x19, fflags, x0
fmadd.d f17, f13, f17, f20, rdn
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x15, -649
ctz x14, x14
li x12, 2415919036
lhu x18, 2(x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
addw x19, x20, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x14
li x9, 2415919060
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x19, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x13
divw x16, x14, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x18, x18
mulw x16, x18, x13
li x12, 2415919072
c.ld x14, 0(x12)
maxu x19, x17, x17
fsub.d f16, f16, f20, dyn
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x17
fcvt.l.d x16, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919053
amoand.d.aqrl x16, x15, (x8)
zext.h x13, x20
feq.s x20, f13, f16
csrrs x18, fflags, x0
froundnx.s f20, f18, rmm
csrrs x19, fflags, x0
sh2add x14, x13, x17
fsgnjn.s f17, f20, f19
csrrs x14, fflags, x0
orc.b x17, x18
clzw x20, x15
fadd.d f20, f19, f18, rdn
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x17, x17, x20
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x14, x17, x16
c.nop
fli.s f17, 32768.0
csrrs x19, fflags, x0
fclass.d x20, f18
csrrs x19, fflags, x0
fmaxm.d f13, f14, f13
csrrs x20, fflags, x0
sh1add.uw x16, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f15, f16, f18
csrrs x20, fflags, x0
fltq.s x20, f13, f16
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 9
fcvt.s.lu f13, x15, rmm
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x15, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -952
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x19
fmin.d f17, f15, f20
csrrs x15, fflags, x0
fcvt.s.wu f13, x14, rup
csrrs x13, fflags, x0
fence.tso
c.ebreak
flt.d x20, f15, f18
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x15, (x9)
li x11, 2415919037
c.sd x15, 16(x11)
fmv.w.x f13, x16
csrrs x17, fflags, x0
bexti x17, x13, 46
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x19, 819
fcvt.w.d x14, f20, rmm
csrrs x19, fflags, x0
slli x20, x17, 6
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rmm
csrrs x14, fflags, x0
li x11, 2415919032
amominu.d.aq x19, x20, (x11)
fsqrt.d f18, f17, dyn
csrrs x20, fflags, x0
orc.b x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x13, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 30
srliw x16, x16, 15
fcvt.s.d f14, f15, dyn
csrrs x17, fflags, x0
maxu x14, x17, x18
divuw x19, x18, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x15, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 23
li x9, 2415919053
lbu x14, 8(x9)
sll x18, x17, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
fmax.s f17, f15, f15
csrrs x15, fflags, x0
ori x18, x17, -848
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f15, f16, f19, f19, rup
csrrs x17, fflags, x0
c.lui x13, 0xf
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919034
amomaxu.d.rl x18, x14, (x12)
fmul.s f13, f14, f14, rmm
csrrs x14, fflags, x0
fcvt.s.d f15, f14, rne
csrrs x17, fflags, x0
c.slli x18, 62
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x13, 480
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x14, -25
fnmadd.d f15, f14, f17, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x14, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x14, -107
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x18, x18
sh1add.uw x19, x13, x14
fence.i
cpop x16, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 59
lui x18, 606208
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x17
fmv.x.w x19, f16
csrrs x16, fflags, x0
froundnx.d f13, f16, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919054
lb x14, 16(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x20, x17, 15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -758
feq.d x13, f19, f16
csrrs x20, fflags, x0
ctzw x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x16, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f16, f13
csrrs x13, fflags, x0
li x12, 2415919062
lh x17, 7(x12)
fcvt.d.s f19, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f14, f19, f14
csrrs x19, fflags, x0
fence.i
xor x13, x16, x16
c.sub x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x13, f18, f13
csrrs x18, fflags, x0
fcvt.w.s x19, f18, rdn
csrrs x13, fflags, x0
fcvt.d.w f13, x14
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rtz
csrrs x19, fflags, x0
fsub.d f20, f20, f15, rdn
csrrs x14, fflags, x0
li x9, 2415919033
amoand.d.aqrl x19, x14, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x17, (x10)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x13, x14, x16
fmsub.s f16, f18, f19, f13, rup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919056
amoxor.d.aqrl x19, x16, (x12)
sh1add.uw x17, x15, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x17
fmaxm.s f18, f18, f19
csrrs x17, fflags, x0
maxu x20, x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x13, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x17, f14, f13
csrrs x18, fflags, x0
slt x18, x15, x18
li x2, 2415919032
c.swsp x16, 4(sp)
minu x17, x15, x20
fmsub.s f20, f20, f20, f17, rtz
csrrs x20, fflags, x0
mul x13, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rmm
csrrs x18, fflags, x0
li x9, 2415919048
amomaxu.w.aq x18, x17, (x9)
fcvt.d.l f19, x19, rne
csrrs x18, fflags, x0
li x2, 2415919033
c.lwsp x15, 16(sp)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 16(x9)
csrrs x18, fflags, x0
sh1add.uw x18, x16, x15
li x8, 2415919065
sh x13, 13(x8)
li x10, 2415919034
fsw f14, 2(x10)
csrrs x16, fflags, x0
fdiv.s f17, f16, f13, rtz
csrrs x14, fflags, x0
fsub.d f15, f16, f19, dyn
csrrs x13, fflags, x0
bclri x20, x18, 62
srlw x13, x17, x20
sllw x13, x15, x16
c.andi x15, 16
sext.b x19, x17
li x9, 2415919032
sh x20, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x13, 1532
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
sra x19, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x14, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srlw x13, x13, x19
fmsub.s f19, f16, f17, f17, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x16
fmax.s f16, f15, f16
csrrs x20, fflags, x0
c.li x19, -16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x20, x15
c.li x17, -13
li x10, 2415919069
li x20, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x19, (x10)
fsqrt.s f15, f19, rmm
csrrs x15, fflags, x0
binv x16, x17, x20
li x10, 2415919065
lb x14, 4(x10)
bclr x14, x13, x19
li x11, 2415919056
lbu x13, 4(x11)
sh3add.uw x17, x15, x20
fcvt.lu.d x19, f14, rtz
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2415919042
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x15, (x8)
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x13, (x9)
fence.i
srlw x20, x18, x19
c.xor x14, x13
subw x15, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraiw x17, x17, 15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fsgnjn.d f18, f18, f14
csrrs x15, fflags, x0
fltq.d x19, f18, f18
csrrs x16, fflags, x0
slt x14, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f19, f14, rdn # Post data-sensitive cleanup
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