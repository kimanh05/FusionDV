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
li x13, 0xb7a4d835dfa3a5cb
li x14, 0x8fccef6843486da3
li x15, 0x474f3a342b4fb1e6
li x16, 0x3844ba4e17dea81
li x17, 0x40a352edd0eb2f77
li x18, 0xbf419ffa060f6f18
li x19, 0x7fb9e6cc2e6954b8
li x20, 0x7e9518fc58bab400
li x8, 0x541b3d83c57341b1
fmv.d.x f13, x8
li x8, 0xcb70cb6cede0168d
fmv.d.x f14, x8
li x8, 0xb2cdcdd0ef8c1e4c
fmv.d.x f15, x8
li x8, 0xac0870b9b941bf0a
fmv.d.x f16, x8
li x8, 0x6a22a5667dd77cbb
fmv.d.x f17, x8
li x8, 0x2d5de62b70bbbe73
fmv.d.x f18, x8
li x8, 0x2d797fa61b8131a6
fmv.d.x f19, x8
li x8, 0x5f1faa69ccfbbaa6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x79d5c2d7a4ab1cc6
sd x10, 0(x9)
li x10, 0x655dec235a125e23
sd x10, 8(x9)
li x10, 0xaedbe942bf96cc1f
sd x10, 16(x9)
li x10, 0xe07f7ee2fa2c3fcd
sd x10, 24(x9)
li x10, 0x1d106adb35ad27a3
sd x10, 32(x9)
li x10, 0xfa928a2f2a24b2ea
sd x10, 40(x9)
li x10, 0xfd91d8ce9830e8aa
sd x10, 48(x9)
li x10, 0xd6970021ae21ef42
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.lu.s x14, f20, dyn
csrrs x18, fflags, x0
sext.h x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x16, x18, 539
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fli.s f19, 0.75
csrrs x15, fflags, x0
sra x14, x20, x13
sub x20, x15, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x18
fence.i
bclr x18, x19, x16
c.ebreak
froundnx.d f17, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919060
sb x14, 13(x10)
li x10, 2415919035
fsw f14, 14(x10)
csrrs x13, fflags, x0
li x8, 2415919036
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x18, (x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x13
c.addiw x17, 0
li x10, 2415919033
amoswap.d.rl x20, x17, (x10)
fli.d f15, 8.0
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x17, x20, 1936
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x17, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x13
fcvt.l.d x13, f16, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919042
amominu.d.aq x13, x19, (x8)
binv x13, x19, x17
fsqrt.d f16, f13, dyn
csrrs x20, fflags, x0
fsgnjx.s f13, f17, f17
csrrs x18, fflags, x0
c.nop
li x10, 2415919039
fsd f18, 0(x10)
csrrs x20, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 41
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x20, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x18, x20
c.addi x16, 10
flt.s x15, f18, f19
csrrs x19, fflags, x0
ctzw x20, x13
sh2add.uw x17, x18, x14
c.addi16sp sp, 16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x16, (x8)
li x12, 2415919051
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x19, (x12)
c.nop
fsub.s f16, f20, f19, rdn
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
c.addiw x16, 17
fround.s f13, f17, dyn
csrrs x18, fflags, x0
fclass.s x16, f14
csrrs x19, fflags, x0
li x14, 150
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x17, fcsr, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
fnmsub.s f17, f17, f16, f15, dyn
csrrs x18, fflags, x0
ori x19, x17, -196
li x12, 2415919044
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x18, (x12)
sra x18, x19, x16
or x18, x17, x18
li x9, 2415919042
lb x17, 14(x9)
bexti x18, x19, 43
fcvt.wu.d x20, f20, rdn
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x16
slti x14, x13, 1938
li x9, 2415919047
amoand.d.rl x13, x14, (x9)
fsub.d f17, f17, f17, rmm
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
cpop x14, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x17
srliw x19, x18, 22
min x17, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 53
mulhsu x20, x19, x19
bclri x18, x15, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x17, 887
fcvtmod.w.d x15, f19, rtz
csrrs x17, fflags, x0
li x11, 2415919044
lh x17, 10(x11)
fmaxm.s f20, f14, f18
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x17
mulhu x19, x19, x20
li x11, 2415919058
amomaxu.w x16, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x13, f20, rtz
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x14
li x8, 2415919046
amoxor.d x18, x17, (x8)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x15, x17
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x9)
csrrs x16, fflags, x0
fence rw, irw
divu x15, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f13, f19, f18, f18, rtz
csrrs x18, fflags, x0
sh3add.uw x19, x20, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x17, x19, x15
addw x18, x13, x16
bseti x20, x14, 4
bext x18, x20, x13
sh2add x20, x19, x16
mulhsu x15, x16, x16
li x12, 2415919066
c.sw x15, 4(x12)
remu x16, x18, x17
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 3(x12)
csrrs x13, fflags, x0
li x9, 2415919071
amoxor.d.rl x20, x16, (x9)
fmv.w.x f17, x15
csrrs x13, fflags, x0
srl x14, x19, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x17, x19, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 8(x11)
li x11, 2415919033
amoor.w.aq x15, x14, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x20, 41
c.subw x14, x14
fltq.d x15, f14, f19
csrrs x16, fflags, x0
li x8, 2415919051
amoadd.w.aq x14, x13, (x8)
divw x14, x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x15
fmaxm.s f20, f18, f15
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x10)
csrrs x17, fflags, x0
fminm.d f19, f14, f13
csrrs x17, fflags, x0
li x12, 2415919035
sd x13, 9(x12)
fence.tso
flt.s x17, f13, f15
csrrs x13, fflags, x0
li x11, 2415919072
amoswap.d.rl x17, x19, (x11)
sh2add x16, x15, x19
ctz x13, x17
c.lui x17, 0x1b
fmv.x.w x15, f19
csrrs x17, fflags, x0
li x2, 2415919054
c.sdsp x18, 0(sp)
li x8, 2415919042
amominu.w x14, x20, (x8)
fltq.d x16, f13, f18
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
slli x15, x17, 39
fcvt.d.wu f18, x17
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f18, f19, f17, f19, rne
csrrs x18, fflags, x0
li x11, 2415919042
amoxor.d.aq x19, x15, (x11)
and x16, x17, x14
csrrci x16, dcsr, 21
sh3add.uw x13, x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
fsqrt.s f13, f20, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 1(x8)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f13, f13, f13
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x10)
sh2add.uw x14, x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x15, -806
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919034
c.ld x13, 8(x11)
flt.s x17, f13, f13
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 12(x8)
li x9, 2415919072
fsw f17, 2(x9)
csrrs x19, fflags, x0
fcvtmod.w.d x18, f17, rtz
csrrs x17, fflags, x0
fsgnj.d f20, f14, f13
csrrs x14, fflags, x0
slli.uw x17, x13, 50
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x15
li x12, 2415919053
amoadd.d x17, x14, (x12)
fnmadd.d f17, f17, f17, f17, rdn
csrrs x15, fflags, x0
fsub.d f14, f18, f15, rne
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x16, (x9)
mulh x13, x20, x15
li x9, 2415919062
amomaxu.w.aqrl x13, x16, (x9)
fcvtmod.w.d x18, f13, rtz
csrrs x15, fflags, x0
slliw x16, x18, 16
min x17, x14, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x13, x19
and x19, x16, x13
binv x15, x15, x15
subw x19, x19, x17
mul x18, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fminm.d f17, f18, f17
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 5
fmadd.s f13, f15, f20, f20, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
fence.tso
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x17, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add x20, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f18, f13, f17, f15, rne
csrrs x13, fflags, x0
xor x13, x13, x15
fmsub.s f19, f17, f17, f18, dyn
csrrs x19, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x14, 1347
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x20, 38
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x17, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f20, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, 1.0
csrrs x17, fflags, x0
fclass.s x14, f16
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 1(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x13, x16, (x8)
c.lui x14, 0xfffef
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x15, x13, x18
c.li x16, -12
slt x20, x17, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x17
li x10, 2415919046
lhu x17, 15(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x16, x16, 857
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, -1726
froundnx.d f17, f19, dyn
csrrs x18, fflags, x0
li x9, 2415919035
lwu x19, 0(x9)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
fmadd.d f17, f17, f17, f16, dyn
csrrs x15, fflags, x0
fcvt.d.s f17, f17
csrrs x14, fflags, x0
fmv.x.d x16, f15
csrrs x17, fflags, x0
fcvt.w.d x19, f19, rmm
csrrs x15, fflags, x0
fround.d f13, f19, rmm
csrrs x16, fflags, x0
addi x16, x18, 1622
fcvt.l.s x17, f14, dyn
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 4(x11)
csrrs x20, fflags, x0
feq.d x13, f15, f16
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x19
fmaxm.s f20, f13, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f17, f14, f16
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x10)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x11)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x19, 2
sll x15, x15, x14
lui x13, 565248
csrrwi x16, cycle, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x16
fmsub.s f19, f18, f17, f16, rup
csrrs x20, fflags, x0
zext.h x14, x13
or x13, x14, x18
lui x14, 516096
and x18, x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
li x10, 2415919063
sw x15, 12(x10)
feq.d x18, f20, f20
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rne
csrrs x20, fflags, x0
or x20, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x19, (x10)
li x9, 2415919037
fsd f15, 15(x9)
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x17, (x8)
fli.d f15, 256.0
csrrs x15, fflags, x0
fmax.d f14, f15, f19
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x16, (x9)
sext.h x15, x14
clz x13, x19
fle.s x15, f18, f16
csrrs x14, fflags, x0
fence io, irw
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x20, fflags, x0
froundnx.d f17, f17, rtz
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x2, 2415919045
c.sdsp x14, 16(sp)
li x10, 2415919044
fsd f14, 4(x10)
csrrs x17, fflags, x0
li x8, 2415919063
li x15, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x13, (x8)
bset x16, x18, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x14
remu x18, x13, x17
li x2, 2415919058
c.lwsp x20, 4(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x15, x15
fence.i
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x19, (x11)
divu x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x17, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x20, fflags, x0
li x9, 2415919066
fsd f16, 12(x9)
csrrs x18, fflags, x0
fsgnjn.d f15, f16, f13
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
slti x19, x20, 486
sltiu x20, x18, 1456
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x13, (x10)
lui x13, 761856
fmaxm.d f13, f13, f14
csrrs x17, fflags, x0
clzw x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x17, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -309
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
c.addiw x15, -23
fli.d f17, 256.0
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2757122110 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 428244685 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x13, -575
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x19, (x10)
fcvt.s.l f15, x14, dyn
csrrs x18, fflags, x0
li x12, 2415919049
amomax.d.aqrl x16, x13, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x13, 40
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919065
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x20, (x11)
csrrsi x17, dpc, 18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
fcvt.d.w f17, x17
csrrs x13, fflags, x0
fmadd.d f14, f20, f19, f17, rmm
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x20, f18, f17
csrrs x14, fflags, x0
fence.tso
li x9, 2415919067
amoor.w x18, x13, (x9)
fcvt.w.d x14, f19, rtz
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x17
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x15, (x9)
sext.b x15, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x20, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x18, x13, x16
li x2, 2415919072
c.ldsp x19, 8(sp)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x18, x13
remuw x15, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x17, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x17, 44
or x18, x15, x16
fcvt.d.wu f16, x14
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x15, x18, 14
fmsub.d f14, f20, f20, f19, dyn
csrrs x14, fflags, x0
flt.s x17, f18, f18
csrrs x13, fflags, x0
li x8, 2415919058
fsw f19, 6(x8)
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 5(x12)
fence iw, i
fnmadd.d f16, f13, f20, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -1779
zext.h x17, x14
li x10, 2415919049
amoor.w x15, x13, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fclass.s x13, f20
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
fnmsub.d f16, f20, f17, f15, rne
csrrs x14, fflags, x0
froundnx.s f19, f17, dyn
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x16
fmadd.s f20, f19, f16, f16, dyn
csrrs x15, fflags, x0
fsgnj.s f16, f15, f20
csrrs x14, fflags, x0
fround.d f14, f15, rdn
csrrs x19, fflags, x0
li x11, 2415919062
lb x18, 15(x11)
mulhu x19, x19, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.lu.s x17, f18, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 12(x11)
csrrs x19, fflags, x0
fcvt.w.d x19, f16, rne
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f16, x18
csrrs x13, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x11)
sext.h x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 16(x8)
fle.d x16, f18, f15
csrrs x20, fflags, x0
sext.h x15, x14
li x2, 2415919070
c.swsp x17, 4(sp)
li x12, 2415919033
fsd f16, 16(x12)
csrrs x17, fflags, x0
slli x20, x20, 26
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x16
or x14, x16, x14
feq.s x17, f17, f15
csrrs x15, fflags, x0
c.srli x13, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x13, -19
fcvt.lu.d x18, f15, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x15, x17, 48
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 31
lui x13, 434176
fence iorw, r
fmsub.d f13, f18, f17, f17, dyn
csrrs x16, fflags, x0
fmax.d f17, f17, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x19, f19
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x20, x14, (x8)
lui x19, 839680
srlw x20, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919039
sb x17, 9(x8)
li x18, -6833648189325062328
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x13, cycle, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
min x14, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x17, (x9)
mulh x20, x18, x18
sh3add.uw x19, x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x17, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x18, 15
c.nop
fleq.d x16, f20, f16
csrrs x20, fflags, x0
sllw x19, x20, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x17
fli.d f20, min
csrrs x15, fflags, x0
c.nop
csrrci x17, instret, 3
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x17
fmadd.d f19, f15, f14, f14, rmm
csrrs x16, fflags, x0
srlw x16, x14, x20
li x10, 2415919050
fsw f15, 14(x10)
csrrs x16, fflags, x0
fltq.d x20, f14, f18
csrrs x17, fflags, x0
c.li x19, -25
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x16
c.add x19, x20
fcvt.lu.s x17, f16, rup
csrrs x20, fflags, x0
fence.i
fmv.w.x f17, x13
csrrs x20, fflags, x0
fnmadd.d f16, f18, f20, f15, rup
csrrs x16, fflags, x0
fsgnjn.s f16, f19, f15
csrrs x14, fflags, x0
cpopw x20, x17
andi x13, x19, 559
fsub.d f14, f15, f16, rtz
csrrs x19, fflags, x0
li x11, 2415919057
amoor.w x15, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919046
lwu x14, 10(x8)
fence ior, rw
li x12, 2415919070
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x19, (x12)
lui x13, 765952
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x17, x13
slti x15, x18, -1312
fmin.d f14, f19, f15
csrrs x19, fflags, x0
fsub.d f15, f18, f19, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x10)
li x11, 2415919057
amomaxu.w x17, x20, (x11)
c.nop
fmv.d.x f19, x13
csrrs x16, fflags, x0
bexti x17, x15, 0
fle.d x19, f20, f18
csrrs x19, fflags, x0
fmin.d f13, f16, f20
csrrs x13, fflags, x0
srliw x13, x13, 10
c.lui x17, 0x1e
bext x15, x20, x18
li x12, 2415919065
lw x14, 16(x12)
feq.d x18, f14, f14
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
fmsub.s f18, f16, f18, f16, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
ctz x15, x15
mulhu x14, x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x13, x20, 2008
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x8)
csrrs x13, fflags, x0
fminm.s f13, f19, f20
csrrs x20, fflags, x0
li x9, 2415919067
c.sw x14, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x19, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x17
fence.i
srliw x16, x17, 21
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x19, x19, 39
froundnx.d f19, f16, rne
csrrs x17, fflags, x0
fltq.s x15, f16, f20
csrrs x17, fflags, x0
rem x16, x15, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 6(x11)
fminm.s f14, f15, f14
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
andi x18, x19, -652
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x19, mtval2, 29
mulw x15, x18, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 20
divuw x16, x17, x13
ctz x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919060
c.ld x15, 8(x12)
sltiu x17, x14, 140
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x19, x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x17, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
max x20, x18, x18
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x20, f17
csrrs x17, fflags, x0
remuw x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x13
c.srai x15, 44
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x14, x13
li x9, 2415919044
c.sd x13, 0(x9)
fcvt.l.d x15, f18, rdn
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5767259844413321177 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fsgnjx.s f13, f19, f19
csrrs x20, fflags, x0
fence or, rw
bseti x16, x16, 24
srli x20, x18, 60
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x13, x15
c.nop
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x16
sh3add.uw x15, x18, x14
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x10)
csrrs x13, fflags, x0
c.and x14, x13
srai x13, x13, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -19
c.nop
fclass.s x19, f19
csrrs x19, fflags, x0
srli x16, x20, 33
li x8, 2415919062
flw f16, 1(x8)
csrrs x13, fflags, x0
bclri x18, x20, 37
fnmadd.s f18, f20, f19, f15, rtz
csrrs x18, fflags, x0
fcvtmod.w.d x18, f15, rtz
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x15, -12
fmax.s f18, f19, f17
csrrs x17, fflags, x0
xor x16, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x16
fround.d f18, f20, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919052
lwu x16, 12(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
ori x16, x17, -1081
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f15, f19
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x18, x15, -358
fnmsub.s f15, f16, f16, f19, rtz
csrrs x16, fflags, x0
fminm.d f14, f13, f17
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x13, x20, (x12)
fmaxm.s f13, f14, f15
csrrs x14, fflags, x0
bext x20, x17, x16
min x14, x19, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rdn
csrrs x14, fflags, x0
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x19, x15
li x12, 2415919040
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x18, (x12)
binv x16, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x17, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x17, -1901
subw x16, x15, x15
fli.d f13, 0.25
csrrs x15, fflags, x0
csrrwi x14, instret, 8
fle.d x16, f16, f18
csrrs x18, fflags, x0
fmv.x.w x14, f20
csrrs x13, fflags, x0
srai x18, x14, 40
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 53
fmax.s f15, f18, f18
csrrs x16, fflags, x0
li x15, 8519964848858124293
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x18
fmin.s f20, f16, f14
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1183
c.li x13, 5
fence.i
sraw x13, x20, x16
fmin.s f19, f14, f18
csrrs x17, fflags, x0
addi x16, x19, 515
divu x14, x14, x17
li x10, 2415919040
c.ld x14, 16(x10)
fcvt.wu.d x19, f14, rup
csrrs x18, fflags, x0
li x12, 2415919064
amoswap.w x20, x15, (x12)
div x20, x18, x18
fence.i
li x10, 2415919047
amomin.w.aqrl x16, x20, (x10)
bseti x17, x15, 2
fminm.s f18, f16, f17
csrrs x18, fflags, x0
fence.i
fmv.x.w x19, f13
csrrs x14, fflags, x0
li x11, 2415919071
fsw f18, 5(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 4
ctz x15, x17
lui x18, 114688
c.slli x15, 58
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
fnmsub.d f13, f16, f14, f14, rup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x14, x15, x13
fence.i
sext.h x13, x16
fleq.d x16, f18, f14
csrrs x13, fflags, x0
li x11, 2415919066
amominu.w.aqrl x16, x16, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 17
li x10, 2415919054
fld f13, 5(x10)
csrrs x17, fflags, x0
li x12, 2415919057
amominu.w x14, x20, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x15, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2368091202276176710 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6136758122706592809 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x12)
fcvtmod.w.d x16, f18, rtz
csrrs x20, fflags, x0
fcvt.s.l f13, x18, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x15
slli.uw x13, x14, 53
orc.b x20, x13
c.addi x18, -18
li x2, 2415919046
c.swsp x18, 12(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 578
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4000956029 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3607997260 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
fclass.s x14, f13
csrrs x17, fflags, x0
mulhu x19, x18, x15
li x8, 2415919064
fsw f20, 7(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919054
fsw f16, 5(x12)
csrrs x14, fflags, x0
remu x16, x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x17, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x19
li x12, 2415919061
amoor.w.aq x20, x14, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x20, fflags, x0
addi x20, x17, 166
li x19, 2
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x19
bclri x17, x16, 36
orc.b x16, x13
fmaxm.d f20, f14, f13
csrrs x19, fflags, x0
fsgnj.s f15, f20, f20
csrrs x14, fflags, x0
slt x17, x16, x15
sllw x13, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x13, 1066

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