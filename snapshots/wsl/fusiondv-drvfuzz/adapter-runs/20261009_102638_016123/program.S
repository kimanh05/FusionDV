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
li x13, 0xfc9c5161dd98a3cf
li x14, 0x9fcb23583982222a
li x15, 0xffaf16745fec8bf2
li x16, 0x9b174ae72be76cdd
li x17, 0x59ab19a202660e21
li x18, 0x2ba73dd563e7c4b2
li x19, 0x3b91ba9081081fb3
li x20, 0xcc6673057c8c3e5f
li x8, 0x11a99376ef031f5e
fmv.d.x f13, x8
li x8, 0x45efa9b379d8a246
fmv.d.x f14, x8
li x8, 0xa295d1a3ea49740b
fmv.d.x f15, x8
li x8, 0xfd410945aa0447d9
fmv.d.x f16, x8
li x8, 0xa95f73c3d59d6d4c
fmv.d.x f17, x8
li x8, 0xc4801700cd761f77
fmv.d.x f18, x8
li x8, 0x9134831638cf496
fmv.d.x f19, x8
li x8, 0xa49870058c928c96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd3b86d4a3c820a98
sd x10, 0(x9)
li x10, 0x204f92b24cb6c9ed
sd x10, 8(x9)
li x10, 0xa5c84d08e534dc56
sd x10, 16(x9)
li x10, 0x9a0236e23962bf77
sd x10, 24(x9)
li x10, 0x988ee8dfb3d06d71
sd x10, 32(x9)
li x10, 0x7e0d9bdd9fe5dbe6
sd x10, 40(x9)
li x10, 0xb109f8cc7af18005
sd x10, 48(x9)
li x10, 0x46e01ddf9e750114
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919068
lhu x17, 13(x12)
li x11, 2415919059
fld f13, 6(x11)
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x10)
clzw x15, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 59
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f17, x19, rtz
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x19, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2056727415302963269 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9125073611822771590 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x14, (x9)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x18
fcvt.lu.s x14, f18, rdn
csrrs x15, fflags, x0
c.nop
li x2, 2415919051
c.swsp x19, 0(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
fcvt.s.l f19, x14, rne
csrrs x18, fflags, x0
fmsub.d f13, f13, f20, f14, dyn
csrrs x20, fflags, x0
c.ebreak
li x9, 2415919072
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 8(x10)
c.li x17, 6
fle.d x15, f20, f14
csrrs x15, fflags, x0
fmv.x.d x20, f19
csrrs x19, fflags, x0
fmaxm.s f20, f13, f15
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x10)
xori x15, x18, 1410
fsgnjx.d f18, f20, f14
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -2014
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x18, x18, 1974
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 15(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 481
li x11, 2415919060
c.ld x13, 8(x11)
li x11, 2415919066
lw x19, 13(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rmm
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x15, -655
li x13, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x13, fcsr, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x14
c.add x13, x13
fsgnj.s f16, f14, f14
csrrs x19, fflags, x0
fadd.d f18, f20, f20, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x14, x15, x16
fcvt.d.s f18, f20
csrrs x19, fflags, x0
sllw x20, x17, x14
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 2(x9)
sllw x13, x14, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x18, x16, (x10)
fcvt.l.d x14, f16, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919064
amoadd.w.aqrl x15, x16, (x11)
orc.b x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fltq.d x14, f16, f17
csrrs x14, fflags, x0
fcvt.d.w f20, x18
csrrs x13, fflags, x0
li x11, 2415919038
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x11)
fence.tso
li x8, 2415919071
c.ld x15, 0(x8)
or x17, x20, x20
remu x16, x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x17
csrrci x16, dscratch1, 11
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x13, (x8)
sext.h x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x18
fcvt.d.lu f18, x16, rmm
csrrs x18, fflags, x0
fcvt.wu.s x19, f14, rmm
csrrs x16, fflags, x0
fli.s f15, 0.4375
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rtz
csrrs x18, fflags, x0
srlw x19, x20, x14
csrrwi x17, dpc, 13
fround.d f14, f17, rmm
csrrs x18, fflags, x0
minu x13, x16, x18
sub x15, x18, x15
xori x14, x15, 1564
zext.h x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x12)
li x8, 2415919040
amoxor.d x13, x20, (x8)
fleq.d x15, f18, f18
csrrs x17, fflags, x0
li x9, 2415919034
amoswap.w.aqrl x20, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x20, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x19
c.slli x16, 44
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
slli x15, x14, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x15, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x13, 44
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x17
fle.s x15, f20, f13
csrrs x16, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 11(x11)
max x14, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x14
li x8, 2415919052
amoxor.d x14, x18, (x8)
li x12, 2415919034
flw f19, 12(x12)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f20, f17, f15, rdn
csrrs x20, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x19, x20, -566
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3347973512 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2084560778 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x20, (x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 47
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x19, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x16, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 30
li x19, -1 # SDModel boundary_value: integer boundary operand
max x13, x19, x18
fence.i
fltq.s x19, f20, f16
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fminm.s f15, f18, f14
csrrs x18, fflags, x0
fdiv.s f14, f16, f15, rup
csrrs x13, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 282
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 21
slt x19, x20, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x20, x16
c.and x15, x14
li x16, 537685401208338417
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch1, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x17, f17, f17
csrrs x14, fflags, x0
fminm.s f13, f16, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.s x20, f20, dyn
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x13, fflags, x0
fsub.s f13, f19, f18, rne
csrrs x14, fflags, x0
li x8, 2415919034
c.sw x13, 8(x8)
li x9, 2415919040
lw x15, 6(x9)
fleq.d x19, f18, f18
csrrs x17, fflags, x0
c.mv x15, x14
c.li x20, 30
li x12, 2415919065
lhu x15, 7(x12)
fsgnjn.s f19, f18, f19
csrrs x16, fflags, x0
fmaxm.s f20, f19, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f20, f17, f20
csrrs x13, fflags, x0
li x8, 2415919056
lb x17, 12(x8)
sh2add.uw x16, x17, x15
fmaxm.d f15, f17, f15
csrrs x20, fflags, x0
c.lui x13, 0x1b
slti x17, x17, -1984
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919048
amomaxu.d x19, x13, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x14, x14
li x11, 2415919060
amoand.w.aqrl x16, x13, (x11)
li x11, 2415919063
fld f18, 8(x11)
csrrs x18, fflags, x0
c.ebreak
fence.i
sh2add x14, x18, x20
li x10, 2415919045
amoxor.w.aq x18, x19, (x10)
li x12, 2415919065
amomaxu.w.rl x19, x14, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x17, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
fsgnjx.s f17, f15, f17
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rtz
csrrs x14, fflags, x0
sltu x15, x20, x13
fmv.x.w x15, f13
csrrs x15, fflags, x0
binv x18, x20, x18
li x9, 2415919035
sb x13, 10(x9)
li x11, 2415919069
amoand.w.aq x14, x13, (x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x16, (x10)
remw x19, x18, x18
fnmsub.d f14, f19, f14, f16, dyn
csrrs x19, fflags, x0
c.addiw x14, -9
li x9, 2415919061
c.sw x14, 16(x9)
fmaxm.s f14, f13, f15
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x20, x14, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
minu x20, x13, x14
fsqrt.s f14, f17, rmm
csrrs x18, fflags, x0
fmax.s f13, f19, f17
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rtz
csrrs x19, fflags, x0
and x20, x18, x17
c.add x18, x20
srl x17, x16, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x14
slli x18, x14, 29
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x15
fsgnjx.d f18, f15, f15
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x9)
fli.s f17, 128.0
csrrs x17, fflags, x0
li x8, 2415919054
amomaxu.w.rl x15, x17, (x8)
min x16, x20, x18
fcvt.d.wu f16, x19
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, 30
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x18, 328
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8377795706948365135 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7386134404535692333 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x17
li x12, 2415919039
lw x20, 7(x12)
fleq.d x15, f19, f18
csrrs x15, fflags, x0
fmsub.s f20, f19, f18, f15, rmm
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x17, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x14, (x10)
srai x18, x16, 25
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 500390012 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 667163850 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.d x18, f17, rup
csrrs x13, fflags, x0
bext x16, x19, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 15(x10)
csrrs x19, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 14(x10)
li x10, 2415919063
amoswap.d.aq x19, x15, (x10)
binvi x14, x13, 3
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 6(x8)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x9)
csrrwi x17, fcsr, 16
fence.i
fence.i
li x2, 2415919049
c.sdsp x15, 8(sp)
fli.d f18, 0.25
csrrs x19, fflags, x0
fltq.s x13, f15, f16
csrrs x14, fflags, x0
fmaxm.d f17, f17, f15
csrrs x15, fflags, x0
fadd.d f16, f13, f18, rmm
csrrs x19, fflags, x0
slli.uw x14, x14, 19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919061
c.sw x15, 0(x9)
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 11(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
slli.uw x20, x20, 32
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x19, x20
slt x15, x17, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bext x20, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x14, x19, 1992
fnmsub.d f19, f19, f13, f14, rne
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x17
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 15(x11)
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, dyn
csrrs x16, fflags, x0
c.add x13, x20
slt x18, x13, x18
li x8, 2415919067
amoadd.w.aqrl x18, x18, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x13, x18
bext x16, x16, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x18
mulhu x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
fcvt.s.l f17, x18, dyn
csrrs x20, fflags, x0
fmadd.s f20, f18, f17, f19, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 33
li x8, 2415919032
amoor.w.aq x15, x16, (x8)
or x19, x18, x13
fence.i
fmin.d f20, f13, f15
csrrs x18, fflags, x0
fsqrt.s f19, f18, rup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x8)
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fcvt.wu.s x18, f19, dyn
csrrs x19, fflags, x0
lui x14, 131072
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 13(x11)
csrrs x13, fflags, x0
fsgnj.d f14, f13, f19
csrrs x20, fflags, x0
sh1add.uw x20, x20, x17
sh2add.uw x20, x17, x18
bexti x19, x13, 22
li x2, 2415919051
c.lwsp x20, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -26
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x13, x20
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 11(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x9, 2415919045
sd x17, 8(x9)
slt x13, x15, x19
bset x20, x14, x19
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.slli x19, 35
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x19
csrrwi x14, dscratch0, 31
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x19, x15, -647
li x10, 2415919038
amomax.d x13, x15, (x10)
fle.d x13, f18, f17
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x14, f19, f13
csrrs x20, fflags, x0
remw x19, x16, x19
li x12, 2415919059
amomaxu.d.aq x17, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x15, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x16
fcvt.s.lu f15, x20, dyn
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x20, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x19, 26
li x11, 2415919053
amominu.d.aq x20, x14, (x11)
fmv.x.d x16, f14
csrrs x16, fflags, x0
divuw x19, x17, x14
fcvt.l.d x17, f14, rne
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x15, x16, (x8)
fmul.d f19, f15, f19, rdn
csrrs x17, fflags, x0
fltq.d x20, f16, f18
csrrs x20, fflags, x0
fmaxm.d f16, f15, f17
csrrs x14, fflags, x0
c.addi x17, 2
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x19
fmaxm.d f14, f14, f18
csrrs x17, fflags, x0
remuw x14, x13, x13
li x8, 2415919047
amomin.w.aqrl x16, x18, (x8)
fsgnjx.s f13, f17, f14
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 0
fcvt.s.d f16, f18, rmm
csrrs x13, fflags, x0
c.or x15, x13
maxu x20, x14, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
addi x14, x20, -1276
fsgnjn.s f20, f17, f20
csrrs x13, fflags, x0
bext x15, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x17, x15, x19
li x11, 2415919068
amoadd.w.aq x14, x20, (x11)
fli.s f19, 0x1.0p-3
csrrs x16, fflags, x0
fcvt.w.d x19, f15, rtz
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, -594
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 16(x9)
fcvt.d.w f16, x14
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rne
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x16
c.add x16, x18
addiw x15, x16, -812
fcvt.l.d x17, f20, rne
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x13
c.subw x13, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x9)
fence i, or
fcvt.d.wu f18, x13
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x13, fflags, x0
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x18
fdiv.s f15, f19, f19, rup
csrrs x18, fflags, x0
bclr x14, x13, x15
div x13, x15, x17
c.addw x14, x15
c.and x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x16, x17
froundnx.d f20, f18, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x16, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x20, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 0(x10)
csrrs x18, fflags, x0
ctz x15, x19
li x10, 2415919067
amominu.d.aqrl x13, x19, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x13, (x9)
fcvt.lu.s x18, f13, rup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
andi x16, x13, -1245
fcvt.l.d x20, f15, rne
csrrs x16, fflags, x0
c.lui x19, 0x1
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x20, (x10)
li x9, 2415919034
lbu x14, 13(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x18, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x13
slt x16, x19, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
sraiw x19, x20, 13
li x2, 2415919038
c.lwsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x13, x17, 13
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x15, fflags, x0
fli.d f18, inf
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x18, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x20
fli.s f16, 0.375
csrrs x15, fflags, x0
clzw x20, x13
c.ebreak
fminm.s f18, f15, f20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919054
amoand.d.aq x17, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x18, f19, dyn
csrrs x13, fflags, x0
divw x13, x17, x16
fadd.s f20, f14, f14, dyn
csrrs x14, fflags, x0
fltq.d x15, f16, f13
csrrs x15, fflags, x0
fsgnj.d f13, f19, f14
csrrs x17, fflags, x0
fleq.s x20, f17, f15
csrrs x13, fflags, x0
fcvt.w.s x16, f20, rne
csrrs x16, fflags, x0
li x12, 2415919040
amomin.d.aq x15, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x16, f16, rdn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x18, x13
li x12, 2415919053
amoxor.w x16, x19, (x12)
li x11, 2415919032
amominu.w.aq x17, x17, (x11)
andi x15, x16, 1304
add x15, x17, x19
c.srai x14, 35
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 8(x12)
li x8, 2415919057
fsd f18, 8(x8)
csrrs x19, fflags, x0
li x12, 2415919049
li x16, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x17, (x12)
fence.i
addiw x17, x17, 312
fclass.d x15, f15
csrrs x15, fflags, x0
bseti x14, x15, 44
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f16, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x13, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -487
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add x13, x13, x19
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 12(x11)
csrrs x16, fflags, x0
mulh x16, x14, x15
li x2, 2415919042
c.lwsp x16, 12(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x18, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x20, (x10)
bset x19, x16, x18
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 5(x9)
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x14, x19, -698
fmsub.s f15, f13, f18, f19, rup
csrrs x18, fflags, x0
fsgnj.s f19, f14, f13
csrrs x13, fflags, x0
fmax.d f18, f13, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x19, x18, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
fli.d f17, 0.3125
csrrs x16, fflags, x0
fli.d f14, 128.0
csrrs x14, fflags, x0
c.addi16sp sp, 16
fsgnj.s f17, f14, f14
csrrs x16, fflags, x0
fcvt.d.w f18, x16
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
min x17, x13, x17
c.mv x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
bexti x16, x16, 22
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x20, 43
ctzw x15, x13
fround.d f15, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919057
amoxor.d.aqrl x14, x19, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bext x15, x14, x15
srlw x14, x14, x19
divw x20, x16, x17
fcvt.s.w f19, x15, dyn
csrrs x17, fflags, x0
fmsub.s f18, f15, f19, f18, rtz
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x15, (x12)
flt.s x20, f20, f20
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x15
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x14
fnmsub.d f18, f19, f14, f13, rmm
csrrs x15, fflags, x0
fsgnjx.s f13, f20, f15
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rtz
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x20, x15
csrrci x20, mtval, 15
divw x16, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x18, f18, dyn
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x19
fnmadd.d f14, f19, f14, f14, dyn
csrrs x17, fflags, x0
fli.d f20, nan
csrrs x20, fflags, x0
feq.d x15, f16, f14
csrrs x17, fflags, x0
li x12, 2415919046
amomin.w x15, x18, (x12)
fnmsub.d f17, f16, f15, f16, rmm
csrrs x14, fflags, x0
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x15, -2033
li x12, 2415919063
fsd f14, 11(x12)
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x20, (x10)
xori x19, x20, 1150
sext.h x16, x18
mulh x13, x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
mulhsu x17, x14, x17
fcvt.lu.d x16, f17, rup
csrrs x20, fflags, x0
li x9, 2415919067
lh x20, 9(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fltq.s x19, f18, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919040
c.sd x13, 16(x12)
or x13, x15, x13
sh3add.uw x13, x14, x15
li x8, 2415919054
amoor.d.aq x20, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x20, x17
c.add x18, x20
fence ir, w
feq.s x15, f16, f18
csrrs x16, fflags, x0
fclass.s x13, f14
csrrs x19, fflags, x0
fcvt.d.s f15, f13
csrrs x14, fflags, x0
srai x18, x15, 55
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x18, x16, x19
fmax.d f15, f17, f18
csrrs x16, fflags, x0
froundnx.s f20, f19, rtz
csrrs x14, fflags, x0
flt.d x13, f14, f13
csrrs x19, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 10(x9)
li x11, 2415919057
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x15, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x20, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1706
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x19, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x14, x19, 13
sext.h x14, x14
fmaxm.s f17, f17, f15
csrrs x17, fflags, x0
fmadd.d f19, f15, f15, f13, rdn
csrrs x16, fflags, x0
ori x15, x15, 1368
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -1786
fminm.d f17, f14, f13
csrrs x13, fflags, x0
c.addw x14, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x15, -1249
slt x14, x16, x13
fsgnjx.d f20, f13, f13
csrrs x17, fflags, x0
divuw x18, x19, x16
fltq.s x18, f19, f15
csrrs x20, fflags, x0
fltq.s x20, f18, f17
csrrs x14, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919046
c.ld x13, 8(x8)
fdiv.d f17, f14, f16, rup
csrrs x19, fflags, x0
sltu x16, x13, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 10
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
fence.i
fltq.s x14, f15, f17
csrrs x17, fflags, x0
li x11, 2415919065
c.lw x13, 16(x11)
fsgnjx.d f15, f16, f13
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x10)
c.nop
fcvt.s.w f13, x17, rmm
csrrs x14, fflags, x0
fmv.d.x f17, x18
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
bset x17, x13, x13
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x14, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, rne
csrrs x19, fflags, x0
fclass.s x17, f20
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x19
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x9)
or x15, x16, x17
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x14, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f15, f14, dyn
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x16
c.addw x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x14
fence.i
fmsub.s f14, f20, f19, f17, rtz
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 493
fmul.d f13, f14, f15, rne
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 1944
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x15, 0xffff9
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
and x16, x14, x20
li x2, 2415919060
c.sdsp x18, 0(sp)
addw x13, x16, x18
fmadd.s f20, f13, f19, f14, dyn
csrrs x19, fflags, x0
fmul.s f16, f20, f20, rdn
csrrs x13, fflags, x0
li x10, 2415919056
sh x14, 3(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x20, x18
fnmadd.s f13, f19, f15, f17, rne
csrrs x18, fflags, x0
fmv.w.x f16, x20
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 9
li x11, 2415919065
c.lw x13, 0(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x19, f19
csrrs x16, fflags, x0
c.li x16, 14
orc.b x17, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x19, x14, x17
li x10, 2415919068
amoadd.w x13, x18, (x10)
c.and x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x13
sh3add.uw x17, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x15, x20, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fminm.d f20, f15, f17
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 15(x10)
fsgnj.d f18, f16, f20
csrrs x20, fflags, x0
li x9, 2415919056
amoadd.w x16, x14, (x9)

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