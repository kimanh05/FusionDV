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
li x13, 0x50338fcd64bf30fc
li x14, 0xb77901a064272ce2
li x15, 0xb4a2c92744d6adc6
li x16, 0xf930f2af2eceba5f
li x17, 0x83bbfd325af3fe00
li x18, 0x653088ed59d31940
li x19, 0x65d283997c8ae9d1
li x20, 0x44214e98614873d0
li x8, 0xce1ddc16d5380ff6
fmv.d.x f13, x8
li x8, 0x99db99a82f573f67
fmv.d.x f14, x8
li x8, 0xb217d23257930037
fmv.d.x f15, x8
li x8, 0xfbb7565199eabf3
fmv.d.x f16, x8
li x8, 0xdfba87323edd476a
fmv.d.x f17, x8
li x8, 0x1da12bba94e7bd42
fmv.d.x f18, x8
li x8, 0x4479b69ac5544bcd
fmv.d.x f19, x8
li x8, 0x4af0a404aae9b813
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb963f54342b16434
sd x10, 0(x9)
li x10, 0x5bcf31cbcb0fcad
sd x10, 8(x9)
li x10, 0xdb714ddd59350287
sd x10, 16(x9)
li x10, 0xf6f411e92abdb9e6
sd x10, 24(x9)
li x10, 0x2b74872bbd77ea85
sd x10, 32(x9)
li x10, 0xabf63c65d4e3f56
sd x10, 40(x9)
li x10, 0x36918c27511b9f7e
sd x10, 48(x9)
li x10, 0x7b7c490f7c3397db
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8208273147532568922 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -364955221173049270 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f17, f16
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x13, x17, 257
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f17, f13, f18
csrrs x18, fflags, x0
maxu x13, x18, x18
li x12, 2415919041
c.sw x14, 8(x12)
fence.tso
li x11, 2415919071
amoand.d.aq x14, x18, (x11)
c.lui x13, 0xffff1
li x12, 2415919060
amominu.w.aq x17, x20, (x12)
clzw x20, x16
remw x15, x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x14, x19
li x10, 2415919050
amoswap.w.aqrl x13, x17, (x10)
fmaxm.s f15, f18, f20
csrrs x18, fflags, x0
fsgnjn.s f17, f17, f16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x17, -1147
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 14(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x17, x17, 1813
fnmadd.d f19, f19, f18, f17, rne
csrrs x17, fflags, x0
li x9, 2415919072
fsw f15, 8(x9)
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x20, (x10)
fdiv.s f19, f16, f15, rup
csrrs x16, fflags, x0
divuw x19, x19, x13
froundnx.d f19, f13, rne
csrrs x20, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 10(x11)
fdiv.s f20, f17, f13, rmm
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 2(x10)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 11(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x13, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x12)
li x10, 2415919032
lbu x13, 9(x10)
fcvt.l.s x16, f20, rdn
csrrs x16, fflags, x0
slli.uw x14, x16, 49
fleq.s x15, f16, f19
csrrs x13, fflags, x0
fsgnjx.d f16, f17, f19
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919044
amomax.d.rl x17, x14, (x12)
fence.i
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 13(x9)
sh1add x18, x17, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x19, x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
binvi x19, x18, 61
fnmsub.d f16, f17, f14, f17, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919053
fld f14, 12(x12)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
li x2, 2415919055
c.sdsp x17, 16(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 29
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x18, (x9)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
fcvt.d.l f16, x13, rdn
csrrs x20, fflags, x0
fli.d f16, 256.0
csrrs x17, fflags, x0
add.uw x14, x20, x18
fence ior, io
fence.i
li x11, 2415919048
amoxor.w.rl x20, x19, (x11)
fence.i
slliw x16, x18, 24
li x11, 2415919039
c.sw x15, 0(x11)
li x11, 2415919037
lh x20, 7(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x13
srlw x15, x13, x18
csrrsi x16, instret, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x18, x15, -1376
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919053
amoxor.w.rl x18, x13, (x8)
sltiu x13, x16, 321
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x2, 2415919041
c.swsp x13, 4(sp)
slt x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
sext.b x14, x13
li x2, 2415919050
c.swsp x17, 4(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x13, (x8)
srliw x15, x16, 4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -1
add x18, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x14, x14
li x11, 2415919067
sh x14, 1(x11)
mulw x17, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x18
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 14(x12)
csrrs x20, fflags, x0
sllw x18, x13, x17
c.li x14, -11
remuw x14, x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x14, 19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x17, x20
subw x13, x15, x17
li x8, 2415919069
lh x17, 1(x8)
c.li x19, 11
fence.i
fcvt.w.s x17, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x20, x15, (x9)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x9)
csrrs x20, fflags, x0
li x8, 2415919049
sb x19, 0(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.d x18, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x19, x17
fsqrt.d f18, f16, dyn
csrrs x15, fflags, x0
c.andi x13, -16
srli x17, x20, 33
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x15, 2028
fadd.d f16, f17, f16, rup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
fminm.s f14, f18, f16
csrrs x14, fflags, x0
fence.i
fmv.x.w x18, f14
csrrs x16, fflags, x0
divu x20, x14, x16
fleq.s x13, f18, f17
csrrs x14, fflags, x0
c.mv x15, x19
fmaxm.s f18, f13, f14
csrrs x14, fflags, x0
li x2, 2415919056
c.ldsp x20, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x16, (x10)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x13, x15, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x20
fmv.x.d x19, f19
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x15, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x19, x19
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 6(x9)
csrrs x16, fflags, x0
li x10, 2415919053
amomaxu.w x16, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 52
slt x13, x18, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x17, x13
li x9, 2415919066
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x18, (x9)
fence.tso
fence.i
li x11, 2415919042
amoxor.d x16, x14, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x17
li x8, 2415919052
amoxor.w.aqrl x15, x20, (x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 59
li x10, 2415919048
amomin.w x20, x16, (x10)
csrrsi x17, mcause, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rmm
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x17
fmadd.s f18, f13, f14, f19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x18, f19, rmm
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x14, 1044480
li x8, 2415919049
amoor.w.aq x14, x16, (x8)
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x13
fsgnjx.d f15, f20, f18
csrrs x14, fflags, x0
fence.i
li x12, 2415919034
fsd f17, 4(x12)
csrrs x15, fflags, x0
subw x20, x19, x17
li x12, 2415919072
amoand.d.aq x19, x17, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x14, (x12)
li x12, 2415919067
li x14, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x12)
fcvt.s.wu f16, x20, rmm
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x13, (x12)
binv x17, x20, x17
bext x17, x16, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x19, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x14, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
fmadd.s f18, f14, f16, f20, rmm
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
fmadd.d f14, f20, f20, f13, rdn
csrrs x15, fflags, x0
fround.s f17, f17, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x18
orc.b x16, x13
li x9, 2415919033
amomax.w x17, x19, (x9)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 14(x8)
fence.i
fmaxm.d f16, f20, f14
csrrs x15, fflags, x0
cpop x18, x19
li x12, 2415919039
amomin.d.aqrl x16, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 5
div x15, x13, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 3(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 24
mulw x15, x20, x14
li x12, 2415919034
lwu x14, 5(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x13, x15
c.ebreak
c.nop
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x14, x18
li x12, 2415919053
amoor.d.aq x13, x17, (x12)
c.or x15, x15
andi x17, x15, 304
fmsub.s f19, f20, f16, f16, rup
csrrs x19, fflags, x0
li x12, 2415919043
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x19, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x13, x15, x13
fence orw, i
mulh x20, x13, x20
c.sub x15, x15
li x2, 2415919057
c.sdsp x15, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
bset x14, x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
bseti x14, x17, 20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x19, x17, 39
fence.i
fsgnjx.s f14, f16, f18
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x18, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x15, -907
froundnx.d f17, f16, rup
csrrs x15, fflags, x0
fmadd.d f14, f16, f16, f14, rup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x17
bclr x18, x17, x13
fcvt.wu.d x17, f16, dyn
csrrs x18, fflags, x0
fsgnjn.d f14, f18, f18
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 29
fence i, i
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x18
sh2add.uw x15, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f16, f20, f16, f20, dyn
csrrs x19, fflags, x0
li x8, 2415919038
amomin.d.aqrl x13, x18, (x8)
sh3add.uw x20, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6305626840836655353 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1536658990033773816 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
bext x18, x16, x13
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x17
remuw x19, x20, x15
srliw x14, x20, 18
sll x13, x16, x19
fadd.d f16, f17, f16, dyn
csrrs x19, fflags, x0
sltu x20, x15, x14
li x8, 2415919070
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x16, (x8)
csrrci x14, mtval, 9
fminm.s f16, f16, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x16
fence.i
li x12, 2415919043
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x14, (x12)
fcvt.s.l f15, x20, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x13, 8
addw x20, x17, x18
fsgnjn.d f14, f17, f18
csrrs x20, fflags, x0
srliw x17, x16, 9
fence.i
c.addiw x16, 21
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 1.75
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x16
sllw x19, x16, x16
fsub.d f16, f20, f20, dyn
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.andi x14, -3
divw x13, x16, x17
fence.tso
fadd.s f18, f19, f14, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f20, f14, dyn
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x17
remu x17, x20, x14
c.slli x20, 62
li x10, 2415919051
lbu x13, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 11(x9)
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x20, (x11)
fsgnjx.d f16, f16, f16
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1242976892 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1980875471 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh1add x18, x19, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, dyn
csrrs x18, fflags, x0
fcvt.w.d x14, f18, rmm
csrrs x17, fflags, x0
c.addw x14, x13
li x10, 2415919048
amoswap.w.aq x18, x19, (x10)
sltu x16, x15, x16
li x12, 2415919042
fsw f16, 8(x12)
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x15, x17
slli x16, x13, 4
fleq.d x16, f16, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x13, x13
fsqrt.d f20, f20, rup
csrrs x13, fflags, x0
min x16, x16, x14
c.addi x18, 29
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x15
fround.d f18, f20, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f18, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x20, x19, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -1279
li x10, 2415919061
lh x15, 3(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 15(x8)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 12(x11)
csrrs x20, fflags, x0
sh2add x19, x19, x19
clzw x20, x19
c.addi16sp sp, 16
fnmadd.d f13, f13, f13, f13, dyn
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x14, x18
add x15, x20, x14
rem x20, x16, x15
fcvtmod.w.d x13, f15, rtz
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x17
fmul.s f20, f13, f19, dyn
csrrs x15, fflags, x0
c.and x14, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 2(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 11(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srl x14, x18, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x19
li x9, 2415919057
amoswap.w.aq x15, x16, (x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x17, fflags, x0
c.srli x13, 20
fmsub.d f19, f20, f17, f19, rne
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 30
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x19, fflags, x0
binv x18, x20, x19
zext.h x17, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 877
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 496765450 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2011579628 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
maxu x13, x19, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x19, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 17
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
xor x16, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, min
csrrs x15, fflags, x0
c.sub x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x16, (x12)
fclass.d x19, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x20, f20, f14
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x14, x19, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
remw x16, x16, x16
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f13, f17, f17, f19, rne
csrrs x15, fflags, x0
fcvt.w.s x13, f20, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f13, f15, f17
csrrs x17, fflags, x0
froundnx.d f18, f15, rtz
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add.uw x13, x20, x16
li x10, 2415919037
c.sw x13, 0(x10)
fmul.d f14, f20, f20, rmm
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x20, x14
fnmadd.s f14, f14, f13, f13, rne
csrrs x17, fflags, x0
li x2, 2415919057
c.swsp x18, 12(sp)
li x8, 2415919066
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x20, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 21
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x16
sh1add x17, x13, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1976
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x20, x20
fclass.d x19, f20
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f19, x19, rtz
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 13(x11)
fmaxm.d f19, f15, f13
csrrs x18, fflags, x0
fminm.s f16, f18, f19
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 54
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x16, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x18
fnmsub.s f14, f14, f17, f16, rne
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x11)
csrrs x16, fflags, x0
fnmsub.d f15, f15, f14, f15, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x20, (x9)
fleq.d x14, f15, f19
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
li x10, 2415919034
amomaxu.w.rl x15, x14, (x10)
fli.s f17, 0.4375
csrrs x15, fflags, x0
slli x13, x14, 53
fdiv.s f19, f13, f14, rne
csrrs x13, fflags, x0
fcvt.s.wu f18, x14, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919056
amominu.w.aq x19, x16, (x12)
slliw x16, x15, 10
c.addi16sp sp, 16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x13, (x9)
fsgnj.s f18, f20, f14
csrrs x19, fflags, x0
fnmsub.d f17, f18, f15, f16, rtz
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x15, 10
fli.d f17, 65536.0
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x15, 598
maxu x18, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 1450
fleq.d x18, f13, f17
csrrs x18, fflags, x0
sh1add x19, x19, x16
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919053
amoor.w.aqrl x15, x16, (x11)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 2(x10)
sext.b x15, x20
fmax.s f13, f16, f16
csrrs x13, fflags, x0
fcvt.l.s x15, f13, dyn
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x18
fsgnjx.d f16, f17, f19
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rmm
csrrs x18, fflags, x0
csrrci x13, fflags, 8
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x15, (x9)
li x8, 2415919038
amoadd.d.rl x19, x14, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 16
maxu x19, x16, x20
andi x18, x17, -475
fmv.x.w x15, f18
csrrs x20, fflags, x0
remuw x14, x18, x14
xor x14, x13, x20
fence.tso
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f15, f13, f17
csrrs x16, fflags, x0
fdiv.s f19, f13, f13, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x17, x15, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 4(x11)
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 36
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x20, x14
binvi x13, x19, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x15, x13, 789
fmax.s f18, f18, f19
csrrs x17, fflags, x0
fsgnjn.d f20, f19, f15
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 18
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x18
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 2(x12)
csrrs x20, fflags, x0
ctzw x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 41
fence.tso
li x10, 2415919044
sb x20, 6(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x15, f13, dyn
csrrs x13, fflags, x0
remuw x20, x15, x17
fence.i
li x11, 2415919056
lbu x14, 7(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x13, (x12)
fminm.d f13, f19, f19
csrrs x15, fflags, x0
divuw x20, x14, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x13, (x9)
li x12, 2415919043
amoand.d.aqrl x14, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919036
amominu.w.aq x18, x16, (x12)
fleq.d x16, f18, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x11)
addiw x15, x20, 705
fence.tso
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
sext.h x16, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x13
li x12, 2415919033
sw x17, 7(x12)
divu x13, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x15, 35
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919043
c.sw x13, 4(x10)
minu x20, x18, x15
srli x20, x15, 37
li x9, 2415919033
sh x13, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919034
lw x13, 14(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 0
li x11, 2415919064
amoswap.w.aq x13, x15, (x11)
slt x14, x13, x18
bclri x20, x17, 43
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -19
fmadd.s f17, f19, f19, f20, rdn
csrrs x14, fflags, x0
li x18, 1074478028
csrrc x17, dcsr, x18
cpop x13, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 51
c.srli x15, 43
fence.i
fli.d f20, 4.0
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x18, fflags, x0
c.add x13, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -1867
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 9(x12)
csrrs x15, fflags, x0
li x9, 2415919053
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x19, -3
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
fdiv.d f15, f18, f18, rmm
csrrs x13, fflags, x0
sh1add x18, x13, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
fdiv.s f16, f20, f13, dyn
csrrs x14, fflags, x0
fence.tso
remw x20, x20, x15
c.addiw x16, 7
fmv.d.x f13, x19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
clzw x18, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x19, x18
divu x14, x19, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x17
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
fli.s f13, 0.4375
csrrs x18, fflags, x0
fsgnj.d f19, f14, f19
csrrs x13, fflags, x0
zext.h x19, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x19
fmadd.s f13, f20, f20, f20, dyn
csrrs x16, fflags, x0
fsgnjx.s f15, f15, f15
csrrs x20, fflags, x0
li x12, 2415919045
c.ld x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f15, f16, f18, dyn
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x13, x13, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
ori x15, x17, 1712
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x8)
c.srli x14, 46
slliw x13, x16, 26
srl x20, x16, x19
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x11)
add.uw x20, x17, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 23
minu x19, x15, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rdn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
sltu x16, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x16
slliw x14, x15, 27
fsqrt.d f19, f16, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x18, -28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f15, f18, f19
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x17, x18
flt.d x14, f13, f18
csrrs x19, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 5(x12)
csrrs x20, fflags, x0
subw x13, x20, x16
li x12, 2415919068
ld x17, 6(x12)
c.add x17, x19
li x2, 2415919072
c.sdsp x17, 0(sp)
c.xor x14, x13
flt.d x14, f14, f14
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x14, x13
fmin.d f16, f18, f17
csrrs x13, fflags, x0
li x9, 2415919051
lb x20, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 17
fmul.s f15, f13, f16, rne
csrrs x15, fflags, x0
fli.s f19, 2.0
csrrs x18, fflags, x0
or x18, x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x13
fmul.d f19, f14, f14, rup
csrrs x18, fflags, x0
lui x17, 0
c.nop
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 10(x8)
csrrs x19, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919041
sd x18, 2(x8)
c.lui x19, 0x2
bexti x20, x13, 60
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x13, fflags, x0
fmaxm.d f20, f15, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rmm
csrrs x14, fflags, x0
li x9, 2415919043
fsw f13, 15(x9)
csrrs x14, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli.uw x19, x20, 6
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fleq.d x17, f17, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x18
fence.i
fmsub.d f14, f18, f18, f19, dyn
csrrs x13, fflags, x0
fli.s f16, 0.5
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0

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