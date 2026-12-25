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
li x13, 0xd1c8ababb8ff4932
li x14, 0x34cc41874583f2e6
li x15, 0x232168448798f8ca
li x16, 0xa7c3955144f8abd4
li x17, 0xf8bc812a3e54a96
li x18, 0x7f153cc19ca28e88
li x19, 0x87479bdc27888351
li x20, 0x5ea7f6778a76b6b6
li x8, 0x80de86f6531b164
fmv.d.x f13, x8
li x8, 0xdae118b34babe944
fmv.d.x f14, x8
li x8, 0xfd172829b46e71d9
fmv.d.x f15, x8
li x8, 0xc565ecbc974ec60a
fmv.d.x f16, x8
li x8, 0xc04bdcb8ada77bb9
fmv.d.x f17, x8
li x8, 0xb620f27c220a7a1d
fmv.d.x f18, x8
li x8, 0xd87d97b9ba56e931
fmv.d.x f19, x8
li x8, 0x50c402080f15e1e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b641f2cf42f350a
sd x10, 0(x9)
li x10, 0x82ae762c3ebb5f42
sd x10, 8(x9)
li x10, 0x5123f6e612e916a4
sd x10, 16(x9)
li x10, 0xe52c9a95c9bac1c9
sd x10, 24(x9)
li x10, 0x3e6f37895ccf7713
sd x10, 32(x9)
li x10, 0xf3de2f443d672d69
sd x10, 40(x9)
li x10, 0xe6dcb19a1e236434
sd x10, 48(x9)
li x10, 0x253f1c2b546572e8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f13, f13, f13
csrrs x15, fflags, x0
li x9, 2415919051
amoand.d.aqrl x17, x19, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x13, x14, x15
fadd.s f13, f20, f14, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919067
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x17, (x9)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 38
mulh x16, x16, x16
li x10, 2415919061
fld f20, 3(x10)
csrrs x14, fflags, x0
fdiv.s f16, f16, f16, rmm
csrrs x19, fflags, x0
fltq.s x15, f13, f14
csrrs x14, fflags, x0
fence.i
lui x18, 925696
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x15, (x11)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 10(x11)
c.srai x13, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f14, f18, f20
csrrs x15, fflags, x0
c.ebreak
c.slli x17, 23
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x13, x20
remuw x17, x15, x13
li x13, 1124083868
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919039
c.lw x14, 4(x9)
srliw x15, x14, 1
fle.s x17, f13, f14
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x15
bext x16, x13, x16
fsgnjn.d f13, f19, f16
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 6(x10)
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x15, fflags, x0
li x10, 2415919070
c.ld x13, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x17, fflags, x0
mulh x13, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x15, fflags, x0
fcvt.wu.d x15, f17, dyn
csrrs x20, fflags, x0
c.lui x17, 0xfffee
fminm.s f17, f14, f15
csrrs x15, fflags, x0
bset x14, x16, x20
feq.d x18, f13, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 16(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x18
fence.i
srai x20, x15, 14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
li x8, 2415919055
fsw f15, 2(x8)
csrrs x15, fflags, x0
rem x15, x14, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x10)
fnmadd.d f15, f14, f20, f13, rtz
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 45
srlw x19, x13, x19
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x20, x14, x14
c.lui x15, 0x1b
fcvt.s.l f13, x13, rne
csrrs x13, fflags, x0
sh1add x13, x20, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
fmin.s f20, f13, f18
csrrs x13, fflags, x0
fadd.s f13, f18, f20, rup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x14, x17, 26
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x18, 15
li x10, 2415919055
c.sw x14, 16(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x17, x15, 55
li x18, -5847291192981542482
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch1, x18
sh3add.uw x16, x19, x20
fence.i
c.li x20, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x19, x18, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x14, (x9)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x14, x13
ctzw x20, x19
li x8, 2415919037
amoswap.w.rl x20, x13, (x8)
li x12, 2415919044
fsw f16, 16(x12)
csrrs x15, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f17, f14, rne
csrrs x17, fflags, x0
addw x13, x16, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x20, x20, x13
li x2, 2415919069
c.swsp x20, 12(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x17
c.subw x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x13, x16, x19
cpopw x13, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
min x16, x20, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x14, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x18, -1280
fmsub.s f14, f20, f20, f13, dyn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x15, x15, x17
cpop x16, x20
c.nop
fcvtmod.w.d x18, f17, rtz
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x20, (x10)
li x11, 2415919051
amomin.d.aqrl x16, x13, (x11)
xori x20, x13, 1169
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x10, 2415919039
sw x18, 8(x10)
li x17, 4716634363506352968
csrrc x16, dpc, x17
slt x16, x16, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x9, 2415919049
amoand.w.rl x20, x20, (x9)
fcvt.d.w f14, x15
csrrs x14, fflags, x0
c.slli x16, 32
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1171925514 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 131607626 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x13
srlw x19, x14, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x17, 1154
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f15, min
csrrs x20, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x11, 2415919038
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x14, (x11)
fminm.s f18, f18, f13
csrrs x14, fflags, x0
fence.i
li x10, 2415919045
amoswap.w x13, x19, (x10)
li x11, 2415919047
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x20, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x19, x15, x20
fleq.s x20, f14, f20
csrrs x19, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x16, (x12)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x9)
fsgnjx.s f13, f13, f16
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 22
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x16, x20
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 3(x11)
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x8)
fcvt.w.s x19, f16, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f17, f16, f13, rdn
csrrs x19, fflags, x0
fcvt.s.d f16, f14, dyn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 25
li x8, 2415919054
sb x18, 14(x8)
li x9, 2415919065
ld x15, 10(x9)
fmv.d.x f20, x20
csrrs x13, fflags, x0
fsqrt.d f15, f16, rdn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rtz
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 63
binvi x16, x17, 36
flt.s x17, f16, f16
csrrs x17, fflags, x0
fmax.s f13, f20, f16
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 21
c.mv x14, x14
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x16, (x11)
binvi x18, x19, 31
li x9, 2415919060
amominu.w x13, x15, (x9)
li x8, 2415919037
amoswap.d.aq x19, x19, (x8)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 9(x10)
fence iow, i
sh3add.uw x13, x16, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x13
fmaxm.s f17, f20, f15
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x16
fmadd.d f18, f20, f15, f17, dyn
csrrs x13, fflags, x0
fsgnj.d f19, f15, f15
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rtz
csrrs x15, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x16
sra x15, x14, x17
fsgnj.s f14, f18, f14
csrrs x20, fflags, x0
li x9, 2415919049
amoswap.w.aqrl x16, x17, (x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x16, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x14
fle.s x19, f16, f15
csrrs x18, fflags, x0
fcvt.w.d x14, f13, dyn
csrrs x17, fflags, x0
fsub.d f20, f19, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919072
c.sdsp x14, 0(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x19, (x12)
li x12, 2415919034
lwu x19, 11(x12)
flt.s x19, f16, f16
csrrs x14, fflags, x0
fmaxm.d f16, f18, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
sraw x14, x13, x14
fdiv.d f15, f14, f16, dyn
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 52
sh2add x20, x15, x19
c.xor x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f13, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919046
c.lwsp x17, 0(sp)
fsub.d f15, f18, f18, rne
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x15, x16
fltq.s x14, f14, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919061
amomax.w.aqrl x16, x18, (x12)
fcvt.wu.s x14, f19, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919072
sw x16, 5(x11)
fence.i
c.ebreak
li x8, 2415919036
amoxor.w.rl x16, x16, (x8)
fmsub.s f14, f13, f19, f15, rtz
csrrs x16, fflags, x0
li x12, 2415919039
fsd f19, 9(x12)
csrrs x19, fflags, x0
li x11, 2415919036
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x16, (x11)
fli.d f15, 1.5
csrrs x13, fflags, x0
add x16, x15, x18
bset x18, x17, x14
li x12, 2415919040
lb x17, 11(x12)
fnmsub.d f17, f14, f13, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x19, (x12)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 15(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 9
fence.i
csrrwi x20, mtval2, 23
fnmadd.s f17, f15, f14, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919063
amomaxu.w.aqrl x15, x15, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, rdn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x14
slli.uw x13, x15, 20
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x13
li x12, 2415919061
fsd f16, 11(x12)
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x19
c.add x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919065
amoadd.w.aq x20, x20, (x10)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 1(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x20, x17
sh1add x16, x13, x20
srl x18, x18, x16
remu x13, x18, x14
fsgnjn.s f19, f19, f18
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f17, f19, f18, f13, rup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x19, (x8)
fmul.d f16, f13, f17, dyn
csrrs x14, fflags, x0
li x2, 2415919037
c.swsp x15, 8(sp)
fcvt.wu.s x18, f16, rup
csrrs x19, fflags, x0
fmv.d.x f13, x15
csrrs x20, fflags, x0
sh2add.uw x19, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x20, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
slliw x18, x14, 19
fmaxm.d f14, f17, f16
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x13, x17
csrrwi x19, cycle, 27
sh2add x20, x15, x18
fsgnjn.s f15, f13, f13
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x20, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x15, x15, x15
cpopw x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f13, f14, f20
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3347273571088714923 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8074206672636253246 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x18, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x9, 2415919070
c.sw x13, 4(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x20, x19, x19
ori x14, x20, -1310
fcvt.w.s x20, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919036
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x20, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 29
fsgnjn.s f15, f20, f20
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 11(x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x19, x15, -671
clz x18, x20
li x9, 2415919033
fsw f16, 4(x9)
csrrs x14, fflags, x0
c.sub x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x16
orc.b x19, x19
c.addw x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x18, x18, x14
c.nop
fsgnjx.d f16, f15, f19
csrrs x13, fflags, x0
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x17, x14, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x15, (x9)
fmul.d f20, f15, f13, rdn
csrrs x15, fflags, x0
add x14, x13, x18
fence.i
fsub.d f16, f17, f19, rdn
csrrs x20, fflags, x0
fsgnjn.d f16, f14, f20
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x15, x20, -698
li x8, 2415919041
amomax.d x20, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919072
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x20, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x17
orc.b x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 1(x9)
feq.d x20, f20, f19
csrrs x18, fflags, x0
ori x19, x19, 479
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
fmax.d f13, f13, f19
csrrs x19, fflags, x0
subw x13, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919052
lh x16, 14(x11)
c.li x13, 26
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x15, f19, f15
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 5(x8)
fltq.s x14, f18, f14
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 21
li x12, 2415919052
amoand.w.rl x18, x19, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
minu x20, x20, x13
li x9, 2415919052
lhu x15, 1(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x19
fsgnj.d f15, f18, f17
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919066
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x15, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x14
fsgnjx.d f14, f16, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f20, f18, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
max x18, x16, x16
zext.h x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f18, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919053
lw x18, 10(x8)
bclri x17, x16, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sub x13, x17, x20
fcvt.d.lu f19, x20, dyn
csrrs x19, fflags, x0
fmsub.s f16, f16, f17, f17, dyn
csrrs x17, fflags, x0
zext.h x20, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 9
li x2, 2415919065
c.sdsp x19, 8(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x20, x15
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x11)
fleq.d x13, f18, f16
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f15, x17, rtz
csrrs x20, fflags, x0
fence.i
fclass.s x17, f16
csrrs x20, fflags, x0
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add x13, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
clzw x15, x18
li x10, 2415919048
amoswap.w x16, x15, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 24
fle.d x15, f13, f13
csrrs x18, fflags, x0
sext.h x17, x20
addi x20, x17, -16
li x9, 2415919065
ld x16, 10(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x16, (x11)
c.lui x19, 0xfffef
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.s.lu f20, x16, rne
csrrs x18, fflags, x0
li x9, 2415919038
lw x17, 3(x9)
div x18, x18, x19
fmaxm.s f17, f14, f15
csrrs x16, fflags, x0
fltq.d x16, f18, f16
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x13
fli.d f15, -1.0
csrrs x16, fflags, x0
sra x14, x17, x18
sra x17, x17, x14
max x17, x14, x19
c.nop
mulhu x17, x18, x18
flt.s x14, f19, f15
csrrs x14, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.w x20, f15
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
fcvt.lu.s x20, f20, dyn
csrrs x14, fflags, x0
fmv.x.w x13, f16
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 2(x11)
csrrs x18, fflags, x0
li x11, 2415919066
amoor.w.aq x14, x15, (x11)
li x2, 2415919032
c.lwsp x14, 4(sp)
minu x16, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x14, x13
sltiu x18, x14, 1078
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x13, x20, x19
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 5(x11)
csrrs x14, fflags, x0
fsgnj.d f20, f13, f16
csrrs x13, fflags, x0
fcvt.d.lu f14, x20, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919053
c.lw x15, 4(x10)
fnmsub.d f13, f15, f14, f14, rdn
csrrs x17, fflags, x0
feq.s x20, f16, f16
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x19, x19, x14
li x11, 2415919049
c.ld x13, 8(x11)
fmin.d f20, f19, f20
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x18, x16
c.sub x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x15, (x8)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919047
li x14, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x15, (x8)
sext.b x16, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x17, 6
fcvtmod.w.d x16, f16, rtz
csrrs x19, fflags, x0
sh3add.uw x18, x15, x18
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 2(x8)
li x10, 2415919065
ld x18, 16(x10)
li x12, 2415919056
fsd f15, 15(x12)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x20, x15, -432
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x13
li x8, 2415919062
amoswap.w.rl x19, x19, (x8)
fcvt.l.s x20, f17, rtz
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x20, 33
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x20, x13, x18
fleq.s x19, f18, f17
csrrs x15, fflags, x0
li x10, 2415919066
sh x15, 14(x10)
li x2, 2415919055
c.ldsp x20, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x20, (x11)
flt.s x15, f13, f18
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x15, (x12)
fltq.s x13, f13, f16
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x14, x19, 13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x15, x15
minu x20, x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x18
cpopw x17, x20
fltq.d x15, f13, f17
csrrs x18, fflags, x0
fadd.d f20, f16, f18, dyn
csrrs x20, fflags, x0
fmsub.d f20, f13, f19, f20, rdn
csrrs x18, fflags, x0
rem x17, x14, x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 1(x10)
rem x20, x17, x20
fmadd.s f14, f19, f18, f18, rne
csrrs x18, fflags, x0
min x20, x16, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x13, (x11)
fence.i
fleq.s x19, f20, f19
csrrs x14, fflags, x0
slt x17, x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 15
add x14, x17, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
c.addiw x20, -23
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x18
sh2add x20, x17, x16
c.addw x15, x15
fmv.x.w x17, f18
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x20
slliw x17, x13, 10
fmaxm.d f13, f13, f13
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.x.d x18, f19
csrrs x16, fflags, x0
sh3add.uw x18, x18, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
addi x19, x15, 910
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x15, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x18
fcvt.d.l f20, x16, dyn
csrrs x13, fflags, x0
li x14, 31
csrrw x13, fflags, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 1(x11)
c.addw x14, x13
c.srli x15, 17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x20, x19
c.li x13, -15
li x8, 2415919057
amoor.d x19, x13, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x14
li x12, 2415919066
fld f17, 10(x12)
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x15, x17
fence.i
fsgnjx.d f17, f13, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f19, f14, f19
csrrs x14, fflags, x0
cpopw x17, x19
fnmsub.d f13, f20, f15, f16, rtz
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1717577323 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3055285802 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x13, x16
fnmadd.d f20, f16, f13, f18, rdn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x15
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 3(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 33
li x12, 2415919041
fld f19, 4(x12)
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x18
fsub.d f16, f20, f19, dyn
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
remuw x13, x17, x19
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x8)
srai x16, x18, 30
bclr x14, x16, x20
li x10, 2415919037
lhu x14, 7(x10)
li x9, 2415919061
lb x18, 8(x9)
li x12, 2415919056
lw x16, 11(x12)
fsgnjn.d f15, f16, f16
csrrs x20, fflags, x0
li x11, 2415919063
sw x20, 10(x11)
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8585464232094780491 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7028680223076330063 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x20, (x9)
li x12, 2415919057
sd x20, 13(x12)
fmaxm.d f17, f20, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.b x19, x15
c.ebreak
li x2, 2415919072
c.ldsp x18, 0(sp)
c.add x19, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x12)
fence.i
sh1add.uw x17, x13, x14
sub x14, x14, x16
sh1add.uw x17, x20, x18
fcvt.s.d f15, f17, rtz
csrrs x13, fflags, x0
fdiv.s f14, f16, f18, dyn
csrrs x13, fflags, x0
fcvt.s.d f15, f20, dyn
csrrs x16, fflags, x0
fmaxm.d f13, f18, f14
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rmm
csrrs x13, fflags, x0
ctzw x13, x19
divu x13, x18, x14
flt.s x14, f19, f17
csrrs x19, fflags, x0
mulhu x14, x17, x20
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x13, (x12)
fcvtmod.w.d x16, f14, rtz
csrrs x20, fflags, x0
c.and x14, x13
fnmadd.d f19, f17, f14, f14, dyn
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919064
sw x17, 15(x11)
li x8, 2415919047
lh x17, 16(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x20, 396
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, rup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
mulhsu x17, x20, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x14, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclri x17, x19, 5
c.and x13, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rne
csrrs x15, fflags, x0
fmsub.s f16, f17, f19, f18, rtz
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
li x11, 2415919053
amomaxu.w.aqrl x14, x19, (x11)
li x9, 2415919069
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x16, (x9)
fence.i
feq.s x17, f15, f15
csrrs x18, fflags, x0
fclass.d x19, f13
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x13
li x9, 2415919047
lwu x20, 11(x9)
li x10, 2415919037
amoswap.w.aqrl x14, x13, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x14
fsgnj.d f17, f13, f17
csrrs x17, fflags, x0
fdiv.d f18, f17, f17, rdn
csrrs x20, fflags, x0
lui x20, 675840
fmaxm.s f15, f15, f20
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 14(x9)
lui x20, 602112
li x10, 2415919054
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x16, (x10)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 4(x11)
feq.d x18, f14, f16
csrrs x14, fflags, x0
li x9, 2415919060
lh x13, 10(x9)
addi x20, x16, 904
slliw x19, x15, 18
fnmsub.s f17, f20, f15, f19, rdn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x15, x18
li x20, 4332972979994770479
csrrc x20, mtval, x20
c.and x13, x15
fence.i
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 15(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x15, (x10)
li x9, 2415919066
amomaxu.d.aq x14, x16, (x9)
fcvt.wu.d x19, f14, dyn
csrrs x19, fflags, x0
fence iow, io
froundnx.s f15, f17, rne
csrrs x16, fflags, x0
li x10, 2415919051
amominu.d.aq x13, x14, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x14
sltiu x15, x15, -1205
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x17, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x17, x18, x17
fsgnj.d f15, f14, f17
csrrs x20, fflags, x0
fadd.d f17, f18, f18, dyn
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 9(x9)
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x15, fflags, x0
ctzw x17, x20
fltq.d x15, f13, f16
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x17
fence.i
add x14, x18, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x15
fleq.s x16, f15, f17
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x18, fflags, x0
min x14, x19, x17
li x11, 2415919032
amoand.w.rl x18, x18, (x11)
sh3add.uw x13, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 1600
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x13
fcvt.lu.d x19, f13, dyn
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x19, fflags, x0
fround.d f17, f15, rdn
csrrs x17, fflags, x0
fence irw, irw
li x10, 2415919050
sh x16, 10(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x15, x20
fadd.d f15, f14, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x10)
c.slli x19, 10
fleq.d x20, f16, f19
csrrs x19, fflags, x0
li x2, 2415919059
c.swsp x17, 4(sp)
li x2, 2415919062
c.sdsp x14, 8(sp)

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