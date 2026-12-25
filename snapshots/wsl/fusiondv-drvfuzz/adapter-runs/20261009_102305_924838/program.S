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
li x13, 0xf64efd942f3f73e4
li x14, 0x69ee12768502ec17
li x15, 0x8762b3a0b5e92777
li x16, 0x6aa550df718b1db1
li x17, 0x19ea398d0f16dd47
li x18, 0xbd112a55143c8d64
li x19, 0xfe5bcfb2710f0322
li x20, 0x1f90f24d480608cb
li x8, 0x44bede8290cf69be
fmv.d.x f13, x8
li x8, 0xf26d802e85378367
fmv.d.x f14, x8
li x8, 0xa59835029ff32e7e
fmv.d.x f15, x8
li x8, 0xd2f8f5cea20c61da
fmv.d.x f16, x8
li x8, 0xbf89ecc9f5672101
fmv.d.x f17, x8
li x8, 0xe196de6862c20574
fmv.d.x f18, x8
li x8, 0x654e65a3fea0278d
fmv.d.x f19, x8
li x8, 0x3b6a03d9fb5969ea
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe019764fb5e73189
sd x10, 0(x9)
li x10, 0xf9b6f1b5283f00ea
sd x10, 8(x9)
li x10, 0xf7887d1e7eaee8fd
sd x10, 16(x9)
li x10, 0x60d990ef8b58cb43
sd x10, 24(x9)
li x10, 0x3ca25c87f04e28c8
sd x10, 32(x9)
li x10, 0x8eb1f01eca69953f
sd x10, 40(x9)
li x10, 0xd9ae0ef9c047c42d
sd x10, 48(x9)
li x10, 0x2ecafd29b78046a6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x17, x17, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x13
li x10, 2415919035
flw f13, 0(x10)
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x19, x19, x15
li x9, 2415919065
sw x14, 11(x9)
li x2, 2415919068
c.lwsp x17, 4(sp)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x13, 12
li x12, 2415919038
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x19, (x12)
srliw x17, x18, 23
fmul.s f13, f13, f20, rtz
csrrs x20, fflags, x0
slli.uw x17, x16, 37
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rmm
csrrs x16, fflags, x0
li x10, 2415919039
amoadd.w.aq x20, x20, (x10)
li x8, 2415919055
sw x15, 10(x8)
divw x15, x16, x19
li x14, 1107401676
csrrc x16, dcsr, x14
fltq.s x17, f20, f15
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 10
fsub.s f20, f19, f14, dyn
csrrs x14, fflags, x0
fminm.s f18, f17, f14
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x20, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
remu x17, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x18, x14, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x18, x16
li x11, 2415919034
amomin.w x20, x14, (x11)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x19, (x10)
li x12, 2415919060
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x13, (x12)
c.and x15, x13
c.addw x14, x15
or x17, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4362911187693378261 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 5348398166472892712 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919040
c.sd x14, 16(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1063050599402014692 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 325413857631524969 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x17, x19
li x11, 2415919064
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x16, (x11)
zext.h x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f16, f18, f17, f13, rdn
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x16, x15
fltq.s x19, f17, f19
csrrs x19, fflags, x0
fsgnj.d f13, f15, f17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f18, f16, rtz
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 1(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x19, f16, f19
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
li x9, 2415919056
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x20, 1305
fminm.s f13, f16, f15
csrrs x14, fflags, x0
li x11, 2415919032
amoand.d.aq x14, x15, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x14, x18
li x12, 2415919047
c.lw x14, 4(x12)
xori x15, x15, 1096
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 11
lui x19, 352256
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 0
fcvt.wu.s x16, f13, rmm
csrrs x20, fflags, x0
fsqrt.s f13, f19, rup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x18
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 2(x9)
csrrs x14, fflags, x0
orc.b x18, x19
fnmadd.s f19, f19, f20, f19, rmm
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x14
fmsub.d f18, f19, f17, f17, dyn
csrrs x20, fflags, x0
sh1add x20, x13, x19
c.srli x14, 20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
bseti x14, x18, 16
fmaxm.d f17, f17, f16
csrrs x14, fflags, x0
bexti x13, x15, 45
fsgnjn.d f19, f13, f20
csrrs x17, fflags, x0
slliw x18, x15, 0
fsgnjn.d f16, f19, f17
csrrs x13, fflags, x0
fminm.s f13, f13, f15
csrrs x16, fflags, x0
fdiv.s f13, f16, f13, rup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x14, x15
fcvt.s.d f19, f19, dyn
csrrs x13, fflags, x0
sraw x16, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
c.slli x15, 58
fcvt.s.lu f18, x16, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f16, f15, f15, f13, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x19, f15, f13
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x20, x20, x19
fcvt.lu.d x16, f16, dyn
csrrs x13, fflags, x0
fcvt.w.d x18, f13, rmm
csrrs x20, fflags, x0
xori x16, x19, -1093
fclass.s x18, f13
csrrs x18, fflags, x0
fmsub.s f19, f14, f16, f16, rup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x20
clz x15, x17
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x17
fence.tso
sh3add.uw x13, x17, x18
li x8, 2415919072
c.lw x14, 0(x8)
fmaxm.s f17, f19, f18
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
li x10, 2415919068
amominu.d.rl x13, x13, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x15, -1018
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 4(x10)
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x17
sext.h x16, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x19
c.sub x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x15, 12
fsgnjx.s f19, f18, f20
csrrs x13, fflags, x0
c.li x17, -9
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x13, -1803
zext.h x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x18
mulhsu x17, x13, x19
fcvt.s.d f20, f15, dyn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x13, x15
c.xor x13, x15
c.ebreak
li x11, 2415919063
amominu.w.rl x19, x19, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x19, x13
csrrci x20, mtval2, 10
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x14
csrrwi x17, cycle, 9
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919051
c.lw x15, 16(x12)
fdiv.d f17, f18, f14, rup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
srlw x16, x17, x18
c.li x16, -10
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x17, (x9)
fnmsub.d f14, f16, f18, f16, rup
csrrs x19, fflags, x0
c.lui x18, 0xd
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fmv.w.x f16, x16
csrrs x18, fflags, x0
fclass.s x19, f20
csrrs x19, fflags, x0
fmin.d f13, f17, f18
csrrs x15, fflags, x0
fcvt.d.w f17, x15
csrrs x16, fflags, x0
divuw x14, x20, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 57
li x10, 2415919072
c.lw x13, 16(x10)
ctzw x20, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -902
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.l.d x18, f15, rmm
csrrs x20, fflags, x0
mulhsu x19, x13, x15
and x17, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f18, x17
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 0(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
rem x13, x18, x13
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919040
fsd f18, 13(x10)
csrrs x19, fflags, x0
fsub.s f17, f14, f19, dyn
csrrs x14, fflags, x0
fmadd.s f16, f13, f16, f16, rmm
csrrs x19, fflags, x0
addiw x14, x16, -544
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 14(x8)
csrrs x20, fflags, x0
li x9, 2415919068
amominu.d x16, x20, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x17, fflags, x0
feq.d x19, f19, f16
csrrs x13, fflags, x0
sh3add x13, x14, x14
srl x15, x20, x15
fmax.s f15, f16, f13
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x13, (x8)
li x12, 2415919043
amomaxu.w.rl x18, x20, (x12)
remuw x20, x17, x14
div x14, x16, x15
li x15, -3096680431591705408
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, cycle, x15
fnmsub.d f15, f17, f18, f17, dyn
csrrs x15, fflags, x0
fcvt.d.wu f18, x15
csrrs x15, fflags, x0
fli.s f20, 0.5
csrrs x16, fflags, x0
li x10, 2415919070
amominu.w.aqrl x20, x13, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f17, x15
csrrs x15, fflags, x0
mulhu x13, x17, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, 870
fmin.s f18, f14, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f14, 0x1.0p-8
csrrs x18, fflags, x0
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
addi x13, x15, -297
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
remw x13, x16, x17
c.slli x17, 48
fcvt.w.s x15, f17, dyn
csrrs x13, fflags, x0
fence irw, io
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x13, x15
bexti x13, x18, 39
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x15, x19
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 9(x11)
fmsub.d f14, f16, f13, f13, rdn
csrrs x13, fflags, x0
c.mv x18, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f15, f13, f14, dyn
csrrs x17, fflags, x0
sh2add.uw x14, x18, x20
fence.i
li x10, 2415919055
c.ld x14, 8(x10)
cpop x15, x17
c.sub x15, x14
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 24
fsqrt.s f17, f18, dyn
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 62
froundnx.d f16, f18, dyn
csrrs x18, fflags, x0
li x10, 2415919064
amoadd.w x19, x16, (x10)
fence.i
fclass.d x19, f16
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.lu f14, x19, rup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x16
sext.h x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x18
mulhu x15, x14, x18
fmsub.d f18, f19, f20, f19, dyn
csrrs x15, fflags, x0
srli x18, x17, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x13, x20, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x16
slli.uw x20, x14, 54
mulw x16, x15, x18
fmv.d.x f20, x20
csrrs x19, fflags, x0
xori x16, x20, -336
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rne
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x14
min x17, x13, x13
li x15, 1
csrrw x19, frm, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 13(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x14
feq.d x13, f13, f18
csrrs x17, fflags, x0
fnmadd.d f19, f19, f19, f19, rdn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x17, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x17, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x20, x13, x16
slli.uw x14, x14, 49
or x13, x16, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x16, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x14, x19, x13
fltq.s x16, f13, f13
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x15, x16
c.ebreak
srl x14, x17, x16
fcvt.s.w f17, x18, rdn
csrrs x18, fflags, x0
fleq.s x18, f18, f19
csrrs x13, fflags, x0
c.lui x16, 0xffffb
fmaxm.d f16, f20, f14
csrrs x19, fflags, x0
fleq.d x17, f18, f14
csrrs x18, fflags, x0
fence ir, r
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f20, f13, f15, dyn
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 62
fmaxm.d f15, f18, f16
csrrs x15, fflags, x0
bseti x14, x17, 34
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032
amomin.d.rl x19, x18, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
add x13, x18, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
sraw x15, x20, x17
li x8, 2415919068
amomax.w.aqrl x17, x17, (x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
fcvt.s.w f15, x14, dyn
csrrs x14, fflags, x0
feq.d x13, f20, f20
csrrs x20, fflags, x0
li x10, 2415919057
lh x20, 11(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
fence.i
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 14(x12)
srai x19, x13, 9
li x20, 0 # SDModel boundary_value: integer boundary operand
min x16, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 26
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x16, x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x20, x19, -1765
add x20, x13, x18
li x12, 2415919072
amomax.d.aqrl x13, x19, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x20
fsub.d f20, f15, f19, rup
csrrs x13, fflags, x0
c.mv x18, x13
li x11, 2415919033
li x14, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x17, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x16, x16, -1007
li x9, 2415919056
amoswap.d x17, x17, (x9)
li x11, 2415919047
fsw f15, 7(x11)
csrrs x18, fflags, x0
srli x20, x16, 33
fence.i
orc.b x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x15
c.ebreak
c.nop
ori x18, x18, 537
fcvt.s.l f14, x14, dyn
csrrs x14, fflags, x0
clzw x16, x20
ctz x14, x13
fminm.s f13, f16, f13
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x17, x18
li x9, 2415919065
amominu.w x14, x13, (x9)
c.addi x16, -23
fence.i
bext x20, x19, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x17, 29
fence.i
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
fmax.d f13, f15, f14
csrrs x17, fflags, x0
fltq.s x18, f17, f15
csrrs x14, fflags, x0
or x20, x17, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x14, (x8)
fsqrt.d f19, f16, dyn
csrrs x14, fflags, x0
sll x19, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -736
andi x16, x18, -424
subw x16, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 4(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x18, x20, 109
fsgnj.d f18, f18, f14
csrrs x19, fflags, x0
fcvt.w.s x13, f15, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
minu x16, x17, x15
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x8, 2415919057
amomax.w x19, x17, (x8)
li x11, 2415919065
sw x13, 9(x11)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
slliw x20, x18, 1
fmv.x.d x17, f14
csrrs x16, fflags, x0
fence.i
li x17, 5022743859118800784
csrrw x18, dscratch1, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x14, x16
c.xor x14, x14
clzw x20, x19
fence orw, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f18, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x17, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x19
sext.h x19, x17
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x18
li x10, 2415919057
lw x17, 12(x10)
fleq.s x15, f20, f13
csrrs x13, fflags, x0
srlw x14, x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 11(x10)
csrrs x14, fflags, x0
c.ebreak
fmadd.d f19, f14, f16, f16, dyn
csrrs x19, fflags, x0
fli.s f14, inf
csrrs x15, fflags, x0
binv x15, x16, x19
fmax.d f14, f18, f20
csrrs x17, fflags, x0
subw x18, x20, x16
feq.d x20, f20, f15
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f13, f18, f17, f19, rne
csrrs x14, fflags, x0
bexti x20, x16, 17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 52
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x16, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x18, -646
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x15, x18
fmaxm.d f16, f14, f13
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x17, f16, rup
csrrs x15, fflags, x0
fcvt.s.lu f17, x18, dyn
csrrs x18, fflags, x0
li x12, 2415919056
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x14, (x12)
fnmsub.d f19, f17, f18, f18, rdn
csrrs x18, fflags, x0
fdiv.d f17, f19, f15, dyn
csrrs x13, fflags, x0
rem x15, x18, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x20
li x8, 2415919057
amomin.w.aq x13, x16, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x13
bseti x20, x19, 42
li x12, 2415919066
amomin.w.rl x20, x16, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
add x20, x20, x13
li x11, 2415919048
lhu x14, 1(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x18, 17
fltq.d x19, f18, f16
csrrs x14, fflags, x0
fli.s f20, 32768.0
csrrs x13, fflags, x0
ctz x13, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 14
subw x17, x16, x17
li x9, 2415919058
amoxor.w.aq x16, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x18, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x20, x20
mulhsu x18, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x14, (x8)
li x9, 2415919054
fsw f16, 6(x9)
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x15, (x12)
add x14, x16, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x17, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919060
lb x20, 11(x11)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x15, 61
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x15, x20, x19
fence.i
li x9, 2415919036
sh x18, 15(x9)
min x16, x16, x19
fmin.s f19, f13, f19
csrrs x18, fflags, x0
srli x13, x13, 5
div x19, x15, x20
c.addi16sp sp, 16
li x9, 2415919059
amomax.d.aq x15, x18, (x9)
c.subw x13, x14
fmadd.d f19, f17, f17, f15, dyn
csrrs x19, fflags, x0
addw x14, x18, x19
fmadd.s f17, f14, f14, f16, rup
csrrs x19, fflags, x0
li x8, 2415919061
lwu x20, 12(x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 4(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f16, f14, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x14, x16, 6
li x10, 2415919071
amoor.w.aq x19, x13, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x15, (x12)
fmv.d.x f18, x15
csrrs x18, fflags, x0
fltq.d x17, f18, f19
csrrs x16, fflags, x0
fcvt.s.lu f17, x18, dyn
csrrs x13, fflags, x0
c.subw x14, x15
flt.s x16, f14, f15
csrrs x14, fflags, x0
li x9, 2415919041
sb x17, 7(x9)
c.sub x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x16
fmul.d f13, f13, f14, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x17, (x8)
froundnx.s f13, f14, rdn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x17, (x12)
li x10, 2415919038
amoand.w.rl x17, x19, (x10)
fsub.d f13, f14, f19, rne
csrrs x14, fflags, x0
srli x18, x15, 42
fadd.d f19, f18, f15, rdn
csrrs x13, fflags, x0
cpop x14, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x17, fflags, x0
fleq.d x17, f17, f14
csrrs x16, fflags, x0
li x11, 2415919072
c.sw x14, 8(x11)
li x10, 2415919038
sb x20, 9(x10)
li x11, 2415919044
lb x13, 6(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 29
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x20, x19
fnmadd.d f14, f17, f13, f19, rup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x17, 36
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
cpopw x13, x17
fmv.d.x f13, x20
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 14(x12)
sltiu x15, x17, -1297
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 4
fltq.d x15, f14, f14
csrrs x17, fflags, x0
mulh x18, x13, x19
li x10, 2415919067
amoadd.d.rl x14, x20, (x10)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 5(x11)
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x20, x17, x16
fmax.d f15, f15, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919046
flw f15, 4(x10)
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x14, x16, 16
fmaxm.d f18, f15, f16
csrrs x19, fflags, x0
c.lui x13, 0xfffea
fcvt.w.s x19, f20, dyn
csrrs x15, fflags, x0
sltiu x14, x16, 1689
clz x15, x14
fminm.d f19, f20, f15
csrrs x15, fflags, x0
remuw x18, x20, x20
fmv.w.x f19, x20
csrrs x20, fflags, x0
sraw x15, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919072
lbu x15, 13(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x14, f18, rup
csrrs x20, fflags, x0
sllw x17, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x14, f13, f17
csrrs x15, fflags, x0
fleq.s x13, f13, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6958362534316443794 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x13, 22
sra x13, x19, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x16, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rup
csrrs x20, fflags, x0
bext x18, x17, x16
flt.s x16, f14, f19
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x16, (x11)
li x12, 2415919070
amomax.w.aq x18, x17, (x12)
fle.s x15, f16, f16
csrrs x19, fflags, x0
or x16, x16, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x13
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -12
li x10, 2415919049
lw x17, 7(x10)
li x12, 2415919051
sw x15, 1(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x13, x13, x14
fmaxm.s f13, f14, f19
csrrs x18, fflags, x0
li x11, 2415919045
amominu.d.aqrl x15, x16, (x11)
c.sub x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x19, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 33
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 10(x12)
li x11, 2415919054
amomax.w.aq x20, x18, (x11)
div x18, x14, x18
c.nop
bext x14, x18, x20
fle.d x19, f14, f17
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x9, 2415919056
lw x13, 12(x9)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 2(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rne
csrrs x19, fflags, x0
li x11, 2415919072
amoor.d.aqrl x13, x14, (x11)
fmv.w.x f13, x16
csrrs x13, fflags, x0
bext x19, x19, x17
fence.tso
fcvt.d.lu f19, x14, dyn
csrrs x14, fflags, x0
li x11, 2415919047
amoand.w x17, x20, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 10
fsqrt.d f16, f16, rup
csrrs x19, fflags, x0
lui x16, 876544
c.addi16sp sp, 16
c.li x14, 5
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x19
c.mv x16, x15
sh2add.uw x15, x20, x19
maxu x16, x19, x14
fmadd.d f13, f17, f17, f15, rdn
csrrs x20, fflags, x0
fmin.s f17, f18, f13
csrrs x19, fflags, x0
fnmsub.d f18, f13, f17, f16, rdn
csrrs x14, fflags, x0
fadd.s f16, f17, f13, rmm
csrrs x17, fflags, x0
fsub.d f19, f16, f13, rtz
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fcvt.s.lu f18, x20, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x14, f20, rtz
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x14, x14
li x2, 2415919034
c.swsp x17, 12(sp)
fle.d x20, f13, f17
csrrs x18, fflags, x0
sra x17, x13, x19
fence r, or
c.xor x14, x13
li x10, 2415919072
ld x14, 0(x10)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x17, f15, rne
csrrs x14, fflags, x0
li x8, 2415919034
flw f19, 13(x8)
csrrs x17, fflags, x0
fsub.d f15, f14, f18, rmm
csrrs x13, fflags, x0
slt x14, x16, x19
fround.d f16, f16, dyn
csrrs x15, fflags, x0
zext.h x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x20, x14
slt x19, x17, x20
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 8(x8)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 9(x10)
csrrs x18, fflags, x0
li x12, 2415919044
c.sd x13, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x13, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x17
flt.d x15, f20, f17
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919040
amomax.w.aq x17, x14, (x11)
mul x20, x19, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x16, x14, -265
fmaxm.d f15, f14, f14
csrrs x17, fflags, x0
flt.s x17, f19, f16
csrrs x13, fflags, x0
fcvt.s.lu f13, x20, dyn
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x15, x14
fence.tso
fcvt.s.lu f20, x19, dyn
csrrs x18, fflags, x0
c.xor x15, x15
li x8, 2415919032
amomax.w.rl x15, x18, (x8)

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