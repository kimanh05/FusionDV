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
li x13, 0x25f5c2e47bda54c8
li x14, 0x78a9dd5f7beeb6a7
li x15, 0x6cef471bee39ebf6
li x16, 0xe076f0520a478d01
li x17, 0xb3edecdef9e4d6a0
li x18, 0x68b322c69d1ab36c
li x19, 0xd8868399456d4f82
li x20, 0xc8d412fbf4e6b42e
li x8, 0x2e38e11ed06a9302
fmv.d.x f13, x8
li x8, 0x8277b855a2c0a016
fmv.d.x f14, x8
li x8, 0x9f36fd49d6581089
fmv.d.x f15, x8
li x8, 0xc8e2254eda11878f
fmv.d.x f16, x8
li x8, 0x9edb91255fdd1ca6
fmv.d.x f17, x8
li x8, 0xff15bf70b8527fb8
fmv.d.x f18, x8
li x8, 0x3406bce68bf720f6
fmv.d.x f19, x8
li x8, 0x62fe9afbb5c74919
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa05e658d2e028d96
sd x10, 0(x9)
li x10, 0xf99c048a1f831e2a
sd x10, 8(x9)
li x10, 0xee2b863b27337b37
sd x10, 16(x9)
li x10, 0x6da3666f4e12e1c3
sd x10, 24(x9)
li x10, 0xdb6988b8c03801a1
sd x10, 32(x9)
li x10, 0x724462ab2278e07f
sd x10, 40(x9)
li x10, 0xfbdfc90501aa885f
sd x10, 48(x9)
li x10, 0x32c2b1554ff6af28
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x14, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x19, x18
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
add x19, x14, x15
fround.d f20, f15, rdn
csrrs x18, fflags, x0
c.slli x16, 43
fmaxm.s f14, f13, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
xori x14, x15, 1138
fcvt.w.d x20, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919035
fsd f19, 15(x10)
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x19, 45
fnmadd.d f17, f20, f15, f17, rup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x15, -262
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 22
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x17, x18
sltu x16, x16, x19
li x2, 2415919042
c.swsp x19, 8(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x14, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x17, 48
sraw x20, x17, x20
sh1add.uw x14, x14, x20
ctz x17, x19
li x12, 2415919041
lhu x15, 16(x12)
li x11, 2415919040
c.sw x14, 8(x11)
fcvt.d.s f17, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x17, (x11)
fle.d x14, f20, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919056
amoadd.d x13, x16, (x10)
fsub.d f20, f15, f18, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x14
mulhu x16, x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 60
fdiv.s f18, f19, f17, rtz
csrrs x13, fflags, x0
fence.i
fcvt.lu.s x14, f16, rne
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
fmv.x.w x19, f16
csrrs x17, fflags, x0
c.xor x14, x13
li x9, 2415919049
amominu.d.rl x16, x14, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 39
mulw x15, x15, x20
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 2(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, dyn
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
fsub.d f19, f14, f15, dyn
csrrs x14, fflags, x0
fcvt.d.w f16, x20
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x13, x16, (x12)
fmv.x.w x18, f17
csrrs x19, fflags, x0
li x2, 2415919061
c.ldsp x20, 0(sp)
li x11, 2415919070
lb x13, 12(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x17, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x17, fflags, x0
fmsub.d f20, f15, f14, f13, rup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
c.and x13, x13
c.lui x13, 0xffff8
fcvt.wu.s x19, f18, rtz
csrrs x14, fflags, x0
fleq.d x17, f15, f19
csrrs x13, fflags, x0
fcvt.lu.d x13, f13, rtz
csrrs x14, fflags, x0
sraiw x13, x16, 9
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x17
fnmadd.s f16, f17, f13, f16, rne
csrrs x17, fflags, x0
fmax.s f20, f19, f19
csrrs x14, fflags, x0
fcvt.l.s x18, f14, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 590974032534718782 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1542999149176710341 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 13
fli.s f14, min
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x9, 2415919054
amomaxu.w.rl x17, x19, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x11, 2415919041
li x16, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x19, (x11)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 7(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
or x15, x17, x20
li x15, -1342664685428051360
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x15
srai x13, x17, 52
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 10(x12)
csrrs x13, fflags, x0
li x2, 2415919036
c.ldsp x14, 0(sp)
li x11, 2415919059
sw x15, 14(x11)
remuw x17, x20, x20
fminm.s f14, f18, f15
csrrs x14, fflags, x0
fminm.s f20, f13, f16
csrrs x20, fflags, x0
fclass.s x17, f15
csrrs x19, fflags, x0
flt.s x19, f19, f16
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x16, 45
fcvt.s.d f16, f17, rtz
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x15, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x16, (x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x16, -1667
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f16, x20
csrrs x17, fflags, x0
fcvt.lu.d x18, f16, rtz
csrrs x19, fflags, x0
fadd.s f20, f15, f15, dyn
csrrs x15, fflags, x0
li x10, 2415919057
amoand.w.aq x13, x17, (x10)
c.addi x15, 17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x17
remw x15, x15, x18
slliw x16, x17, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
addiw x15, x18, 1930
mulhu x14, x19, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x14, -1542
c.mv x20, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x15, f17, f14
csrrs x14, fflags, x0
li x10, 2415919036
amoand.w.rl x17, x18, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rtz
csrrs x16, fflags, x0
fence iorw, ior
fence.i
sh3add x15, x15, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x11)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x20
cpopw x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f17, f13, f16
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x19, x16, x19
bseti x16, x13, 34
remw x13, x13, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x18, fflags, x0
fadd.d f19, f17, f19, dyn
csrrs x20, fflags, x0
sext.b x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 938140845 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2853784808 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
bclr x18, x13, x13
fsqrt.s f14, f15, rup
csrrs x20, fflags, x0
fsgnjx.s f18, f16, f17
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x19
sh3add x15, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x14, 655360
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x14, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 12
fsgnjn.d f16, f14, f20
csrrs x13, fflags, x0
clz x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 1107
fnmsub.s f19, f18, f20, f14, rup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x20
minu x20, x20, x18
bseti x18, x18, 62
fsub.s f15, f14, f13, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x14, x15, x17
add.uw x15, x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, -22
zext.h x20, x13
li x12, 2415919047
sw x13, 0(x12)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x14, x19
fli.s f18, 2.0
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x20, dscratch1, 10
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
c.addi16sp sp, 16
fminm.s f14, f14, f15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x20, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x13
divuw x15, x20, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -1
zext.h x19, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x16, x17, x14
subw x15, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f19, f20, f16, f17, rtz
csrrs x14, fflags, x0
li x8, 2415919071
flw f17, 13(x8)
csrrs x15, fflags, x0
fadd.s f20, f17, f15, rup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
fence i, iorw
csrrwi x18, dpc, 31
fcvt.s.wu f16, x18, dyn
csrrs x20, fflags, x0
li x10, 2415919070
sb x20, 7(x10)
li x11, 2415919050
li x14, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x16, (x11)
minu x13, x16, x13
fnmsub.s f15, f19, f18, f15, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x8)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 14(x8)
csrrs x13, fflags, x0
c.xor x14, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
subw x17, x17, x18
li x10, 2415919067
c.sd x15, 0(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x20
flt.s x16, f19, f19
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -1506
xori x19, x15, 1932
fcvt.w.s x20, f20, dyn
csrrs x18, fflags, x0
li x11, 2415919060
amoadd.w x17, x17, (x11)
fsqrt.s f14, f14, dyn
csrrs x13, fflags, x0
bset x14, x20, x14
froundnx.d f20, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 2(x12)
mulw x15, x16, x19
addiw x19, x19, -1567
li x8, 2415919072
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x19, (x8)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
c.sub x13, x15
c.ebreak
minu x18, x14, x20
li x20, 5347213302108166424
csrrw x15, time, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x16, x16, x14
lui x17, 65536
c.addw x14, x15
fence iorw, o
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x13, x13
fmadd.d f17, f15, f17, f17, rup
csrrs x15, fflags, x0
fli.d f19, 0x1.0p-8
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 51
li x10, 2415919047
amoand.d.rl x17, x18, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x18, (x9)
fltq.s x17, f17, f20
csrrs x14, fflags, x0
fsgnjn.d f13, f15, f19
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 14(x9)
csrrs x13, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 3(x11)
csrrs x13, fflags, x0
froundnx.d f14, f18, rmm
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x16, (x11)
clz x19, x15
li x11, 2415919045
amominu.w.aqrl x19, x17, (x11)
slli.uw x13, x17, 35
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x20, x14, 918
li x9, 2415919067
amoor.d.aqrl x18, x17, (x9)
c.srai x14, 60
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -1
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x16, (x9)
fence.i
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x20
fltq.s x17, f19, f15
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x19
li x12, 2415919037
amoadd.d x20, x18, (x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x14
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 14(x10)
fcvt.l.d x14, f19, rtz
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x14, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x19, 1145
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x20, -377
fmv.w.x f17, x15
csrrs x20, fflags, x0
fcvt.d.lu f13, x19, rup
csrrs x16, fflags, x0
fmv.x.d x15, f16
csrrs x14, fflags, x0
fcvt.l.d x19, f14, rmm
csrrs x14, fflags, x0
c.addw x15, x13
fence.tso
sh1add.uw x17, x15, x20
li x8, 2415919053
li x20, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x16, (x8)
fcvtmod.w.d x18, f17, rtz
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x20
subw x20, x15, x14
fence.i
fence iw, i
remu x14, x19, x19
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 11(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1526748497497010020 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5440463332442898749 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x15
c.addw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
binvi x16, x15, 19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x17, (x8)
fmax.d f19, f20, f18
csrrs x15, fflags, x0
fdiv.d f18, f20, f14, rup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x18, 1893
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x2, 2415919040
c.ldsp x19, 16(sp)
sext.h x14, x14
fminm.s f15, f19, f19
csrrs x18, fflags, x0
fleq.s x19, f20, f14
csrrs x13, fflags, x0
fmv.x.w x13, f14
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x16
fadd.d f16, f19, f13, rdn
csrrs x14, fflags, x0
fsgnj.d f20, f18, f15
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x14
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x8)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.x.d x17, f19
csrrs x16, fflags, x0
c.li x15, -7
andi x13, x14, -883
fcvt.d.l f16, x16, dyn
csrrs x16, fflags, x0
sub x13, x20, x20
fence.i
c.and x13, x15
srl x15, x14, x14
fdiv.s f20, f15, f15, rtz
csrrs x14, fflags, x0
fmaxm.s f18, f20, f20
csrrs x19, fflags, x0
fle.d x17, f16, f15
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x15, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, dyn
csrrs x20, fflags, x0
li x10, 2415919038
amomax.w.aqrl x15, x16, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x19, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rdn
csrrs x16, fflags, x0
fcvt.l.s x14, f14, rup
csrrs x16, fflags, x0
rem x16, x17, x17
fence.i
fltq.s x13, f13, f13
csrrs x14, fflags, x0
li x12, 2415919047
amomax.d.aq x16, x13, (x12)
fcvt.d.w f19, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x18, 405504
slli.uw x18, x16, 62
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclri x17, x17, 23
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
rem x19, x20, x18
c.ebreak
sh1add x15, x16, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x18
c.andi x15, 21
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919041
amoadd.w x19, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srai x15, x14, 18
fsgnjn.d f18, f17, f17
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x19, x15, x16
li x11, 2415919032
lh x19, 14(x11)
addw x13, x16, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x14, (x9)
fcvt.s.lu f13, x19, rmm
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x18, x14
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x12)
mulhsu x18, x16, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x16, x16, x14
sh2add x19, x17, x15
fence.i
c.and x15, x15
fmaxm.s f17, f19, f16
csrrs x20, fflags, x0
fmv.d.x f17, x13
csrrs x14, fflags, x0
sll x17, x14, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x15
mulhsu x17, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x12)
sh1add x17, x19, x20
andi x16, x18, -655
c.xor x15, x13
li x11, 2415919047
amoand.d.aqrl x17, x20, (x11)
add x14, x18, x16
sraiw x19, x17, 23
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, rup
csrrs x14, fflags, x0
fsgnj.d f16, f13, f16
csrrs x14, fflags, x0
fadd.s f15, f19, f16, rup
csrrs x16, fflags, x0
li x11, 2415919060
lw x17, 16(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x18, (x11)
fmaxm.d f14, f15, f15
csrrs x16, fflags, x0
li x2, 2415919060
c.sdsp x18, 0(sp)
fle.s x14, f16, f16
csrrs x16, fflags, x0
fsgnj.d f14, f20, f15
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x17
li x10, 2415919045
lwu x13, 4(x10)
li x2, 2415919059
c.lwsp x14, 0(sp)
addi x17, x16, 496
flt.d x20, f14, f19
csrrs x15, fflags, x0
min x18, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 36
divuw x19, x13, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 25
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x10)
fcvt.s.lu f13, x13, dyn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x14, (x12)
sh3add x13, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
orc.b x20, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x15, -304
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x11, 2415919063
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x13, (x11)
li x12, 2415919059
amoand.d.aqrl x18, x18, (x12)
fmaxm.d f13, f20, f20
csrrs x15, fflags, x0
sll x16, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x15, 0x1c
sra x17, x19, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
fli.s f13, -1.0
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
binv x17, x18, x18
c.srai x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919065
amominu.w.rl x17, x13, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -31
li x2, 2415919072
c.lwsp x17, 8(sp)
fli.s f15, 0.375
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x15, x17
c.andi x13, -24
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x19
fmv.w.x f16, x16
csrrs x16, fflags, x0
fsgnjx.d f15, f13, f16
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
fsqrt.d f16, f15, rne
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x17, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 3
froundnx.d f18, f18, rdn
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 27
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1286
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x20, f14, dyn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x13, x14, 24
andi x13, x14, 1424
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919070
c.ldsp x20, 16(sp)
fmv.d.x f15, x16
csrrs x15, fflags, x0
fcvt.wu.d x19, f14, rdn
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
slt x16, x20, x19
c.or x15, x14
lui x15, 339968
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x11)
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 27
divu x16, x18, x15
fmsub.s f19, f13, f16, f16, rmm
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x19
c.srai x13, 34
fsgnjn.d f14, f20, f16
csrrs x15, fflags, x0
feq.s x13, f17, f14
csrrs x18, fflags, x0
rem x19, x13, x20
c.add x15, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x15
sub x19, x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
fli.d f18, 16.0
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x18, 36
remw x19, x13, x19
csrrwi x20, instret, 0
c.ebreak
fence.i
divu x17, x13, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
bext x16, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919045
amoadd.w.aq x19, x16, (x8)
li x10, 2415919051
lwu x13, 13(x10)
bset x13, x20, x13
sh3add x17, x17, x18
li x12, 2415919070
amoadd.w.aqrl x17, x18, (x12)
li x10, 2415919072
amoswap.d.aq x18, x18, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add.uw x15, x14, x17
sub x17, x13, x14
c.addw x15, x14
fsub.d f15, f20, f20, rup
csrrs x19, fflags, x0
li x11, 2415919039
amoand.d x20, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x17, f19, rne
csrrs x15, fflags, x0
fmadd.s f18, f18, f16, f18, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x10)
slt x20, x19, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x19, x20
fsgnj.s f16, f13, f16
csrrs x20, fflags, x0
fence.i
c.srli x13, 48
li x2, 2415919068
c.ldsp x17, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x18
csrrci x20, mtval2, 19
li x2, 2415919036
c.ldsp x19, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x12)
li x11, 2415919066
amoxor.d x17, x15, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rup
csrrs x17, fflags, x0
li x12, 2415919057
lwu x19, 5(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
fmul.d f18, f16, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x19, (x11)
c.nop
flt.s x14, f17, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x13, x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x18
orc.b x14, x14
c.li x13, -23
fltq.s x13, f17, f14
csrrs x13, fflags, x0
fminm.s f14, f16, f20
csrrs x13, fflags, x0
fcvt.lu.s x17, f20, rup
csrrs x16, fflags, x0
li x10, 2415919069
amomaxu.w.aq x16, x19, (x10)
li x8, 2415919045
amoor.d.rl x14, x13, (x8)
li x9, 2415919037
fsd f19, 12(x9)
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
ctzw x20, x20
fcvt.s.d f18, f15, dyn
csrrs x15, fflags, x0
c.xor x14, x14
fcvt.d.l f18, x19, dyn
csrrs x18, fflags, x0
li x8, 2415919040
lwu x17, 3(x8)
fmsub.s f16, f20, f18, f17, dyn
csrrs x18, fflags, x0
c.andi x13, 6
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x14
li x10, 2415919060
fsd f13, 10(x10)
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 31
li x14, 0 # SDModel boundary_value: integer boundary operand
minu x15, x14, x16
fli.d f13, 0x1.0p-3
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 12(x11)
csrrs x15, fflags, x0
fleq.s x16, f17, f16
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 7(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 48
mulhsu x15, x15, x19
fsgnj.s f16, f15, f19
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x18, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x12, 2415919048
amoxor.w.aqrl x19, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x20
srai x13, x16, 12
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fminm.s f20, f14, f13
csrrs x19, fflags, x0
fmv.w.x f15, x17
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
fmax.d f19, f16, f14
csrrs x17, fflags, x0
fle.d x16, f14, f14
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x16, f19, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x8)
li x12, 2415919056
amomax.w.rl x19, x18, (x12)
bseti x15, x19, 35
li x12, 2415919034
lbu x17, 6(x12)
divu x15, x16, x20
fsub.d f15, f17, f18, rne
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x16, (x9)
feq.s x17, f20, f17
csrrs x19, fflags, x0
froundnx.s f16, f18, rne
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 35
froundnx.d f13, f15, dyn
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
addw x13, x19, x19
fsub.s f18, f17, f16, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x8, 2415919060
sb x17, 13(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fence o, o
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 18
li x2, 2415919056
c.swsp x14, 8(sp)
fmin.d f16, f20, f19
csrrs x15, fflags, x0
li x2, 2415919053
c.sdsp x16, 8(sp)
sub x18, x17, x19
c.xor x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.mv x17, x15
fmul.d f13, f13, f13, rmm
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x18
fdiv.s f13, f19, f17, rup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x18
fence.i
orc.b x15, x20
fli.s f20, 16.0
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x15, (x11)
li x8, 2415919071
amoxor.w.aqrl x14, x19, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x17, x18, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x14, (x9)
li x12, 2415919032
c.sw x15, 0(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x17, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x18, fflags, x0
fmul.d f20, f14, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919042
amomax.d.aqrl x20, x17, (x9)
fmaxm.d f18, f17, f20
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x15
divu x17, x17, x13
sext.h x20, x19
addw x13, x20, x14
li x12, 2415919036
fld f15, 2(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919050
amominu.w.aq x14, x15, (x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x16, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 23
c.and x13, x14
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x8)
li x13, -8357316660987872736
csrrc x18, time, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x18, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x14, x17, 1252
fltq.s x20, f13, f15
csrrs x17, fflags, x0
fmsub.d f19, f18, f16, f18, rmm
csrrs x17, fflags, x0
mulhsu x18, x15, x13
fcvt.s.lu f16, x14, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, 644
bext x17, x19, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x19
li x12, 2415919052
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x20, (x12)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x12)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x18
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 1(x11)
csrrs x16, fflags, x0
fli.d f13, 4.0
csrrs x17, fflags, x0
fmaxm.s f14, f20, f15
csrrs x15, fflags, x0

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