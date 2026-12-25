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
li x13, 0x2dacb2f042e73be2
li x14, 0x5475668fa397e7b
li x15, 0xd845a5884dbea478
li x16, 0x7126c3dfff4b67a
li x17, 0x93c204ae5ec6490f
li x18, 0x91aadc2f81e07eeb
li x19, 0x853744504296b337
li x20, 0x6039f0ceecf55a86
li x8, 0x2689bfd3faef4445
fmv.d.x f13, x8
li x8, 0xb7df1c47e77a5de5
fmv.d.x f14, x8
li x8, 0x1e0ae949130fe938
fmv.d.x f15, x8
li x8, 0x5e71ee41fe347567
fmv.d.x f16, x8
li x8, 0x9d20b1625cadc306
fmv.d.x f17, x8
li x8, 0x90129875ee8360c4
fmv.d.x f18, x8
li x8, 0x29b0d70500c42f82
fmv.d.x f19, x8
li x8, 0x8d95adeec905b41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd2f932dc55e3e73c
sd x10, 0(x9)
li x10, 0x9f84f93fc77959dd
sd x10, 8(x9)
li x10, 0xbaba257093a5610a
sd x10, 16(x9)
li x10, 0x44b815c384baaa1c
sd x10, 24(x9)
li x10, 0x9fec9b3615af33aa
sd x10, 32(x9)
li x10, 0xccbf7583daae88cb
sd x10, 40(x9)
li x10, 0xa0b38b399ec44e66
sd x10, 48(x9)
li x10, 0x1c7d7c93ec295861
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.xor x13, x14
fcvtmod.w.d x15, f15, rtz
csrrs x19, fflags, x0
fltq.s x13, f17, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
divw x15, x13, x18
fltq.d x18, f14, f20
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -21
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 30
li x2, 2415919070
c.swsp x16, 4(sp)
fadd.d f19, f19, f16, dyn
csrrs x18, fflags, x0
c.ebreak
clz x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919036
sd x17, 1(x9)
fcvt.d.s f15, f16
csrrs x13, fflags, x0
li x12, 2415919041
amoswap.d.aq x15, x17, (x12)
fcvtmod.w.d x20, f13, rtz
csrrs x18, fflags, x0
mul x18, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919055
amomin.w x18, x17, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x20, x14, 45
fli.s f17, 1.25
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x17
add.uw x17, x20, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x15, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x15, f20, f17
csrrs x19, fflags, x0
fence.i
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x20, -880
fnmadd.s f14, f14, f17, f15, rtz
csrrs x16, fflags, x0
fcvt.d.l f15, x19, rne
csrrs x20, fflags, x0
fmul.d f14, f17, f17, rdn
csrrs x19, fflags, x0
fnmadd.d f17, f18, f14, f14, rmm
csrrs x15, fflags, x0
fadd.d f16, f17, f19, dyn
csrrs x13, fflags, x0
c.li x14, 17
fmul.d f14, f20, f19, dyn
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x17, x15
li x2, 2415919035
c.lwsp x14, 16(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 0(x10)
fsgnjx.s f13, f14, f20
csrrs x16, fflags, x0
c.xor x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fminm.s f15, f14, f14
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x17, x16, x13
li x8, 2415919042
lw x13, 1(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x19
sh3add x14, x19, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x11, 2415919067
amomax.w.aq x17, x18, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x19, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x14, (x9)
and x15, x19, x20
sh1add x19, x19, x18
fcvt.l.d x18, f20, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919057
c.sdsp x18, 8(sp)
fsgnj.s f17, f13, f20
csrrs x15, fflags, x0
fmaxm.s f18, f14, f16
csrrs x18, fflags, x0
fcvt.s.lu f13, x18, rne
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x18, (x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
fli.s f19, 0x1.0p-3
csrrs x18, fflags, x0
li x2, 2415919066
c.lwsp x16, 4(sp)
c.ebreak
c.lui x20, 0x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x20, frm, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f18, f16, f17
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 41
bseti x17, x17, 45
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f16, f16
csrrs x18, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x18, 5
mulhsu x13, x19, x18
srliw x15, x15, 4
c.ebreak
c.xor x15, x14
mulhsu x14, x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, dyn
csrrs x19, fflags, x0
fli.d f18, 3.0
csrrs x15, fflags, x0
fmul.d f15, f17, f13, rup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1649
li x8, 2415919055
sd x16, 1(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x17, x16, x19
li x9, 2415919061
lbu x13, 12(x9)
c.or x15, x14
andi x13, x13, -1700
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x17, x13, x13
c.lui x14, 0x12
subw x13, x16, x14
li x12, 2415919056
amomax.w.aqrl x13, x17, (x12)
fcvt.l.s x17, f15, rup
csrrs x13, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x14, (x9)
fltq.d x15, f19, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919043
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x19, (x10)
feq.d x15, f13, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f20, f15, dyn
csrrs x18, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x20, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
bext x17, x16, x19
fcvt.d.s f17, f15
csrrs x18, fflags, x0
li x10, 2415919056
amoxor.d.rl x18, x18, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x2, 2415919041
c.sdsp x17, 0(sp)
fsub.s f18, f15, f20, dyn
csrrs x13, fflags, x0
sub x17, x16, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f20, f13, f17
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, rdn
csrrs x20, fflags, x0
li x10, 2415919054
flw f19, 10(x10)
csrrs x17, fflags, x0
divw x14, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x18, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1505811623 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4031513111 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 540086260817195151 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f14, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f16, f14, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775802
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x19
fmax.d f18, f16, f16
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 8(x8)
add x16, x16, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x14
fcvt.d.wu f18, x15
csrrs x18, fflags, x0
li x8, 2415919054
c.lw x13, 16(x8)
fli.s f16, 0x1.0p-8
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x16, f14, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
add.uw x18, x17, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x18
lui x18, 135168
c.srli x13, 45
fadd.d f17, f15, f19, dyn
csrrs x18, fflags, x0
li x12, 2415919065
amomax.d x16, x20, (x12)
min x17, x19, x17
fsgnjx.s f19, f14, f20
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x14, x18
fleq.d x16, f16, f15
csrrs x14, fflags, x0
bexti x13, x17, 16
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
fminm.s f16, f14, f17
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f19, f14
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fcvt.lu.d x15, f15, rmm
csrrs x16, fflags, x0
li x12, 2415919041
c.sw x15, 8(x12)
and x13, x13, x14
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 5(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
fmv.x.d x18, f16
csrrs x15, fflags, x0
c.slli x15, 54
fsqrt.d f19, f19, rup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 5
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 8(x9)
bclri x15, x13, 6
fence.i
c.li x18, 9
li x8, 2415919042
lh x17, 16(x8)
subw x20, x18, x13
bclr x16, x14, x15
c.li x15, -3
sltu x15, x19, x13
fcvt.d.l f13, x18, dyn
csrrs x17, fflags, x0
c.srli x14, 54
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
orc.b x15, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rtz
csrrs x19, fflags, x0
c.xor x13, x13
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sltiu x14, x17, 1905
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x19, (x8)
fmaxm.d f19, f17, f18
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x19, x20, x15
c.li x17, 3
sh2add x20, x17, x20
li x10, 2415919036
amoxor.w.rl x13, x14, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x20, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
max x15, x18, x20
fcvt.lu.d x18, f16, rtz
csrrs x20, fflags, x0
li x8, 2415919032
li x17, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x14, (x8)
fmv.x.d x13, f15
csrrs x14, fflags, x0
srliw x16, x20, 21
li x11, 2415919065
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x16, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.d.x f18, x13
csrrs x20, fflags, x0
csrrsi x16, instret, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 58
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x16
fcvtmod.w.d x14, f14, rtz
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x16, (x9)
froundnx.s f16, f18, rne
csrrs x14, fflags, x0
slt x19, x16, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x15, (x9)
minu x15, x14, x15
srli x16, x14, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x14, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x20, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x15, x17, 111
fnmsub.s f19, f19, f19, f19, rtz
csrrs x20, fflags, x0
mul x19, x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x14, -1066
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x17, x14
add.uw x19, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x19, (x8)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x18
fcvt.w.d x14, f18, dyn
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 11
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1559
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 25
fminm.d f15, f19, f15
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
min x19, x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 51
add x20, x13, x19
remuw x13, x18, x13
fadd.d f16, f13, f15, dyn
csrrs x16, fflags, x0
bext x13, x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fmsub.d f17, f20, f18, f17, rtz
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x13, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x13, f20, f16
csrrs x18, fflags, x0
li x10, 2415919067
lb x14, 16(x10)
fsgnjx.s f18, f15, f18
csrrs x13, fflags, x0
li x10, 2415919069
amoor.w.aqrl x20, x19, (x10)
li x11, 2415919068
amomaxu.d.aq x18, x13, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x17, (x11)
fmv.x.d x18, f19
csrrs x15, fflags, x0
clz x20, x19
c.mv x17, x20
fli.d f15, 65536.0
csrrs x14, fflags, x0
fmax.d f14, f16, f15
csrrs x20, fflags, x0
c.nop
fsgnjn.s f15, f17, f17
csrrs x19, fflags, x0
fminm.d f15, f17, f18
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x15, x20
sh1add.uw x20, x18, x19
fround.d f17, f18, rdn
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x19, fflags, x0
li x9, 2415919061
sh x14, 14(x9)
sltiu x14, x13, 2002
c.or x15, x14
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x15
add x14, x18, x17
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 7(x8)
csrrs x20, fflags, x0
maxu x14, x13, x14
cpop x15, x13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 5(x8)
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x13, (x8)
fleq.d x17, f13, f14
csrrs x20, fflags, x0
li x9, 2415919044
sh x18, 9(x9)
li x11, 2415919063
amoor.w.aqrl x16, x16, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x16, f15, dyn
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
min x17, x20, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x19
fence.i
li x12, 2415919043
lwu x16, 1(x12)
bseti x19, x18, 58
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
clz x15, x13
fclass.d x13, f15
csrrs x15, fflags, x0
fadd.d f18, f13, f19, rup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x18, x20
fmaxm.s f18, f13, f20
csrrs x14, fflags, x0
c.ebreak
li x8, 2415919060
fsd f17, 6(x8)
csrrs x16, fflags, x0
remu x18, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
min x20, x13, x17
li x12, 2415919061
amoadd.w.aqrl x18, x14, (x12)
fence.i
fsgnjn.d f16, f20, f20
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x14
fle.d x17, f16, f16
csrrs x16, fflags, x0
remw x13, x13, x16
fsqrt.s f13, f20, rtz
csrrs x16, fflags, x0
fsub.s f18, f16, f15, dyn
csrrs x13, fflags, x0
fsub.d f14, f16, f16, dyn
csrrs x20, fflags, x0
srl x15, x19, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x19, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x18
sltiu x19, x20, 1544
sh3add.uw x16, x13, x17
froundnx.s f14, f17, dyn
csrrs x20, fflags, x0
fnmsub.s f15, f14, f16, f17, rtz
csrrs x20, fflags, x0
fnmadd.s f20, f18, f15, f20, dyn
csrrs x20, fflags, x0
and x19, x20, x17
sra x20, x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x19
fmsub.d f18, f18, f19, f15, rne
csrrs x15, fflags, x0
li x12, 2415919052
sd x20, 6(x12)
slliw x13, x18, 23
li x11, 2415919056
amoor.w.aq x13, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x20, x14
slli x18, x13, 45
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, dyn
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x20, -1013
fmv.x.d x18, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919053
fsd f16, 4(x12)
csrrs x15, fflags, x0
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.h x15, x13
or x15, x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x16, x20
c.addi16sp sp, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -16
bexti x20, x15, 19
li x2, 2415919051
c.lwsp x13, 16(sp)
fadd.s f14, f14, f13, rne
csrrs x15, fflags, x0
zext.h x13, x19
maxu x15, x16, x17
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f13, f20
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x16
slt x18, x19, x20
sh3add.uw x20, x15, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x18, fflags, x0
li x12, 2415919058
amomin.w.aq x16, x14, (x12)
fcvt.l.d x20, f20, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x13, 4
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x13
c.lui x19, 0xffff0
and x15, x16, x14
fleq.d x18, f16, f20
csrrs x19, fflags, x0
li x13, -5214042730569007533
csrrc x18, instret, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
li x8, 2415919036
amoadd.d.rl x19, x17, (x8)
li x12, 2415919034
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x18, (x12)
fltq.s x20, f19, f20
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x19, x15
fence.i
li x10, 2415919036
amominu.w.aqrl x18, x18, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x14, x14
fsgnjn.d f15, f14, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x17
li x8, 2415919041
amomax.d.aq x15, x19, (x8)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
zext.h x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x20, x20, x13
fence.tso
li x17, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x15, x13, x14
fcvt.w.s x13, f19, rtz
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x20, (x10)
mulhsu x15, x19, x13
sh2add x19, x20, x14
mulhu x17, x16, x20
fsgnjn.s f17, f14, f19
csrrs x14, fflags, x0
c.addi x16, 22
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 55
fmaxm.s f13, f19, f13
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -1025
fsgnjx.d f20, f18, f19
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f13, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x15
fminm.d f15, f15, f18
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x16, (x8)
lui x18, 909312
fsgnjx.s f19, f15, f14
csrrs x17, fflags, x0
fsub.s f20, f16, f16, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1894039267782785845 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6833471216788205376 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraw x14, x19, x15
li x9, 2415919061
amomin.w.rl x18, x14, (x9)
li x12, 2415919068
fsw f19, 6(x12)
csrrs x18, fflags, x0
fmv.x.w x13, f20
csrrs x19, fflags, x0
slliw x17, x17, 2
c.subw x14, x14
li x10, 2415919066
amominu.w.aqrl x20, x18, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x13, x17, x17
flt.d x20, f19, f20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x13, x17
fmaxm.s f14, f16, f15
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
and x20, x17, x20
fence ior, orw
sh3add.uw x14, x19, x13
fli.s f15, 0x1.0p-8
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 7
feq.d x16, f15, f14
csrrs x16, fflags, x0
fmaxm.s f15, f16, f16
csrrs x16, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 12(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x13, (x11)
addi x15, x19, -1616
fsgnjx.d f13, f18, f18
csrrs x18, fflags, x0
fleq.s x17, f14, f17
csrrs x16, fflags, x0
addiw x14, x18, 1477
li x10, 2415919062
sd x13, 15(x10)
fsgnjx.s f15, f18, f18
csrrs x18, fflags, x0
min x13, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 48
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1584343994525427968 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2141686536606221946 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpopw x13, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmul.d f16, f16, f20, dyn
csrrs x15, fflags, x0
fleq.s x16, f20, f18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x19
c.nop
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
and x17, x18, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
or x17, x13, x13
max x15, x15, x17
min x20, x14, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x13, x16
li x2, 2415919069
c.ldsp x18, 0(sp)
csrrwi x20, cycle, 10
min x14, x18, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rne
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x15, (x10)
c.xor x15, x13
fcvt.s.l f16, x18, rmm
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 14
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x19
li x12, 2415919053
lhu x19, 0(x12)
fle.s x17, f13, f19
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x16, x14
li x11, 2415919047
sd x16, 8(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x9, 2415919071
amoadd.d.aqrl x14, x18, (x9)
li x12, 2415919060
amomaxu.d x17, x17, (x12)
fmaxm.d f17, f19, f14
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x18, x15, x15
fsqrt.d f19, f17, rtz
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x16, (x9)
c.add x14, x14
li x10, 2415919071
lw x18, 10(x10)
fmul.d f14, f17, f16, rtz
csrrs x19, fflags, x0
sext.b x14, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x14
remuw x19, x18, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.d f20, f20, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x17, x15, x14
sltu x18, x15, x19
addiw x14, x13, -517
sraiw x13, x15, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fminm.s f14, f13, f14
csrrs x20, fflags, x0
fli.s f16, -1.0
csrrs x17, fflags, x0
andi x13, x16, 208
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x16
li x10, 2415919070
lbu x19, 5(x10)
c.addi16sp sp, 16
li x12, 2415919052
amominu.d x19, x20, (x12)
zext.h x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 28
li x8, 2415919071
c.sd x14, 0(x8)
fsub.d f13, f17, f20, rmm
csrrs x16, fflags, x0
c.or x15, x15
ctzw x20, x17
fence irw, or
fmsub.s f19, f19, f13, f16, rtz
csrrs x16, fflags, x0
divuw x15, x19, x13
fmsub.d f18, f13, f19, f20, rtz
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fcvt.s.wu f18, x13, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x18, (x8)
fsgnj.s f17, f15, f15
csrrs x14, fflags, x0
fence.i
fcvtmod.w.d x13, f17, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 7(x12)
sh2add.uw x20, x20, x17
fence.tso
fdiv.d f15, f18, f20, rmm
csrrs x14, fflags, x0
fleq.d x13, f19, f20
csrrs x20, fflags, x0
fnmsub.s f17, f20, f20, f18, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 42
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x17
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f14, f18, f13, f16, rmm
csrrs x20, fflags, x0
fmaxm.s f17, f15, f16
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f20, f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x18, 245760
csrrci x17, instret, 23
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srai x14, 56
fnmadd.d f19, f18, f14, f18, rtz
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, 1718
li x10, 2415919054
amominu.d x13, x13, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x14, x15, x18
fcvt.w.s x19, f18, rne
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x20, (x12)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 9(x12)
csrrs x14, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x11, 2415919050
amoadd.w.aqrl x18, x20, (x11)
c.addi x15, -32
lui x20, 229376
fleq.s x14, f13, f16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x12)
c.nop
li x11, 2415919046
lh x19, 14(x11)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x20
li x2, 2415919046
c.swsp x13, 12(sp)
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x18, x18, x18
divu x19, x13, x15
slli.uw x15, x15, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x18, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
min x15, x14, x15
li x8, 2415919072
flw f17, 15(x8)
csrrs x16, fflags, x0
srli x15, x15, 61
fround.s f15, f13, rtz
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x20
c.ebreak
fmv.w.x f19, x14
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1459
li x10, 2415919033
amoadd.w.aqrl x13, x18, (x10)
sh1add x14, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 7
fence.i
divw x18, x18, x19
li x10, 2415919035
lwu x18, 4(x10)
ori x17, x19, -226
bseti x14, x19, 27
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x15
fcvt.wu.d x17, f16, dyn
csrrs x14, fflags, x0
c.ebreak
c.subw x14, x14
fltq.s x16, f14, f15
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x14, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x14, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f17, f17, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919049
lhu x20, 16(x9)
c.ebreak
fround.s f15, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919064
flw f20, 10(x8)
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
fcvt.l.d x16, f20, rmm
csrrs x14, fflags, x0
li x11, 2415919044
fsw f19, 14(x11)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x16
minu x15, x20, x15
li x9, 2415919056
sd x14, 4(x9)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x2, 2415919052
c.lwsp x14, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919036
c.sw x14, 8(x8)
binvi x20, x13, 27
srliw x17, x20, 15
li x8, 2415919066
lw x13, 11(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x20
li x9, 2415919049
flw f20, 16(x9)
csrrs x20, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x18, fflags, x0
li x8, 2415919039
amomin.w.aqrl x20, x14, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 26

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