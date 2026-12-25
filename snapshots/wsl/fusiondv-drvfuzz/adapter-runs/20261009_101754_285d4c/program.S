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
li x13, 0x2ce0573f680e8941
li x14, 0x83d93a9bf6775d2f
li x15, 0x3d60892789cb764
li x16, 0xc356f6e548c69553
li x17, 0x103031d20eb2da86
li x18, 0xf057db7fde7dbf80
li x19, 0x9ee8e13535f68c8e
li x20, 0xc7a2b493a7fe3862
li x8, 0xa2c50e8731b307ab
fmv.d.x f13, x8
li x8, 0x3ff8dbe3bdc6f199
fmv.d.x f14, x8
li x8, 0x67e638fbcf6231eb
fmv.d.x f15, x8
li x8, 0x6ce443a1a1438f23
fmv.d.x f16, x8
li x8, 0xc4712dd159b0d27
fmv.d.x f17, x8
li x8, 0xc07bf7425774ec0d
fmv.d.x f18, x8
li x8, 0x80723acd4f2fa018
fmv.d.x f19, x8
li x8, 0x247148b5e8087a8b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2fd84da80b14a785
sd x10, 0(x9)
li x10, 0xee8b0f7f00671506
sd x10, 8(x9)
li x10, 0xb9eeac11b889b407
sd x10, 16(x9)
li x10, 0xd8250066f587429e
sd x10, 24(x9)
li x10, 0x5e5416b386db8ec1
sd x10, 32(x9)
li x10, 0xe60c8ae3656114fa
sd x10, 40(x9)
li x10, 0x54422fede8cb92a8
sd x10, 48(x9)
li x10, 0x240a391763c1be68
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmul.s f17, f19, f19, rdn
csrrs x13, fflags, x0
c.andi x14, -29
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x14, fflags, x0
bexti x20, x13, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x13, f17, f20
csrrs x13, fflags, x0
slli.uw x20, x19, 47
fmin.s f14, f20, f19
csrrs x16, fflags, x0
fmv.d.x f20, x17
csrrs x14, fflags, x0
binv x13, x13, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
c.nop
fmv.x.w x13, f18
csrrs x20, fflags, x0
mulw x16, x15, x17
li x11, 2415919049
amoswap.d.aqrl x19, x17, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
min x17, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x18
bclri x15, x20, 22
fence io, w
fence.i
li x11, 2415919041
fld f20, 5(x11)
csrrs x16, fflags, x0
fcvt.s.lu f17, x16, rdn
csrrs x18, fflags, x0
li x12, 2415919034
sw x20, 13(x12)
slti x16, x16, 602
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x17, x17, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x16
fltq.s x15, f14, f18
csrrs x15, fflags, x0
c.lui x17, 0xfffef
ctzw x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x18, 50
li x12, 2415919071
amominu.d.aq x16, x19, (x12)
fence.i
c.srai x15, 13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x16
li x9, 2415919050
amoswap.w.aq x16, x18, (x9)
maxu x15, x17, x18
addiw x17, x16, -923
divu x20, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
clz x15, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f20, f13, dyn
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x16, 48
fltq.d x20, f16, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 8031476838183236359
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval2, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x18, x19
fminm.s f18, f18, f20
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 56
fcvt.s.wu f13, x14, rup
csrrs x15, fflags, x0
csrrci x16, fflags, 12
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x8)
sra x17, x15, x20
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 5(x11)
li x10, 2415919045
ld x19, 7(x10)
sh3add.uw x17, x19, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x17
binv x14, x15, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
bseti x16, x13, 44
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x19, x14, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 57
fsqrt.d f13, f13, dyn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x18, x19
li x10, 2415919036
amomin.d.aqrl x19, x19, (x10)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 2415919050
lbu x13, 2(x8)
clzw x18, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x13, 46
fence.i
sh3add.uw x20, x20, x19
fmul.d f14, f14, f18, rtz
csrrs x20, fflags, x0
c.addiw x19, 16
fence or, io
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -18
fadd.s f20, f19, f15, rne
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fltq.s x16, f13, f20
csrrs x14, fflags, x0
fsgnj.s f18, f19, f19
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f19, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x16, f14, f16
csrrs x16, fflags, x0
divw x13, x13, x13
fsgnjx.d f16, f13, f20
csrrs x14, fflags, x0
li x10, 2415919052
ld x18, 16(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 58
li x12, 2415919065
amoxor.w.aqrl x14, x16, (x12)
li x9, 2415919040
lhu x16, 13(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x20, -1953
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x19, x19, 16
addw x18, x19, x13
li x9, 2415919059
amomin.d x18, x15, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x20, 807
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x14
li x19, 5653524794311269622
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x19
fleq.s x13, f19, f13
csrrs x17, fflags, x0
fnmsub.d f17, f18, f20, f14, rtz
csrrs x18, fflags, x0
fsgnjn.s f14, f18, f16
csrrs x17, fflags, x0
li x9, 2415919071
amomin.d x13, x16, (x9)
binvi x14, x17, 5
bclr x16, x14, x17
sext.h x17, x20
divu x17, x20, x18
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, -487
li x8, 2415919070
sb x16, 1(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f19, f16
csrrs x20, fflags, x0
mulhsu x14, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x13, f15, rmm
csrrs x17, fflags, x0
orc.b x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x13, x17, -943
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x18, (x9)
bexti x14, x18, 56
fmin.s f18, f14, f19
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x18, x13, 1029
li x9, 2415919046
amomin.d.aqrl x17, x13, (x9)
li x11, 2415919061
flw f19, 14(x11)
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 56
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x14, (x9)
li x12, 2415919036
lw x16, 10(x12)
c.add x19, x17
li x11, 2415919044
amomax.w.aq x17, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x19, x20
fcvt.d.w f20, x16
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x11, 2415919032
amoxor.w x18, x15, (x11)
divuw x19, x18, x15
li x12, 2415919042
amoor.w.aq x20, x20, (x12)
addw x14, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
bclri x13, x19, 50
c.addiw x13, -5
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
fmsub.s f14, f13, f13, f20, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x17, x20, x14
srlw x19, x18, x18
c.sub x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x16, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fence.i
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
srliw x20, x20, 19
fcvt.d.w f19, x15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f18, f18, f19
csrrs x20, fflags, x0
sllw x20, x17, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x14, 4969488992651109060
csrrw x15, dscratch1, x14
fcvt.lu.d x17, f14, dyn
csrrs x20, fflags, x0
li x19, 1141473352
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, dcsr, x19
fcvt.wu.d x17, f13, rmm
csrrs x20, fflags, x0
mulw x20, x13, x18
fltq.s x16, f20, f19
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x14
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x12)
fminm.d f20, f18, f17
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x14, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x13, f16, f14
csrrs x17, fflags, x0
fclass.d x13, f14
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.xor x13, x13
bext x17, x14, x14
fadd.d f20, f15, f20, rdn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x19, x17
li x2, 2415919039
c.swsp x15, 12(sp)
divu x16, x18, x14
ori x17, x14, 852
li x11, 2415919047
amoor.d.rl x17, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.and x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x14, x18
fadd.d f19, f13, f17, rne
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f14, x20, rne
csrrs x19, fflags, x0
fround.s f13, f14, rup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x14, x13, x18
fcvt.d.l f13, x13, rne
csrrs x20, fflags, x0
fnmadd.s f14, f18, f15, f15, rdn
csrrs x15, fflags, x0
sh2add.uw x13, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919051
amomax.w x14, x15, (x12)
sll x18, x14, x19
fltq.d x15, f18, f20
csrrs x17, fflags, x0
fence.i
divw x14, x18, x13
c.srai x15, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f15, f18, f15, dyn
csrrs x17, fflags, x0
minu x15, x14, x14
c.and x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 3
li x9, 2415919069
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x15, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
bset x18, x16, x13
fminm.d f13, f18, f14
csrrs x15, fflags, x0
lui x14, 487424
li x20, 1 # SDModel boundary_value: integer boundary operand
and x15, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f17, f13, f18
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x15, 20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
fmv.x.w x20, f14
csrrs x15, fflags, x0
feq.s x18, f15, f13
csrrs x19, fflags, x0
fround.s f14, f19, rdn
csrrs x15, fflags, x0
c.lui x17, 0x6
fence io, iw
li x12, 2415919072
fld f19, 6(x12)
csrrs x14, fflags, x0
sraiw x15, x14, 10
srai x15, x13, 12
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
addi x16, x20, 88
fnmadd.s f20, f16, f15, f16, rup
csrrs x18, fflags, x0
add x20, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x20, x18, x19
subw x16, x18, x17
fence.i
li x12, 2415919072
amominu.d.aqrl x15, x20, (x12)
sext.b x13, x18
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 1(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1806
bset x13, x17, x17
fround.s f18, f18, dyn
csrrs x16, fflags, x0
fclass.d x16, f17
csrrs x18, fflags, x0
fround.s f13, f16, rmm
csrrs x15, fflags, x0
sh3add x18, x17, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x14, -1757
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 9(x11)
c.nop
min x18, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x19
fcvt.wu.s x16, f17, rup
csrrs x13, fflags, x0
fcvtmod.w.d x17, f17, rtz
csrrs x19, fflags, x0
slli x15, x18, 42
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0x4
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x18
mulhsu x18, x18, x20
srliw x18, x13, 5
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x17, x17
c.nop
sh2add x14, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
slt x17, x15, x14
zext.h x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x10, 2415919048
lh x19, 15(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 0(x8)
li x8, 2415919048
lh x13, 1(x8)
slli x16, x20, 16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x16, (x9)
sext.b x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
bseti x16, x15, 5
ctz x18, x15
fminm.d f20, f16, f15
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x14, 1236
fcvt.d.l f19, x19, rmm
csrrs x17, fflags, x0
fcvt.s.d f20, f14, dyn
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
c.slli x14, 2
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x13
fence.tso
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 51
c.slli x19, 51
sll x18, x19, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x2, 2415919036
c.lwsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2748975268 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -1392
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x18, x18, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x18
li x12, 2415919060
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f20, f18, f17, rdn
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x17, (x10)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 4(x12)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x15, f15, f16
csrrs x16, fflags, x0
fli.d f15, 0.3125
csrrs x19, fflags, x0
addi x18, x20, 1919
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x13, x16, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x20, (x8)
fsgnjn.s f16, f20, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srl x17, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x13
sll x13, x18, x16
clzw x13, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x19
remw x19, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f19, f14, f15, f15, rtz
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
max x20, x16, x14
fsub.d f20, f19, f16, rtz
csrrs x20, fflags, x0
li x12, 2415919061
c.ld x15, 8(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x13, x13
li x9, 2415919067
amoand.w.aq x16, x20, (x9)
fcvt.d.lu f13, x17, dyn
csrrs x16, fflags, x0
remu x15, x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x20, 35
add x20, x17, x17
orc.b x13, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x15, (x9)
sub x20, x16, x16
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
zext.h x13, x13
fdiv.d f15, f17, f17, dyn
csrrs x13, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x20, fflags, x0
srlw x18, x19, x18
fmv.x.d x13, f20
csrrs x14, fflags, x0
remuw x18, x13, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x16, 40
li x8, 2415919051
sd x13, 3(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f14, f13, rup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x13
li x10, 2415919067
amomax.w.rl x16, x16, (x10)
fsqrt.s f13, f16, rmm
csrrs x16, fflags, x0
fadd.d f18, f19, f13, dyn
csrrs x14, fflags, x0
li x12, 2415919062
fsw f15, 9(x12)
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
li x12, 2415919045
lb x20, 8(x12)
li x9, 2415919057
amominu.w.aq x13, x20, (x9)
fcvt.d.s f19, f19
csrrs x14, fflags, x0
sltu x16, x18, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x18
fnmadd.s f19, f14, f18, f20, dyn
csrrs x19, fflags, x0
li x11, 2415919036
c.sd x13, 0(x11)
li x8, 2415919047
amomin.w.rl x18, x18, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f14, f19, f18, f16, dyn
csrrs x13, fflags, x0
fmv.x.w x18, f14
csrrs x17, fflags, x0
fmv.x.w x19, f19
csrrs x15, fflags, x0
c.lui x19, 0xb
remuw x17, x18, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 20
li x11, 2415919061
amominu.d.aqrl x18, x16, (x11)
fmaxm.d f13, f18, f19
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x19, fflags, x0
fsqrt.d f19, f16, dyn
csrrs x15, fflags, x0
c.ebreak
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x13, x13
div x17, x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x17, x18
mulw x14, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fmul.d f15, f14, f13, dyn
csrrs x20, fflags, x0
maxu x20, x20, x16
fcvt.d.lu f18, x13, dyn
csrrs x15, fflags, x0
fsgnjn.d f14, f16, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
cpop x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.s f14, f13, f16, dyn
csrrs x13, fflags, x0
fmin.s f15, f19, f20
csrrs x13, fflags, x0
li x12, 2415919072
lwu x15, 1(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x15, f13, rtz
csrrs x19, fflags, x0
li x9, 2415919048
amomax.w.aq x15, x19, (x9)
fcvt.lu.d x15, f13, rup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 27
fclass.d x15, f20
csrrs x15, fflags, x0
clz x20, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x15
lui x17, 716800
srli x13, x18, 61
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x20, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x19, f18, rdn
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x18
c.mv x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x17, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
fminm.s f19, f18, f14
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
fminm.d f13, f16, f17
csrrs x20, fflags, x0
fcvt.s.d f15, f17, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
maxu x14, x19, x15
li x8, 2415919052
amoand.d.aqrl x20, x15, (x8)
c.addi x20, 15
or x17, x19, x13
ori x16, x14, -1622
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
c.andi x13, 7
slli.uw x20, x13, 47
flt.s x13, f19, f19
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919056
fsd f17, 0(x11)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 44
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x14
fleq.d x14, f18, f13
csrrs x19, fflags, x0
li x12, 2415919054
amoadd.w.aqrl x15, x17, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rdn
csrrs x19, fflags, x0
li x8, 2415919053
amoxor.w.aq x13, x17, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
sraw x18, x14, x16
div x15, x16, x17
fltq.s x20, f17, f14
csrrs x20, fflags, x0
sh3add x15, x14, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x13
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
c.slli x14, 52
c.slli x15, 62
fsqrt.s f15, f16, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x14, (x8)
fcvt.d.s f13, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x20, x17, 1471
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fsgnjn.d f18, f15, f17
csrrs x20, fflags, x0
li x12, 2415919072
lwu x15, 15(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x20, (x8)
c.lui x16, 0x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1622
li x10, 2415919051
sd x15, 0(x10)
bset x13, x14, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x16, (x11)
fmsub.d f19, f16, f16, f19, rtz
csrrs x14, fflags, x0
fence.i
c.li x18, 9
fltq.s x19, f20, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x16
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x14, 27
fcvt.w.s x18, f17, rne
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 30
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x13, x14
fmsub.d f20, f17, f14, f14, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f19, f16, f16, rne
csrrs x15, fflags, x0
feq.d x15, f17, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
li x8, 2415919038
amomax.w.aqrl x15, x14, (x8)
c.subw x14, x13
sh2add x13, x14, x19
csrrwi x15, fflags, 4
fcvt.s.w f20, x13, rmm
csrrs x17, fflags, x0
fli.d f14, 0.375
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x8)
fnmsub.d f14, f15, f14, f20, dyn
csrrs x14, fflags, x0
bclr x14, x17, x19
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919066
amomaxu.w.aqrl x16, x19, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
c.slli x15, 27
fltq.d x16, f15, f18
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 716791944 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 738057807 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x17, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919045
c.lw x13, 16(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f19, f20, f14
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x16, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3017788283 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x14, f14, f20
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f14, f14, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x17, x14
fmadd.s f19, f14, f14, f13, rtz
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x16, -1066
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 39
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x13, x16, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 16(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x14, (x9)
li x9, 2415919067
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x14, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
fence.i
li x10, 2415919052
amomin.w.aq x18, x15, (x10)
cpop x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919063
lwu x18, 6(x10)
fmadd.d f20, f14, f15, f17, rne
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x17, x14
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2439273746930440758 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3630068318336183465 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rmm
csrrs x18, fflags, x0
cpopw x18, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 7
fcvt.s.w f18, x15, dyn
csrrs x19, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 2
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rup
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 13(x10)
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x15
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 3(x11)
li x10, 2415919035
amoxor.d.rl x17, x14, (x10)
fltq.s x19, f14, f16
csrrs x18, fflags, x0
sext.h x16, x13
fminm.s f16, f15, f13
csrrs x13, fflags, x0
sh1add.uw x13, x19, x20
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x14, 5737559693531648761
csrrw x20, mtval2, x14
or x17, x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x15, (x12)
ori x20, x18, -1036
li x8, 2415919035
amoor.w.aq x13, x15, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
sraiw x20, x16, 15
fleq.d x13, f15, f20
csrrs x20, fflags, x0
fsgnj.d f14, f15, f13
csrrs x15, fflags, x0
min x16, x20, x14
li x10, 2415919040
amomaxu.w.rl x15, x13, (x10)
fmaxm.d f16, f13, f17
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x15, 929
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x20, x14, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x17, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sraiw x19, x19, 3
li x8, 2415919051
amominu.d.aqrl x20, x20, (x8)
fence.i
li x2, 2415919051
c.swsp x17, 4(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
bext x16, x15, x16
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
zext.h x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x13, x13, x14
fsqrt.d f14, f18, rup
csrrs x18, fflags, x0
c.addiw x18, 16
li x10, 2415919063
c.ld x14, 0(x10)
mulh x18, x19, x18
fround.s f13, f15, rup
csrrs x13, fflags, x0
c.ebreak
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x13
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
li x10, 2415919059
amomin.w.rl x17, x20, (x10)
flt.d x20, f20, f20
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 10(x8)
fsqrt.s f20, f20, dyn
csrrs x13, fflags, x0
fence.i
li x9, 2415919062
sh x14, 1(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x20, (x11)
fround.s f16, f15, rdn
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x14
fclass.d x17, f13
csrrs x19, fflags, x0
fmaxm.s f18, f19, f16
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f20, f15, f16, f17, rdn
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