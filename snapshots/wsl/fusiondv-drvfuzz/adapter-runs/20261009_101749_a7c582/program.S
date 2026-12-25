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
li x13, 0x57a3ca2d40f29e88
li x14, 0x206b998045f3e5e4
li x15, 0x3608085fe510554d
li x16, 0xc0963dcb52f5e521
li x17, 0xcdfb1200edc3e46d
li x18, 0xa13476e95ace4c44
li x19, 0xf4e685763e89fa45
li x20, 0x2d6a93ef41ea5a5b
li x8, 0x219c2e6ef0f49802
fmv.d.x f13, x8
li x8, 0x3d115167969457ce
fmv.d.x f14, x8
li x8, 0x380d80f05939318c
fmv.d.x f15, x8
li x8, 0xe410645900bd6c5b
fmv.d.x f16, x8
li x8, 0xb697bef81cf1b2da
fmv.d.x f17, x8
li x8, 0x483f1f4d9eef1bcb
fmv.d.x f18, x8
li x8, 0xee97dbcfd8708e22
fmv.d.x f19, x8
li x8, 0x5588eae9792e7b10
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x46aeee88bcbe3fee
sd x10, 0(x9)
li x10, 0x116e2e8b87ace9e3
sd x10, 8(x9)
li x10, 0x89174aa3900c247
sd x10, 16(x9)
li x10, 0x2432e0025b979152
sd x10, 24(x9)
li x10, 0x78a8618d099dbdb9
sd x10, 32(x9)
li x10, 0x6cfb5a723aca4d79
sd x10, 40(x9)
li x10, 0x87b10fd517af2745
sd x10, 48(x9)
li x10, 0x32848ab9695ee81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x19, 31
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x8)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x15, 3
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x17, x17
fcvt.s.wu f20, x17, rne
csrrs x15, fflags, x0
fsub.d f20, f14, f18, dyn
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
fleq.s x19, f19, f18
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
fdiv.s f15, f17, f17, rup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919060
ld x16, 1(x10)
flt.s x14, f20, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x17, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rdn
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x20, 55
fadd.d f18, f17, f19, rup
csrrs x15, fflags, x0
fleq.s x18, f14, f17
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x20, (x9)
li x11, 2415919044
amoswap.w.rl x19, x16, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x15, f19, f17
csrrs x19, fflags, x0
li x9, 2415919056
amoand.w.aqrl x18, x16, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x16, 1019
fcvt.s.l f14, x19, rup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x18
c.subw x14, x13
li x11, 2415919043
sw x16, 16(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x18, x18
c.srai x15, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919058
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x17, (x9)
lui x13, 778240
max x18, x16, x17
li x2, 2415919069
c.lwsp x20, 16(sp)
lui x19, 126976
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x16, (x10)
li x9, 2415919033
fld f17, 0(x9)
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 51
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 22
c.subw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x14
fle.d x16, f19, f16
csrrs x13, fflags, x0
fltq.s x13, f16, f16
csrrs x19, fflags, x0
fmax.d f14, f15, f15
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x13
fsgnj.s f14, f17, f18
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x16, 0xfffe7
minu x14, x19, x14
fmin.d f20, f20, f15
csrrs x17, fflags, x0
li x12, 2415919053
amomaxu.d.aq x19, x18, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 57
fmin.d f14, f18, f17
csrrs x17, fflags, x0
xor x13, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x14, fflags, x0
li x12, 2415919041
amomax.d.aq x14, x18, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 4
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fmadd.s f19, f20, f13, f13, dyn
csrrs x14, fflags, x0
li x8, 2415919061
sb x15, 8(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f19, f15, f18, f18, rmm
csrrs x14, fflags, x0
fleq.s x20, f13, f17
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x19, x13, x15
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x10)
csrrs x15, fflags, x0
ctzw x17, x14
c.lui x19, 0xffffc
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x17, -861
sh2add.uw x18, x19, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x17, fflags, x0
c.lui x17, 0x16
li x11, 2415919064
amomaxu.w.aqrl x19, x16, (x11)
fdiv.d f13, f14, f14, rup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x8)
fminm.d f16, f19, f16
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x20, fflags, x0
ori x16, x18, 1203
slli.uw x20, x18, 41
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x19, x17
slli.uw x16, x16, 26
li x8, 2415919047
c.lw x15, 12(x8)
li x2, 2415919060
c.lwsp x13, 16(sp)
c.ebreak
li x8, 2415919071
amomaxu.w.aqrl x20, x16, (x8)
sra x19, x16, x19
li x11, 2415919036
amoxor.d.rl x13, x19, (x11)
fadd.s f18, f18, f18, rtz
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x20, x13
sh2add.uw x13, x18, x17
fle.d x13, f18, f18
csrrs x15, fflags, x0
andi x14, x16, 1277
srai x20, x20, 4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
max x14, x17, x14
li x10, 2415919056
ld x14, 15(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x15, x14, -1468
bexti x19, x17, 24
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919068
amoadd.d.rl x16, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x18, x18, x13
li x18, 8946423311626732429
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x18
fnmadd.s f15, f18, f13, f16, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh1add x14, x20, x19
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
fcvt.s.l f15, x15, rmm
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x16, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x17
li x10, 2415919072
amoand.d.aq x19, x16, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x20
fmaxm.d f17, f18, f15
csrrs x13, fflags, x0
fmaxm.s f17, f14, f17
csrrs x19, fflags, x0
srl x20, x14, x15
fence.i
fltq.d x17, f15, f13
csrrs x13, fflags, x0
sraiw x17, x17, 13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f13, f19, f17, f13, rmm
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x14, 42
fcvt.s.l f19, x17, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x13, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x20, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rne
csrrs x15, fflags, x0
fcvt.s.wu f13, x14, dyn
csrrs x17, fflags, x0
orc.b x18, x17
li x12, 2415919041
amominu.w.aq x17, x13, (x12)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 16(x12)
csrrs x15, fflags, x0
fcvt.s.lu f15, x14, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919065
fld f16, 10(x8)
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x18
fclass.s x20, f13
csrrs x14, fflags, x0
li x11, 2415919046
amoxor.d.rl x16, x16, (x11)
fcvt.lu.d x14, f14, dyn
csrrs x20, fflags, x0
divw x17, x18, x17
li x12, 2415919065
c.sd x14, 8(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x17, x16
c.slli x17, 28
fle.d x20, f20, f20
csrrs x19, fflags, x0
fence.i
c.li x20, 11
fcvt.lu.s x13, f20, rup
csrrs x14, fflags, x0
fsgnjn.s f19, f15, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919055
lh x14, 6(x12)
fmv.x.d x15, f13
csrrs x16, fflags, x0
li x11, 2415919039
amomax.w x19, x20, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x15
flt.s x17, f20, f15
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x13, (x8)
fcvt.l.s x14, f13, rtz
csrrs x19, fflags, x0
li x12, 2415919063
amoadd.d.aq x16, x16, (x12)
fcvt.d.s f15, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4898832615776993932 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1560072210925756321 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x16, x16
fleq.d x18, f14, f16
csrrs x15, fflags, x0
li x10, 2415919046
amominu.d.aq x13, x15, (x10)
lui x13, 901120
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
slt x18, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f19, f18, dyn
csrrs x17, fflags, x0
fmin.s f18, f13, f13
csrrs x17, fflags, x0
flt.s x18, f16, f15
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x14, 54
srl x17, x20, x19
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x17, (x9)
li x12, 2415919062
fsd f19, 11(x12)
csrrs x19, fflags, x0
fcvt.w.s x17, f15, dyn
csrrs x19, fflags, x0
fcvt.d.s f17, f15
csrrs x13, fflags, x0
bclr x19, x19, x18
addw x19, x19, x20
fminm.d f17, f13, f16
csrrs x13, fflags, x0
maxu x15, x13, x15
mulhu x13, x19, x19
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 4(x12)
sh3add.uw x16, x14, x20
fminm.s f20, f19, f13
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x17, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x17
xor x16, x16, x16
c.lui x19, 0x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x13, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x14, x16, x15
li x14, -7988794878001402327
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, cycle, x14
clz x15, x15
li x8, 2415919051
fsw f19, 12(x8)
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x16, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x14, -1504
bset x13, x17, x20
li x11, 2415919034
lw x16, 12(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x20, x17
mulhu x20, x14, x18
fmv.x.w x16, f18
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fence.i
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x15, x17, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
min x20, x17, x14
slli x20, x14, 57
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x20, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rmm
csrrs x16, fflags, x0
xor x17, x18, x13
remuw x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f17, f15, f17
csrrs x20, fflags, x0
andi x14, x13, 211
fcvt.l.s x19, f20, rmm
csrrs x18, fflags, x0
c.nop
sh2add.uw x13, x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 28
divu x20, x20, x20
li x9, 2415919065
amomin.w.aq x20, x18, (x9)
fcvt.w.d x20, f14, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
flt.s x16, f16, f20
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 49
csrrci x14, instret, 10
fence.i
addiw x17, x17, -1628
li x11, 2415919063
sh x13, 11(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x17, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 39
fence i, ow
ori x19, x19, -394
li x16, 1 # SDModel boundary_value: integer boundary operand
min x18, x16, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x16
fminm.d f13, f16, f15
csrrs x20, fflags, x0
fadd.s f19, f20, f18, dyn
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmaxm.s f14, f15, f13
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x17, x13
addw x18, x17, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x17
fence.i
c.xor x13, x14
li x12, 2415919068
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x18, (x12)
fleq.d x14, f16, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x14
li x10, 2415919055
fld f20, 13(x10)
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 2(x12)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x16, x16, 1484
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x2, 2415919038
c.ldsp x18, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x18, x17, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rdn
csrrs x16, fflags, x0
li x2, 2415919049
c.sdsp x19, 16(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 39
sltiu x18, x18, 1591
fence i, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f17, nan
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x13, f16, rup
csrrs x18, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
li x12, 2415919054
amomaxu.d.rl x19, x14, (x12)
divuw x15, x16, x15
sh1add x13, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
c.addiw x17, 29
fmv.x.d x13, f16
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x20, (x11)
bset x14, x20, x14
flt.s x15, f16, f13
csrrs x17, fflags, x0
c.ebreak
div x15, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x18, (x8)
mul x17, x14, x16
add.uw x17, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x14, x16
ori x13, x20, -1129
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x18, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919034
lhu x19, 10(x9)
li x9, 2415919069
amomax.d.aq x19, x16, (x9)
remuw x17, x16, x17
slliw x17, x19, 21
c.mv x16, x18
slt x18, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x16, (x11)
fminm.s f15, f15, f20
csrrs x17, fflags, x0
remuw x20, x16, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x14, x15
c.xor x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f19, f16
csrrs x13, fflags, x0
fsub.d f18, f15, f18, rdn
csrrs x19, fflags, x0
zext.h x20, x15
fnmsub.s f18, f14, f15, f15, dyn
csrrs x15, fflags, x0
feq.s x18, f14, f15
csrrs x15, fflags, x0
lui x18, 634880
slti x18, x20, 1351
fsgnjx.d f18, f19, f16
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
minu x16, x19, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x13
max x16, x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x17
ctz x14, x15
fmadd.s f20, f17, f17, f18, rmm
csrrs x18, fflags, x0
or x17, x13, x15
fround.s f19, f20, dyn
csrrs x19, fflags, x0
zext.h x16, x16
fsub.d f14, f18, f19, dyn
csrrs x20, fflags, x0
fcvt.wu.s x13, f14, dyn
csrrs x15, fflags, x0
fence.tso
c.slli x19, 49
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x15, fflags, x0
c.or x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
binv x18, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x16, x19, 3
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 59
li x12, 2415919063
c.sd x15, 8(x12)
li x12, 2415919062
fsw f17, 10(x12)
csrrs x14, fflags, x0
bclr x14, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remuw x17, x19, x18
remuw x14, x14, x18
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.and x15, x13
fcvt.s.d f19, f15, dyn
csrrs x19, fflags, x0
divu x14, x13, x13
fcvt.lu.s x18, f20, dyn
csrrs x14, fflags, x0
li x11, 2415919065
lw x20, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x20
bexti x17, x17, 54
fadd.d f19, f15, f19, dyn
csrrs x18, fflags, x0
fcvt.s.wu f19, x15, dyn
csrrs x15, fflags, x0
li x8, 2415919045
c.lw x13, 4(x8)
fminm.d f20, f19, f19
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 0(x11)
fnmadd.s f19, f13, f17, f16, rmm
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x14
zext.h x17, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x17, x17
li x9, 2415919034
amoand.d x13, x18, (x9)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 7(x10)
li x11, 2415919051
flw f20, 2(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f14, min
csrrs x16, fflags, x0
fmaxm.d f17, f19, f17
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
clz x14, x18
remu x18, x14, x16
slli x14, x19, 37
c.and x15, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x20, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
fclass.s x13, f13
csrrs x18, fflags, x0
fminm.d f17, f16, f15
csrrs x17, fflags, x0
li x8, 2415919051
flw f17, 8(x8)
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 14(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x14, x17, 864
fltq.d x18, f15, f14
csrrs x20, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x17, 553
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 9(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x18, (x11)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 10(x10)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f15, f14, f16
csrrs x13, fflags, x0
fmv.x.w x20, f19
csrrs x20, fflags, x0
li x10, 2415919050
fld f16, 13(x10)
csrrs x17, fflags, x0
fnmadd.s f15, f20, f14, f13, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rdn
csrrs x16, fflags, x0
cpop x17, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x20, x19, 324
slt x13, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x15, f17, rmm
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x17, 132
c.add x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x13, (x9)
remu x17, x17, x13
froundnx.s f17, f13, rdn
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x13
fclass.d x15, f17
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x13
fadd.d f17, f18, f15, dyn
csrrs x18, fflags, x0
c.mv x19, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 14(x9)
sext.b x20, x18
fmul.s f16, f20, f13, rmm
csrrs x14, fflags, x0
li x9, 2415919056
fsd f14, 15(x9)
csrrs x16, fflags, x0
li x8, 2415919064
amomin.w.aqrl x20, x17, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulw x15, x13, x17
fcvtmod.w.d x15, f16, rtz
csrrs x13, fflags, x0
remw x13, x13, x18
div x19, x19, x17
fclass.d x16, f13
csrrs x20, fflags, x0
fle.d x13, f15, f16
csrrs x16, fflags, x0
li x10, 2415919058
amoadd.d x18, x19, (x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x17
li x10, 2415919070
c.lw x13, 8(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x13, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
c.addi16sp sp, 16
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x15
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x12, 2415919055
sw x18, 11(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, dyn
csrrs x14, fflags, x0
li x8, 2415919047
amoadd.d.rl x18, x19, (x8)
sh2add x13, x19, x20
subw x13, x15, x14
fmax.d f16, f17, f18
csrrs x18, fflags, x0
slt x20, x13, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x13, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919058
lbu x16, 6(x10)
fmin.d f14, f15, f15
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
max x19, x20, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x18, x19
fminm.d f17, f20, f15
csrrs x17, fflags, x0
fcvt.w.d x19, f20, dyn
csrrs x14, fflags, x0
slt x14, x19, x15
fmaxm.d f20, f13, f19
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x15, x19
li x11, 2415919058
c.lw x13, 12(x11)
fcvt.d.s f19, f16
csrrs x14, fflags, x0
srl x15, x15, x20
fmaxm.d f19, f19, f14
csrrs x15, fflags, x0
li x8, 2415919032
sb x19, 15(x8)
fnmsub.d f18, f14, f16, f18, rup
csrrs x18, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 14(x11)
fmadd.d f16, f20, f16, f14, dyn
csrrs x16, fflags, x0
fsgnj.d f20, f19, f15
csrrs x18, fflags, x0
lui x17, 929792
fcvt.w.s x17, f17, dyn
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x16, (x10)
li x12, 2415919039
amoadd.w.aq x19, x14, (x12)
fsub.d f13, f13, f15, dyn
csrrs x14, fflags, x0
sltiu x17, x18, 1391
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x19, x14, x14
andi x13, x18, 398
fence.i
slli x15, x19, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x19
fmax.s f14, f14, f20
csrrs x19, fflags, x0
add x18, x20, x19
li x10, 2415919034
amoand.w x14, x20, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fmax.d f14, f14, f18
csrrs x16, fflags, x0
c.and x15, x14
c.srai x14, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x18, x18, 17
fcvt.d.w f17, x14
csrrs x16, fflags, x0
or x17, x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x16, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3545114102 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3903910934 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add.uw x19, x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x19, x20, -202
li x10, 2415919040
amoor.d.aqrl x16, x16, (x10)
csrrwi x13, time, 6
li x11, 2415919059
c.sw x14, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f17, x13
csrrs x19, fflags, x0
fltq.d x17, f15, f13
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x16, x18, x20
fsgnj.s f17, f17, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x2, 2415919040
c.ldsp x17, 0(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x17, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x20, (x9)
c.and x15, x15
sh2add.uw x14, x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rne
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 6(x8)
csrrs x15, fflags, x0
minu x14, x20, x13
mulw x20, x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x17, fflags, x0
fcvt.s.lu f18, x13, rmm
csrrs x18, fflags, x0
fmv.x.w x18, f16
csrrs x18, fflags, x0
c.li x17, 1
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x20, x17
fadd.d f18, f19, f20, rtz
csrrs x13, fflags, x0
c.srli x13, 3
c.nop
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
c.ebreak
remuw x18, x20, x15
divuw x17, x13, x14
li x10, 2415919068
amominu.d.aq x13, x13, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x20, x14
fcvt.l.d x15, f20, dyn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
max x18, x17, x17
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 4(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
binvi x16, x20, 5
add.uw x20, x20, x13
fsub.d f17, f17, f17, dyn
csrrs x17, fflags, x0
fnmadd.s f16, f17, f16, f16, rne
csrrs x14, fflags, x0
c.li x14, 22
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 38
li x10, 2415919066
c.sd x13, 16(x10)
fence.i
li x12, 2415919070
fld f19, 7(x12)
csrrs x16, fflags, x0
fnmsub.s f17, f17, f19, f16, rmm
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bext x14, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x17, (x9)
fence.tso
sltu x16, x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x20, x13, x18
fminm.s f20, f14, f20
csrrs x18, fflags, x0
divu x17, x15, x19
fleq.d x20, f13, f20
csrrs x13, fflags, x0
fmul.d f16, f19, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x19
max x14, x18, x14
fcvt.lu.d x20, f14, rne
csrrs x16, fflags, x0
li x8, 2415919034
amoadd.w.rl x18, x17, (x8)
srai x16, x15, 48
sllw x13, x14, x15
c.ebreak
c.lui x16, 0xfffe1
li x10, 2415919045
amoxor.d.aq x13, x17, (x10)
feq.s x13, f14, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f13, f18, f13
csrrs x18, fflags, x0
fence.i
addiw x19, x14, 1858
li x11, 2415919050
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x14, (x11)
fsgnjn.d f15, f13, f18
csrrs x16, fflags, x0
fdiv.d f16, f19, f17, dyn
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x19, -542
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x18, (x10)
li x10, 2415919054
amomax.w.rl x17, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x15, dscratch0, 0
li x9, 2415919066
amomaxu.d.rl x20, x17, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 664
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x17, f17, f19
csrrs x18, fflags, x0
li x9, 2415919066
amomax.w.aqrl x17, x13, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x18
li x11, 2415919037
amoxor.d.aq x18, x15, (x11)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 5(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x16
li x2, 2415919045
c.lwsp x17, 16(sp)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 13(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
fcvt.lu.s x16, f13, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x16, x19
fmin.d f14, f14, f19
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
fcvt.s.wu f14, x13, rmm
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x17, 42
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x20, x18, -1085
sub x16, x14, x20
c.lui x16, 0xffffd
fltq.s x18, f15, f13
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x13, x18, (x12)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x9)
remu x14, x14, x13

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