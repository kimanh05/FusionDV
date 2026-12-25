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
li x13, 0x5a2881ac511ef2b4
li x14, 0xb4f05691366758d3
li x15, 0x908818a5c9ec4547
li x16, 0x3dcbb6eba08608d6
li x17, 0xdc4e5794134c1367
li x18, 0xaaad91c7d3c74d66
li x19, 0x1600a42df505aae9
li x20, 0x91497b2cf9a3c56b
li x8, 0x66e16d87cb8593c5
fmv.d.x f13, x8
li x8, 0x61e055a831918c4d
fmv.d.x f14, x8
li x8, 0x182f00fc36efe37f
fmv.d.x f15, x8
li x8, 0x3f594f2e3ae5610d
fmv.d.x f16, x8
li x8, 0x7f1ee50e605010e5
fmv.d.x f17, x8
li x8, 0x47aedfc0a2db3dd4
fmv.d.x f18, x8
li x8, 0xbc53a694d6548c57
fmv.d.x f19, x8
li x8, 0x7c827167a5151ccb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1c7f0306ff42db3
sd x10, 0(x9)
li x10, 0x884db03f8afd043a
sd x10, 8(x9)
li x10, 0x39333851d75e56c6
sd x10, 16(x9)
li x10, 0x624d1601a460ad6c
sd x10, 24(x9)
li x10, 0x8da5464ea97e4a6c
sd x10, 32(x9)
li x10, 0xc86e3dbf82759a69
sd x10, 40(x9)
li x10, 0xa89dadc23515ae74
sd x10, 48(x9)
li x10, 0xae25d1aaff5fa70
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.d f16, f19, rne
csrrs x16, fflags, x0
fli.d f20, 0x1.0p-4
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x17, x14, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x15
li x12, 2415919033
amoadd.d.rl x13, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919043
amoxor.d.aqrl x20, x20, (x12)
li x12, 2415919065
amoor.d.aq x20, x18, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f14, f19, rne
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 15
li x11, 2415919045
sb x20, 14(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x17, x17, x16
fcvt.s.d f13, f20, rne
csrrs x16, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x15, (x8)
div x16, x17, x17
c.lui x16, 0x1c
c.ebreak
fcvt.s.w f18, x16, rup
csrrs x14, fflags, x0
c.lui x18, 0xc
li x9, 2415919044
amominu.d.aq x19, x15, (x9)
flt.s x18, f18, f19
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x13, x19
divu x14, x18, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x15
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 9(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 2(x8)
csrrs x19, fflags, x0
ctzw x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -160
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x19, 311296
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2415919034
amomaxu.d.aq x13, x16, (x8)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 9(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
sh3add.uw x20, x14, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x20, 449
li x10, 2415919036
ld x14, 10(x10)
fdiv.d f19, f13, f16, dyn
csrrs x20, fflags, x0
c.addi x15, 31
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1703
li x9, 2415919033
amoxor.d.rl x19, x14, (x9)
rem x18, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x20, 16
add x13, x18, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x19, (x10)
mulhsu x19, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x17, (x9)
fltq.s x18, f14, f15
csrrs x17, fflags, x0
sext.h x19, x15
mulh x14, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
bset x20, x17, x16
fmadd.d f20, f15, f20, f19, rup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 24
fmv.x.w x16, f20
csrrs x17, fflags, x0
fadd.d f18, f19, f19, dyn
csrrs x14, fflags, x0
fcvt.s.wu f19, x14, rup
csrrs x13, fflags, x0
mulh x13, x18, x14
srl x15, x19, x16
li x12, 2415919059
flw f19, 5(x12)
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x19
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvtmod.w.d x16, f14, rtz
csrrs x15, fflags, x0
fsub.s f19, f17, f14, rtz
csrrs x18, fflags, x0
fminm.s f20, f13, f14
csrrs x20, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 22
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f13, x13, rmm
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x19, x15, x16
li x11, 2415919055
sw x14, 11(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x17, fflags, x0
fltq.s x19, f20, f18
csrrs x14, fflags, x0
fence r, iw
fle.s x18, f13, f13
csrrs x14, fflags, x0
li x8, 2415919064
c.sw x13, 0(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x15, x18
fnmadd.d f16, f20, f13, f15, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
clz x13, x19
add.uw x14, x17, x20
divu x18, x14, x20
fadd.d f13, f16, f19, dyn
csrrs x15, fflags, x0
c.ebreak
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x15, (x8)
li x11, 2415919039
amoswap.w.aqrl x19, x15, (x11)
li x10, 2415919037
amomaxu.d x18, x19, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919053
amomaxu.w x15, x18, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x19
li x10, 2415919035
ld x19, 12(x10)
sltu x18, x20, x15
fsgnjn.d f17, f14, f16
csrrs x18, fflags, x0
fle.s x18, f13, f13
csrrs x20, fflags, x0
fli.d f16, 16.0
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 11(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f14, f18, f15
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 13(x8)
fadd.d f15, f14, f13, rmm
csrrs x16, fflags, x0
andi x20, x17, -1274
fle.d x15, f15, f17
csrrs x17, fflags, x0
li x8, 2415919054
lbu x14, 14(x8)
li x12, 2415919057
fld f15, 1(x12)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x13, x17, x15
fmax.d f17, f13, f19
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x17, (x11)
li x8, 2415919043
amoxor.d.rl x16, x15, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6671363827755051778
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x16
fence.i
fence iw, iw
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
minu x13, x14, x18
c.add x13, x13
div x13, x14, x13
li x11, 2415919054
lhu x18, 13(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
maxu x19, x18, x14
li x12, 2415919068
lw x13, 2(x12)
sh2add.uw x17, x19, x20
mul x13, x15, x15
li x2, 2415919050
c.sdsp x17, 16(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f15, f14, f19
csrrs x19, fflags, x0
fround.s f18, f15, dyn
csrrs x20, fflags, x0
lui x19, 704512
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
ori x14, x19, 1977
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rdn
csrrs x13, fflags, x0
li x8, 2415919072
c.sd x14, 0(x8)
c.nop
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x9)
c.srai x14, 31
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x19
sh1add x20, x17, x17
fle.s x15, f20, f15
csrrs x15, fflags, x0
fnmadd.d f15, f19, f19, f19, rdn
csrrs x15, fflags, x0
fnmsub.s f14, f20, f18, f14, dyn
csrrs x19, fflags, x0
c.andi x14, 17
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x16, x17, 60
c.li x19, 21
li x11, 2415919063
amoadd.w.aq x14, x14, (x11)
li x2, 2415919051
c.sdsp x15, 0(sp)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 21
fsqrt.s f13, f17, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x13, (x9)
fcvt.d.l f17, x15, dyn
csrrs x19, fflags, x0
rem x20, x17, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 24
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -18
li x11, 2415919036
lhu x16, 6(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x14, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8738740301473816621 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2491667803604252060 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f13, f20
csrrs x15, fflags, x0
srliw x14, x20, 1
fclass.s x15, f15
csrrs x17, fflags, x0
sltiu x16, x18, -1184
fdiv.s f18, f17, f19, dyn
csrrs x20, fflags, x0
fmadd.s f13, f17, f17, f14, rmm
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
fminm.d f20, f15, f14
csrrs x16, fflags, x0
fmaxm.s f13, f19, f13
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -964
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
sext.h x18, x16
fence.i
fleq.s x19, f16, f17
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.wu f20, x16
csrrs x15, fflags, x0
fsgnjn.d f20, f14, f20
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x18
fle.d x18, f13, f16
csrrs x19, fflags, x0
li x9, 2415919068
amoxor.w.aq x15, x17, (x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 15(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x18, (x8)
sltiu x20, x18, 1503
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x14, (x10)
fmul.d f16, f19, f15, rdn
csrrs x19, fflags, x0
li x8, 2415919060
amoand.w x13, x15, (x8)
binvi x15, x15, 11
mulhu x16, x19, x19
fsgnjn.s f13, f17, f19
csrrs x17, fflags, x0
fsgnj.s f14, f13, f13
csrrs x13, fflags, x0
slli.uw x18, x17, 31
fsgnjx.d f19, f20, f19
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x16, x14
li x8, 2415919066
amoor.w.aqrl x15, x15, (x8)
li x10, 2415919064
amomin.w.aqrl x18, x20, (x10)
li x11, 2415919036
flw f15, 8(x11)
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
srl x18, x15, x16
li x11, 2415919055
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x16, (x11)
fmaxm.s f17, f16, f20
csrrs x18, fflags, x0
li x11, 2415919038
c.ld x15, 8(x11)
li x9, 2415919053
amoadd.d.aqrl x18, x16, (x9)
slti x13, x13, -550
c.addi x19, 11
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
sh2add.uw x17, x16, x18
li x9, 2415919064
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x18, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x13, fflags, x0
bexti x16, x20, 59
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.b x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x11)
fmaxm.d f15, f18, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919070
sd x20, 4(x8)
fmsub.s f20, f20, f14, f20, rne
csrrs x13, fflags, x0
feq.s x17, f20, f17
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
and x18, x14, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x16, x19
div x13, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 790104275 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4263226741 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x18, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 54
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 26
li x17, 1942907944534757795
csrrs x20, instret, x17
sub x20, x13, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x11)
maxu x20, x17, x15
c.nop
fli.s f18, 4.0
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 56
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x18, x19
li x11, 2415919041
amoor.w.aqrl x19, x18, (x11)
li x8, 2415919061
li x15, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x20, (x8)
fence.i
sext.h x15, x14
fround.d f16, f18, rup
csrrs x13, fflags, x0
addi x16, x18, 1943
li x8, 2415919066
ld x15, 14(x8)
li x8, 2415919045
sw x14, 1(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919067
c.sd x15, 8(x9)
and x17, x18, x14
srai x19, x16, 20
sh1add.uw x15, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x15, 42
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x15
sllw x13, x19, x14
subw x18, x19, x17
sext.b x15, x14
fcvt.d.wu f18, x20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919045
sw x14, 15(x10)
remuw x19, x17, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
max x16, x20, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x14, x20
sh2add x17, x20, x14
flt.s x19, f16, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x17, x19, x14
fnmadd.d f15, f16, f17, f13, dyn
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
fcvt.wu.d x15, f16, rup
csrrs x19, fflags, x0
divuw x16, x16, x14
fmsub.d f20, f15, f20, f13, dyn
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
c.add x13, x14
zext.h x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fmv.w.x f19, x18
csrrs x17, fflags, x0
fsqrt.s f17, f20, rne
csrrs x19, fflags, x0
li x11, 2415919040
amoand.w.aq x20, x20, (x11)
sext.b x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x13, fflags, x0
fmsub.d f16, f17, f14, f19, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
xori x18, x17, -624
c.xor x13, x14
min x13, x18, x15
fence.tso
lui x20, 790528
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 1(x11)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x14
fsgnjx.d f18, f17, f18
csrrs x17, fflags, x0
fminm.d f17, f16, f14
csrrs x13, fflags, x0
fcvt.s.l f18, x18, dyn
csrrs x19, fflags, x0
fcvt.d.wu f18, x17
csrrs x14, fflags, x0
li x11, 2415919048
amoor.d.rl x18, x15, (x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919066
fsw f19, 4(x11)
csrrs x16, fflags, x0
fltq.s x20, f19, f13
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x16, fflags, x0
sext.h x16, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x15, (x9)
fcvt.wu.d x18, f15, rtz
csrrs x20, fflags, x0
sll x14, x15, x20
li x8, 2415919068
ld x16, 9(x8)
srai x20, x20, 51
li x9, 2415919060
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x20, (x9)
fcvt.d.w f18, x14
csrrs x16, fflags, x0
li x10, 2415919071
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x17, (x10)
addw x15, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x16, 24
fdiv.d f18, f15, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919049
fld f13, 16(x12)
csrrs x17, fflags, x0
li x2, 2415919059
c.sdsp x13, 0(sp)
li x8, 2415919032
ld x14, 15(x8)
li x8, 2415919061
c.sd x14, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
clz x18, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x15, 51
fence.i
fence or, iorw
fsgnjx.s f13, f14, f15
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x18, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f13, f18, dyn
csrrs x20, fflags, x0
fmaxm.d f14, f13, f14
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x13, 1122
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x16, f15
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x19, x14, 31
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
c.addw x15, x14
max x17, x13, x14
andi x18, x14, -746
fnmsub.d f16, f19, f17, f18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x16, x20, 1
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x20, (x8)
fcvt.s.wu f16, x15, rdn
csrrs x13, fflags, x0
c.srai x15, 14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x14, f16, f20
csrrs x15, fflags, x0
bseti x18, x15, 51
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 1(x12)
c.addi16sp sp, 16
li x11, 2415919041
amomax.w x20, x13, (x11)
remw x20, x17, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1118
fence orw, w
fsub.d f17, f17, f19, rmm
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 2(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
fcvt.l.d x15, f14, dyn
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x13
fclass.d x19, f19
csrrs x18, fflags, x0
li x2, 2415919060
c.lwsp x16, 4(sp)
fsgnjn.d f20, f20, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x13, 42
fmul.s f16, f16, f20, dyn
csrrs x13, fflags, x0
mulw x18, x16, x20
sltiu x18, x16, 1460
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x20, (x9)
binv x17, x19, x14
fcvt.lu.d x18, f17, dyn
csrrs x13, fflags, x0
sh2add x18, x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
rem x16, x19, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 5
fnmadd.s f15, f19, f17, f16, rup
csrrs x14, fflags, x0
li x12, 2415919041
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x20, (x12)
li x2, 2415919032
c.ldsp x17, 0(sp)
divu x18, x16, x16
slliw x15, x18, 10
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919071
c.ld x15, 0(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3188954866 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3618737350 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x17, (x11)
sh3add.uw x18, x15, x20
feq.d x15, f18, f20
csrrs x20, fflags, x0
bclri x14, x17, 55
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x18, x18, 19
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 22
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x14, x14
bset x17, x14, x13
li x8, 2415919034
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x18, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 31
bclr x16, x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f15, f19, f19, f16, rup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f14, f16, f16
csrrs x19, fflags, x0
li x8, 2415919048
amoxor.w x19, x16, (x8)
binv x14, x13, x13
fcvt.s.wu f18, x17, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x19, x14
li x11, 2415919049
lh x15, 11(x11)
fsqrt.s f20, f16, dyn
csrrs x15, fflags, x0
sh2add.uw x16, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rdn
csrrs x20, fflags, x0
c.slli x15, 53
c.lui x19, 0xfffef
rem x14, x18, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rne
csrrs x18, fflags, x0
li x11, 2415919060
fsd f17, 4(x11)
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
ctz x15, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x16
li x2, 2415919064
c.swsp x19, 8(sp)
slliw x18, x19, 25
li x11, 2415919056
lbu x16, 7(x11)
div x18, x15, x15
fnmsub.d f14, f19, f20, f20, dyn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 15
mulhsu x19, x14, x19
sra x19, x18, x20
c.slli x18, 38
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
fcvt.l.s x13, f18, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x20, fflags, x0
bclri x17, x20, 46
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 13(x9)
csrrs x18, fflags, x0
binv x14, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919052
lb x19, 5(x11)
fmsub.d f14, f13, f13, f17, rmm
csrrs x13, fflags, x0
fle.s x16, f13, f13
csrrs x14, fflags, x0
addiw x16, x17, 2028
li x18, -1 # SDModel boundary_value: integer boundary operand
min x20, x18, x20
c.srai x14, 43
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x16, x16
c.srli x13, 41
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 26
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x17, (x10)
li x8, 2415919064
c.sd x15, 0(x8)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x11)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x18, x18, x17
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x8)
li x10, 2415919032
amoadd.w.rl x17, x13, (x10)
binvi x20, x18, 43
c.add x17, x18
sraiw x17, x13, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 12(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x8)
csrrs x20, fflags, x0
c.lui x13, 0xffff6
fsqrt.s f19, f14, dyn
csrrs x14, fflags, x0
fence.i
c.ebreak
addw x14, x13, x14
li x8, 2415919062
amomin.w.rl x13, x14, (x8)
li x2, 2415919039
c.sdsp x17, 0(sp)
fcvt.d.lu f14, x13, rne
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.and x15, x15
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x12)
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x18, x20, x20
li x10, 2415919034
amoadd.d.aqrl x13, x17, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x15, -25
sra x20, x16, x20
c.srli x13, 48
li x8, 2415919061
lwu x13, 8(x8)
li x2, 2415919064
c.lwsp x15, 16(sp)
ctzw x17, x15
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rtz
csrrs x15, fflags, x0
fence.i
csrrsi x13, cycle, 25
fmaxm.s f15, f16, f18
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 884
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 2
zext.h x18, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 15
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x18, fflags, x0
li x11, 2415919040
li x14, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x19
slli.uw x13, x15, 23
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 16(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
bclri x13, x13, 44
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 0(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
fmaxm.s f17, f16, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
fmaxm.d f17, f15, f16
csrrs x16, fflags, x0
flt.s x14, f19, f14
csrrs x16, fflags, x0
c.and x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -1438
li x8, 2415919041
amoxor.d x19, x19, (x8)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x20, x17, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x19, fflags, x0
li x12, 2415919069
amomaxu.w.aq x20, x16, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f19, f18, f20, rne
csrrs x18, fflags, x0
li x10, 2415919041
ld x20, 15(x10)
li x2, 2415919046
c.lwsp x20, 8(sp)
froundnx.d f18, f15, rdn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 4
fence.i
sh3add.uw x14, x15, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
mulh x13, x17, x19
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x13, (x10)
fence.i
li x8, 2415919060
lhu x19, 11(x8)
fleq.d x16, f18, f17
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x13, x20
ctz x13, x13
sll x19, x16, x20
fsgnj.s f19, f14, f20
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.l f19, x15, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 2(x10)
sh3add.uw x13, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f19, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f15, f14, f14, rdn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x17
fence.i
fleq.d x18, f20, f16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f20, f15, f19
csrrs x19, fflags, x0
fround.s f15, f13, rdn
csrrs x20, fflags, x0
fsgnj.d f19, f20, f14
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x14, f20, f15
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919058
c.sd x13, 0(x10)
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x18
ctzw x13, x14
li x9, 2415919049
sh x19, 13(x9)
fence.tso
fleq.s x15, f13, f19
csrrs x18, fflags, x0
addi x18, x17, -1388
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 1(x10)
sltu x14, x13, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x16
addi x14, x17, 956
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x14, (x11)
slli.uw x19, x17, 9
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 11(x9)
fsgnjx.s f20, f13, f18
csrrs x18, fflags, x0
c.andi x15, 26
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
slli.uw x16, x17, 7
fcvt.d.s f20, f14
csrrs x18, fflags, x0
or x15, x17, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rdn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x8)
csrrs x17, fflags, x0
fence i, or
li x20, 4
csrrw x19, frm, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f19, f16, f17, rup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x13, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
fmsub.s f14, f13, f17, f17, rmm
csrrs x17, fflags, x0
li x9, 2415919050
amoand.d.rl x20, x17, (x9)
orc.b x18, x17
li x12, 2415919032
amoswap.w x20, x17, (x12)
fli.d f15, 128.0
csrrs x15, fflags, x0
csrrci x16, fflags, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
fcvt.l.d x16, f15, rdn
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x17, x20
fmin.s f20, f20, f17
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rdn
csrrs x20, fflags, x0
li x9, 2415919051
amoor.d.aq x18, x14, (x9)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 14(x10)
csrrs x14, fflags, x0
fcvt.s.d f19, f17, dyn
csrrs x19, fflags, x0
li x11, 2415919035
lw x13, 5(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x20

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