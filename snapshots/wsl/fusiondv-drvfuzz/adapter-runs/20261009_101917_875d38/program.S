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
li x13, 0x5c862cb7d4416f19
li x14, 0xc5b86c36d2d0a571
li x15, 0x984e48f706f0c61c
li x16, 0xd02c44ea3745f446
li x17, 0xcb68a3a14db29c2e
li x18, 0xd68aa5049f9c5c28
li x19, 0xd63c57a241beaa5c
li x20, 0x30de900e59bf015f
li x8, 0x4d8bcc04fc205edc
fmv.d.x f13, x8
li x8, 0xc202e6f2afc8283a
fmv.d.x f14, x8
li x8, 0x566219d54d70063c
fmv.d.x f15, x8
li x8, 0x159b64ef6257adba
fmv.d.x f16, x8
li x8, 0xa43a0e6a64748371
fmv.d.x f17, x8
li x8, 0x11453f6003f164de
fmv.d.x f18, x8
li x8, 0xe6cbc08eeb8ef936
fmv.d.x f19, x8
li x8, 0x67dd059e684e41a1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1aae4e875c168204
sd x10, 0(x9)
li x10, 0xf1ccc207143335cf
sd x10, 8(x9)
li x10, 0x9aaa29e283f5f5ce
sd x10, 16(x9)
li x10, 0x4ccae2ded2a7d5a1
sd x10, 24(x9)
li x10, 0x57c1b74bb8dc14e
sd x10, 32(x9)
li x10, 0xd5099f957faedf4b
sd x10, 40(x9)
li x10, 0x1f3595a71d29a78a
sd x10, 48(x9)
li x10, 0x9697e5aaddb2b68d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x14, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -1315
min x18, x19, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x13, (x9)
fcvt.d.w f20, x15
csrrs x13, fflags, x0
fminm.s f17, f14, f15
csrrs x14, fflags, x0
fleq.s x18, f16, f13
csrrs x20, fflags, x0
srl x20, x20, x15
c.slli x14, 48
fence.i
slli x17, x16, 15
li x2, 2415919037
c.ldsp x13, 16(sp)
srl x13, x17, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x13, -396
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 16
fmsub.d f20, f13, f13, f13, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f14, f13, f16
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
mulh x15, x18, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 31
csrrci x17, fflags, 5
addi x16, x17, -1740
fleq.s x20, f16, f13
csrrs x16, fflags, x0
fsgnjx.d f16, f14, f18
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1148
div x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x18, f15, f16
csrrs x14, fflags, x0
fsqrt.d f15, f13, rne
csrrs x19, fflags, x0
csrrci x18, dpc, 30
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x15
fle.d x18, f20, f17
csrrs x14, fflags, x0
xor x17, x13, x17
c.add x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 339461593 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1009441997 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x10, 2415919070
amoxor.d x13, x15, (x10)
fmaxm.s f16, f15, f19
csrrs x18, fflags, x0
li x11, 2415919046
amoxor.w.aq x20, x15, (x11)
bexti x15, x16, 11
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 120
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x20, x14, (x8)
li x8, 2415919035
fsw f13, 11(x8)
csrrs x13, fflags, x0
li x9, 2415919051
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x15, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 0(x10)
c.or x15, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x16, x18
sub x20, x20, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 8(x11)
divu x13, x18, x13
li x9, 2415919056
lbu x15, 14(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 40
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x17, x19, -280
sll x13, x19, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x16
lui x16, 1040384
li x12, 2415919060
amoand.d.aqrl x16, x18, (x12)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x14
li x10, 2415919065
amoswap.w.aq x17, x14, (x10)
fsgnjn.s f19, f20, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x18
fmaxm.d f14, f20, f18
csrrs x17, fflags, x0
fleq.d x17, f20, f13
csrrs x14, fflags, x0
add.uw x13, x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1184
li x2, 2415919042
c.ldsp x15, 0(sp)
li x10, 2415919059
amoxor.w.rl x13, x19, (x10)
fleq.s x16, f16, f17
csrrs x14, fflags, x0
sltiu x16, x17, 424
li x8, 2415919037
sd x16, 0(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x15, (x8)
sh3add.uw x17, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x15, x19
fmaxm.d f16, f20, f14
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x19
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 13(x9)
csrrs x13, fflags, x0
fence.i
li x12, 2415919065
fld f17, 13(x12)
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 5(x8)
fence.i
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 10(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x12, 2415919050
amomin.w x18, x15, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 30
sh2add.uw x17, x16, x19
zext.h x16, x15
andi x14, x20, 1798
fsub.d f16, f20, f20, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f15, x19, rne
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 2
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x16, (x8)
xori x17, x17, -1793
fsqrt.d f20, f16, rtz
csrrs x16, fflags, x0
c.sub x15, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
fltq.d x17, f15, f19
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x8)
sh2add x20, x17, x16
srai x17, x17, 45
c.ebreak
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 4(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x20, (x8)
sext.h x16, x13
zext.h x20, x20
slli.uw x13, x17, 31
li x9, 2415919036
sw x19, 4(x9)
c.addi x14, 16
li x8, 2415919047
amoxor.w.rl x13, x14, (x8)
fnmadd.d f20, f19, f15, f15, dyn
csrrs x20, fflags, x0
fclass.d x20, f15
csrrs x16, fflags, x0
slliw x19, x16, 16
li x12, 2415919038
c.sw x14, 16(x12)
sltiu x16, x17, 1188
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x14, (x11)
fltq.d x14, f18, f13
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 45
orc.b x18, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
fcvt.wu.s x20, f16, rmm
csrrs x15, fflags, x0
clz x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x19, fflags, x0
fmaxm.s f15, f14, f15
csrrs x17, fflags, x0
sll x17, x17, x19
lui x13, 94208
fminm.s f13, f15, f20
csrrs x15, fflags, x0
fence orw, rw
fnmsub.s f19, f19, f20, f15, dyn
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x15, 0x3
fsgnjn.s f16, f20, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x18, x17, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x14, fflags, x0
remuw x15, x17, x19
fsgnjx.d f18, f20, f19
csrrs x17, fflags, x0
fleq.d x18, f13, f17
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x14
srlw x19, x14, x17
ctz x19, x20
binvi x17, x14, 47
fcvt.s.l f14, x13, rtz
csrrs x19, fflags, x0
divu x19, x13, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
sltu x20, x20, x19
sltu x18, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 15(x9)
bclri x19, x13, 62
fround.d f13, f17, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x15, x16, x20
li x12, 2415919072
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x15, (x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
divuw x15, x13, x17
li x12, 2415919070
amominu.d.aqrl x18, x16, (x12)
fle.d x16, f16, f15
csrrs x13, fflags, x0
maxu x17, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add x20, x17, x13
fminm.d f20, f16, f13
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x15, x20
fmv.x.d x13, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x16, x19, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 33
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x18
fcvtmod.w.d x15, f14, rtz
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x19, (x10)
fmadd.s f15, f19, f18, f15, rtz
csrrs x14, fflags, x0
sll x15, x19, x18
ctzw x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x19
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x14, x13, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
and x13, x14, x13
fence.i
fmaxm.s f20, f16, f18
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x15, x19
fsgnjx.s f18, f17, f16
csrrs x16, fflags, x0
li x2, 2415919056
c.sdsp x19, 16(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
bclr x18, x13, x14
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
xori x18, x17, -1068
fcvt.s.d f17, f19, rup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 16(x11)
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x13, 37
fleq.d x20, f14, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f16, f17, f16, dyn
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x19, fflags, x0
or x16, x18, x13
fsgnj.s f19, f14, f17
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 16
fmsub.s f19, f20, f17, f19, rmm
csrrs x16, fflags, x0
fmaxm.d f16, f13, f13
csrrs x17, fflags, x0
li x11, 2415919055
amominu.d x18, x15, (x11)
ori x19, x18, -1384
slliw x18, x18, 3
fmax.s f20, f19, f19
csrrs x14, fflags, x0
fcvt.lu.s x15, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bseti x18, x13, 56
fcvt.lu.d x18, f17, dyn
csrrs x15, fflags, x0
fence.i
li x9, 2415919042
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x13, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x17, x15, x18
fminm.s f15, f19, f15
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x20, (x10)
fminm.d f14, f16, f20
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x15, -633
fsgnjx.d f20, f14, f14
csrrs x16, fflags, x0
csrrwi x19, dpc, 1
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x14, x18
c.xor x14, x14
cpopw x14, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.s x13, f14, rtz
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x18, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x14
li x10, 2415919058
c.ld x13, 0(x10)
sll x14, x15, x13
srl x13, x15, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
fcvt.d.lu f15, x20, rmm
csrrs x14, fflags, x0
fsqrt.s f18, f20, dyn
csrrs x13, fflags, x0
fle.d x17, f14, f13
csrrs x13, fflags, x0
fmv.x.d x14, f18
csrrs x17, fflags, x0
fcvt.wu.d x20, f19, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x16, fflags, x0
fsgnjx.d f16, f19, f19
csrrs x16, fflags, x0
slli.uw x13, x14, 7
fmaxm.s f14, f18, f16
csrrs x15, fflags, x0
fdiv.s f14, f14, f16, rdn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 46
fnmsub.s f13, f19, f20, f19, rmm
csrrs x14, fflags, x0
fcvt.s.l f18, x20, rup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x14, (x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
fmax.s f16, f19, f19
csrrs x14, fflags, x0
li x10, 2415919039
amoswap.w.aq x18, x15, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x11, 2415919062
c.lw x13, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x18, fflags, x0
froundnx.d f18, f16, dyn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x8, 2415919070
c.ld x13, 0(x8)
fcvt.wu.s x18, f16, rmm
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 2
clzw x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 12(x8)
cpopw x16, x17
fleq.d x13, f20, f16
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x18, (x11)
li x12, 2415919044
c.lw x13, 8(x12)
li x11, 2415919042
ld x16, 10(x11)
csrrwi x16, mtval2, 2
slli.uw x14, x16, 21
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x10)
fcvt.d.s f13, f20
csrrs x17, fflags, x0
fsgnjn.d f16, f13, f15
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x13, fflags, x0
min x13, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x18, f14, f13
csrrs x15, fflags, x0
fcvt.s.wu f13, x19, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f13, f17, f15
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x2, 2415919072
c.swsp x19, 0(sp)
mulw x19, x19, x14
fsub.d f20, f20, f20, rup
csrrs x17, fflags, x0
slli.uw x17, x13, 36
c.xor x13, x14
fnmsub.d f15, f17, f16, f16, rdn
csrrs x18, fflags, x0
c.nop
froundnx.d f19, f18, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 203
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x20
fence.i
li x9, 2415919050
amoswap.d.rl x19, x16, (x9)
fclass.d x18, f20
csrrs x16, fflags, x0
fcvt.wu.s x14, f17, rne
csrrs x14, fflags, x0
li x11, 2415919062
lw x20, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x15, x14, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 24
cpop x20, x15
li x9, 2415919042
amoxor.d x17, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1189294008 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919037
amomax.d.aqrl x17, x16, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
fround.d f17, f13, rmm
csrrs x13, fflags, x0
fmaxm.s f16, f18, f16
csrrs x17, fflags, x0
li x12, 2415919054
lhu x15, 6(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 48
fmv.x.w x19, f17
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 26
li x10, 2415919042
amomaxu.d.aq x14, x13, (x10)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
froundnx.d f15, f19, dyn
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 14(x11)
csrrs x19, fflags, x0
slli x14, x20, 53
c.xor x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
maxu x18, x17, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rup
csrrs x14, fflags, x0
fmaxm.s f14, f14, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f19, f19, f19, rdn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, 1731
clz x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x18, x19, 6
addw x16, x17, x17
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f17, f15, f16
csrrs x18, fflags, x0
subw x18, x13, x17
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
c.sub x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add x14, x18, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x17, x18
bset x13, x16, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x18, -27
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
fence.tso
fsgnjx.s f18, f19, f16
csrrs x18, fflags, x0
li x9, 2415919041
amomaxu.d.aq x14, x13, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rne
csrrs x20, fflags, x0
c.and x13, x15
xori x20, x16, -1003
c.subw x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -647581815142105637 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2761835503089076115 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032
amomax.w.aqrl x13, x16, (x10)
li x12, 2415919047
lwu x13, 15(x12)
fadd.d f20, f20, f20, rne
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 49
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
srai x15, x13, 44
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x17, x19, 1512
c.addi x15, -28
li x9, 2415919058
fld f14, 5(x9)
csrrs x13, fflags, x0
c.slli x17, 57
fadd.s f15, f18, f15, rmm
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
or x13, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 0(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x18, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x10, 2415919063
amoswap.w x14, x18, (x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x20
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x14
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x9)
fence.i
ctzw x13, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -19
orc.b x14, x20
c.srli x14, 44
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 47
li x8, 2415919069
amomax.d x14, x17, (x8)
lui x17, 663552
fence.tso
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x15, fflags, x0
li x11, 2415919069
flw f17, 7(x11)
csrrs x13, fflags, x0
fcvt.lu.d x15, f13, rmm
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x14, (x9)
min x16, x17, x16
fsgnj.d f20, f14, f17
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
srli x18, x14, 59
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x15
fence.tso
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x18
c.add x14, x13
csrrsi x15, dpc, 23
li x12, 2415919049
lh x13, 14(x12)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919069
amoand.w x15, x15, (x9)
flt.s x15, f14, f20
csrrs x17, fflags, x0
fmv.d.x f16, x19
csrrs x15, fflags, x0
fcvt.d.lu f20, x15, dyn
csrrs x20, fflags, x0
fcvt.d.l f20, x14, rtz
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x11, 2415919069
sw x14, 16(x11)
fminm.s f20, f17, f19
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f16, x20, rup
csrrs x17, fflags, x0
andi x13, x16, -1741
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 5(x11)
fmv.d.x f16, x19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919048
c.ldsp x17, 0(sp)
mulw x15, x17, x17
fleq.d x18, f15, f17
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x19, x15
fence.i
divuw x20, x19, x18
c.li x16, -3
li x10, 2415919043
flw f16, 13(x10)
csrrs x13, fflags, x0
fltq.s x15, f20, f16
csrrs x15, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
fcvt.d.w f18, x14
csrrs x14, fflags, x0
div x18, x19, x19
c.andi x13, -16
c.addw x15, x13
slliw x19, x15, 9
fcvt.lu.s x19, f16, dyn
csrrs x18, fflags, x0
fnmsub.d f14, f15, f19, f15, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x8)
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 11(x10)
fmul.d f16, f20, f13, rdn
csrrs x20, fflags, x0
li x12, 2415919046
amomaxu.d.rl x13, x20, (x12)
fmv.d.x f20, x20
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x8, 2415919041
amoxor.w.aqrl x13, x19, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x17, (x10)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 11(x8)
sraw x16, x15, x17
flt.d x17, f15, f14
csrrs x18, fflags, x0
addi x18, x17, -313
sh2add.uw x13, x14, x18
slt x15, x20, x14
fminm.s f20, f18, f16
csrrs x19, fflags, x0
li x12, 2415919042
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x19, (x12)
sh1add.uw x18, x17, x19
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x8)
fnmadd.d f15, f13, f20, f20, rne
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x17, x14, x17
fcvt.lu.d x17, f16, rup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 11(x8)
mulw x16, x16, x18
li x12, 2415919044
c.sw x14, 4(x12)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x15, 1
li x10, 2415919040
amomax.w.aq x13, x18, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x20, fflags, x0
fnmsub.s f14, f15, f14, f14, dyn
csrrs x20, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 2(x11)
fmv.w.x f20, x15
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rmm
csrrs x19, fflags, x0
bset x14, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f14, f17, f19, f13, dyn
csrrs x20, fflags, x0
fmadd.d f17, f19, f20, f16, dyn
csrrs x17, fflags, x0
fminm.d f17, f15, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x14, x16
li x11, 2415919056
amoadd.w.aq x15, x17, (x11)
li x8, 2415919041
amomax.d x18, x18, (x8)
max x19, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1286
fcvt.d.lu f15, x16, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x14, x20, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rne
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x19
li x10, 2415919038
amoand.w.rl x17, x20, (x10)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 14(x9)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x14
fsgnjx.s f20, f13, f19
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x15, x13, 15
feq.s x18, f16, f16
csrrs x14, fflags, x0
sllw x13, x20, x17
fsgnjx.d f13, f17, f15
csrrs x20, fflags, x0
li x8, 2415919072
lwu x18, 11(x8)
remu x14, x16, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x19, -937
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 14(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x15, 42
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x18
c.lui x20, 0xffffa
fltq.d x13, f18, f19
csrrs x14, fflags, x0
csrrci x14, frm, 10
li x18, -1 # SDModel boundary_value: integer boundary operand
or x14, x18, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rtz
csrrs x14, fflags, x0
fclass.s x14, f17
csrrs x15, fflags, x0
sraiw x19, x17, 20
binv x17, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x15, x15
li x9, 2415919046
fld f20, 15(x9)
csrrs x16, fflags, x0
fence ior, r
sh1add.uw x16, x17, x14
minu x19, x14, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -1320
maxu x14, x14, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x18
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 13(x11)
csrrs x18, fflags, x0
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x20, x14
mulhsu x13, x18, x20
fcvt.s.d f18, f17, rdn
csrrs x13, fflags, x0
fmin.d f20, f16, f14
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x16, (x12)
fcvt.wu.s x17, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919061
lhu x20, 0(x12)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x19, x13, x14
li x8, 2415919048
amoand.w.aq x14, x19, (x8)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x13
li x8, 2415919048
amominu.w.aqrl x18, x15, (x8)
mulw x16, x19, x16
li x11, 2415919072
amoswap.d x13, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f13, f20, f18
csrrs x15, fflags, x0
srli x14, x17, 57
fltq.s x16, f15, f16
csrrs x17, fflags, x0
li x11, 2415919046
lbu x20, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x20, 741376
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x18, x16, (x10)
sh2add.uw x17, x14, x19
binvi x15, x19, 9
li x14, 0 # SDModel boundary_value: integer boundary operand
or x13, x14, x17
fence.i
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 13(x10)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 11(x9)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
minu x16, x20, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, dyn
csrrs x18, fflags, x0
fsgnjn.d f20, f20, f13
csrrs x20, fflags, x0
sra x16, x14, x20
sext.b x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.s x13, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
fdiv.s f15, f15, f17, rmm
csrrs x15, fflags, x0
csrrwi x16, time, 16
fcvt.s.lu f16, x13, rmm
csrrs x15, fflags, x0
remuw x14, x20, x18
c.slli x14, 55
divw x19, x13, x15
divw x16, x20, x18
sub x17, x20, x15
fclass.d x13, f19
csrrs x20, fflags, x0
li x12, 2415919040
amomin.d x16, x18, (x12)
xor x19, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.h x19, x15
fltq.d x13, f20, f14
csrrs x20, fflags, x0
fclass.d x20, f20
csrrs x18, fflags, x0
li x8, 2415919069
amoswap.d.aqrl x18, x17, (x8)
fdiv.s f19, f16, f14, dyn
csrrs x14, fflags, x0
and x14, x20, x17
li x11, 2415919048
amomin.w.aq x15, x16, (x11)
feq.d x14, f16, f20
csrrs x19, fflags, x0
andi x17, x14, -769
li x9, 2415919068
c.sw x15, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919042
c.sd x13, 8(x9)
sll x20, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x20
fcvt.w.d x14, f16, dyn
csrrs x16, fflags, x0
mul x18, x18, x14
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
sltiu x13, x16, -809
li x9, 2415919070
sd x15, 7(x9)
fsgnj.s f17, f17, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x16, 18
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x19, (x10)
froundnx.s f18, f16, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 0(x10)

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