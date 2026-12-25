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
li x13, 0xbd6cde1d6a30888b
li x14, 0xb3b2c3923c1ff2c1
li x15, 0x28da1e5181d06d5d
li x16, 0xd389a5098ee45ac
li x17, 0x6a9d1d69a1109d03
li x18, 0xbe97561e2e1f83
li x19, 0x305b94590dbba7a
li x20, 0x63e0941b2b72eb30
li x8, 0xad891f1536713da
fmv.d.x f13, x8
li x8, 0xfdd5f7e15d519c1b
fmv.d.x f14, x8
li x8, 0x4a924802255336d8
fmv.d.x f15, x8
li x8, 0xd17e8de78dc1cff7
fmv.d.x f16, x8
li x8, 0x70dd7f20723878b1
fmv.d.x f17, x8
li x8, 0x7fe6d7b68498778f
fmv.d.x f18, x8
li x8, 0xbcff28d015980272
fmv.d.x f19, x8
li x8, 0xc92ba0a2f748f771
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfd19d9158bfe4f7d
sd x10, 0(x9)
li x10, 0x6fba7c07c7811c07
sd x10, 8(x9)
li x10, 0xcc4ee4f5c241d21d
sd x10, 16(x9)
li x10, 0xe3b57a31787f5a3f
sd x10, 24(x9)
li x10, 0x6c02e300c0053159
sd x10, 32(x9)
li x10, 0xc820a9b728867c58
sd x10, 40(x9)
li x10, 0xc145f84f47bb7a53
sd x10, 48(x9)
li x10, 0x84a729e9f1726246
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmax.s f15, f16, f13
csrrs x20, fflags, x0
fleq.s x17, f20, f16
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x10)
sh1add.uw x19, x19, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x18, x19, 680
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x12, 2415919065
fsd f13, 9(x12)
csrrs x15, fflags, x0
li x11, 2415919056
lhu x17, 7(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -1182
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 11(x11)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x16, x15, x18
li x12, 2415919066
fld f18, 16(x12)
csrrs x14, fflags, x0
sh1add.uw x13, x20, x13
sra x14, x16, x13
fcvt.wu.d x17, f19, rmm
csrrs x18, fflags, x0
li x9, 2415919048
amomin.d x16, x20, (x9)
c.addiw x15, -7
fmaxm.s f16, f20, f18
csrrs x16, fflags, x0
fle.s x14, f18, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919070
c.sd x13, 8(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
srlw x13, x18, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x13, x18, x13
li x10, 2415919036
c.sw x14, 16(x10)
bclr x15, x18, x18
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 1(x8)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x11)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x15
fle.d x17, f18, f17
csrrs x18, fflags, x0
xor x20, x14, x16
li x10, 2415919037
c.sw x13, 8(x10)
mulw x16, x20, x13
fcvt.s.l f20, x17, rmm
csrrs x17, fflags, x0
fcvt.d.lu f18, x16, dyn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x16, 30
c.li x17, 15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033
lwu x16, 3(x10)
fleq.s x19, f18, f19
csrrs x15, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x13, fflags, x0
feq.d x18, f17, f16
csrrs x16, fflags, x0
c.lui x13, 0xffff0
mulhu x17, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x13, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x14, x14, x18
fcvt.d.s f17, f18
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 9(x11)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x14, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x20, x13
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
srl x14, x19, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x17, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x15
li x8, 2415919052
amomin.w.rl x17, x20, (x8)
fltq.d x18, f14, f13
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 51
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x16
cpopw x19, x18
addiw x17, x19, -1643
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x18, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.w.d x19, f13, dyn
csrrs x16, fflags, x0
fence.i
fclass.s x19, f15
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x10, 2415919053
amomax.d.aqrl x16, x17, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
sub x18, x17, x20
divuw x20, x13, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x18, (x10)
fdiv.d f19, f20, f13, rup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f17, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
slt x17, x14, x18
c.li x14, 13
fcvt.s.w f20, x18, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x20
fmsub.s f17, f16, f18, f18, rne
csrrs x17, fflags, x0
fdiv.d f13, f13, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919061
amoor.d.rl x17, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919043
amoor.d.rl x16, x16, (x12)
maxu x19, x18, x14
li x2, 2415919036
c.ldsp x20, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x16, 1811
c.nop
or x16, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x12)
li x12, 2415919035
amoxor.w x20, x18, (x12)
c.addi16sp sp, 16
fnmadd.s f18, f16, f20, f20, dyn
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
c.li x17, 28
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 8
fleq.s x15, f20, f15
csrrs x13, fflags, x0
fsgnjn.s f13, f18, f14
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x16
li x12, 2415919069
sw x16, 14(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f17, f17, f15, rtz
csrrs x18, fflags, x0
mulhsu x18, x16, x18
fsgnjx.s f15, f15, f14
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
fnmsub.s f20, f13, f20, f18, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 32
fmul.d f19, f14, f16, rdn
csrrs x17, fflags, x0
li x8, 2415919032
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x14, (x8)
froundnx.d f13, f16, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3325852372115485285 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 305231339962483015 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh2add.uw x14, x13, x15
fnmadd.s f15, f17, f20, f19, rne
csrrs x17, fflags, x0
li x2, 2415919032
c.ldsp x13, 8(sp)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 4(x11)
sh1add x13, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f20, x15, rne
csrrs x14, fflags, x0
fence.i
remu x16, x14, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x14
fltq.d x15, f18, f16
csrrs x20, fflags, x0
ctz x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x14, (x11)
fcvt.d.w f15, x16
csrrs x17, fflags, x0
sext.h x16, x13
li x8, 2415919069
sw x20, 13(x8)
fle.d x16, f20, f19
csrrs x13, fflags, x0
li x11, 2415919040
amominu.w.aqrl x15, x19, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x16, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3018261970 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3911214823 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x19, f14, dyn
csrrs x19, fflags, x0
remu x17, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x20, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x14
fnmadd.s f18, f18, f18, f14, rmm
csrrs x19, fflags, x0
fsqrt.d f16, f16, rup
csrrs x13, fflags, x0
li x9, 2415919032
amomaxu.w.rl x17, x15, (x9)
mulh x18, x20, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x12, 2415919055
fsd f19, 3(x12)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 44
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x17, x18
ctz x17, x16
slli.uw x17, x16, 8
fmsub.s f20, f16, f15, f17, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x19, 55
srli x19, x13, 61
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x18
li x11, 2415919058
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x17, (x11)
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x17, f16, f19
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x17
fmin.s f20, f17, f14
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x19
slli x20, x17, 6
c.li x14, -26
fclass.s x19, f18
csrrs x14, fflags, x0
fltq.s x16, f16, f15
csrrs x15, fflags, x0
binvi x15, x17, 57
fminm.s f18, f18, f16
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x19
fcvt.s.d f19, f18, rdn
csrrs x15, fflags, x0
fence.i
sh3add.uw x14, x19, x19
xori x13, x14, -1430
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 12
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 4
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x16, 919
li x9, 2415919044
amomaxu.w.aq x17, x15, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f19, f19, f16, f15, dyn
csrrs x19, fflags, x0
addw x19, x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x19, x20, x14
li x10, 2415919048
amomaxu.d.aq x13, x17, (x10)
fsgnjx.d f19, f13, f14
csrrs x14, fflags, x0
fleq.d x16, f18, f17
csrrs x18, fflags, x0
fsqrt.s f14, f17, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x13, x17
mul x18, x19, x15
li x15, -1567621367620139084
csrrw x15, mtval, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x19, 53
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x16, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x18, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x16, x14
li x12, 2415919033
amoswap.d.aqrl x16, x14, (x12)
feq.s x19, f16, f16
csrrs x13, fflags, x0
c.li x18, 1
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f13, f13, f17
csrrs x16, fflags, x0
c.li x18, -8
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x16
fmadd.s f17, f17, f14, f15, dyn
csrrs x17, fflags, x0
mulw x16, x13, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
c.lui x18, 0x1d
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x13, -1301
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f15, f20, f13, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x18, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x20, fflags, x0
li x10, 2415919048
c.sw x15, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919037
lhu x18, 13(x12)
sll x14, x15, x18
li x12, 2415919061
li x15, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x15, (x12)
fleq.s x15, f18, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
fmul.d f19, f17, f13, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x14, x19, x16
fltq.d x18, f20, f14
csrrs x15, fflags, x0
fclass.s x20, f18
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x20
li x2, 2415919067
c.lwsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f19, f13, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x19, 184320
flt.s x17, f15, f19
csrrs x20, fflags, x0
slt x20, x15, x14
sub x14, x16, x16
fcvt.d.s f16, f15
csrrs x14, fflags, x0
fmadd.d f13, f20, f13, f17, dyn
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x17, fflags, x0
fminm.d f17, f15, f14
csrrs x16, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x15, x20
c.lui x16, 0xffff2
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 2(x10)
csrrs x18, fflags, x0
sllw x14, x16, x16
fle.s x18, f19, f18
csrrs x20, fflags, x0
andi x18, x19, -1686
slli x20, x13, 30
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 26
li x10, 2415919052
amoswap.d.aq x13, x15, (x10)
li x12, 2415919070
amoswap.d x16, x13, (x12)
li x20, -2888311657910640448
csrrw x17, mscratch, x20
li x10, 2415919048
amoor.d.rl x19, x13, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x17, x16
li x8, 2415919065
li x17, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x17, (x8)
fdiv.s f13, f13, f19, dyn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rdn
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 51
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rne
csrrs x20, fflags, x0
c.li x16, -32
and x15, x16, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919056
amoand.w.rl x14, x13, (x10)
sh2add x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919071
amoxor.d.aqrl x19, x19, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x19, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x15, f18, f18
csrrs x19, fflags, x0
fsgnjx.s f15, f13, f13
csrrs x20, fflags, x0
fsgnjx.d f19, f13, f20
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 12
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x14, fflags, x0
li x9, 2415919054
lhu x19, 14(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 1
c.srai x13, 46
li x8, 2415919035
sw x17, 6(x8)
fmv.w.x f13, x20
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x20, (x10)
fence irw, r
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x14
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1748255290 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1988609864 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rmm
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x19, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x18
min x15, x16, x18
li x12, 2415919067
lwu x14, 8(x12)
ctz x14, x19
fcvt.d.wu f15, x13
csrrs x17, fflags, x0
li x8, 2415919047
c.sd x14, 0(x8)
li x9, 2415919055
lb x14, 5(x9)
fence.i
li x9, 2415919057
li x13, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x20, (x9)
flt.s x15, f14, f13
csrrs x17, fflags, x0
fcvt.d.l f14, x20, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x15, x13, 1350
li x8, 2415919071
ld x15, 5(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rup
csrrs x20, fflags, x0
cpop x16, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x14
fsgnjn.d f20, f14, f14
csrrs x13, fflags, x0
fence.tso
ctz x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919037
amoxor.d.aq x13, x19, (x10)
remw x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919053
amoand.d.aq x13, x15, (x11)
li x2, 2415919037
c.lwsp x14, 0(sp)
sltu x19, x14, x19
sext.h x20, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x14, x17, 18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x15, x13
fli.d f17, 1.5
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 3
fmv.w.x f18, x18
csrrs x15, fflags, x0
c.xor x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rdn
csrrs x15, fflags, x0
c.slli x16, 60
c.add x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
srl x13, x19, x18
fli.s f20, 16.0
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x19
fmul.d f17, f18, f13, dyn
csrrs x13, fflags, x0
fround.d f14, f18, dyn
csrrs x14, fflags, x0
li x9, 2415919070
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x20, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add x18, x13, x18
sh1add x14, x16, x18
fsub.d f18, f20, f18, rdn
csrrs x20, fflags, x0
fence.i
flt.d x18, f20, f13
csrrs x20, fflags, x0
fence.i
bext x19, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fmv.d.x f17, x18
csrrs x14, fflags, x0
lui x16, 573440
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 8
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x18, (x12)
feq.s x16, f13, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 0(x10)
fsgnjn.d f14, f18, f17
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 2(x11)
csrrs x15, fflags, x0
feq.s x17, f17, f20
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 41
sh1add x16, x15, x16
li x11, 2415919041
sw x13, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
feq.s x17, f17, f17
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x12)
csrrs x18, fflags, x0
c.and x15, x13
binvi x14, x17, 40
fltq.d x16, f15, f17
csrrs x14, fflags, x0
flt.d x20, f17, f13
csrrs x16, fflags, x0
slt x15, x18, x18
addw x16, x16, x16
srliw x18, x13, 12
fdiv.d f13, f19, f17, dyn
csrrs x15, fflags, x0
fltq.d x16, f13, f18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x11)
li x2, 2415919066
c.swsp x15, 8(sp)
orc.b x20, x13
sh2add x18, x16, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x14, x19, 35
srl x18, x13, x14
fli.s f14, 0.625
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 7(x10)
ctz x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x18, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x19, -781
fcvt.l.d x14, f13, rne
csrrs x15, fflags, x0
mulhsu x18, x14, x16
c.mv x13, x13
fcvt.lu.d x16, f18, rdn
csrrs x17, fflags, x0
fcvt.d.l f19, x20, rne
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x17, x16, (x8)
fltq.d x20, f17, f19
csrrs x16, fflags, x0
cpopw x20, x14
fsgnj.s f13, f18, f18
csrrs x19, fflags, x0
fround.d f14, f13, rtz
csrrs x13, fflags, x0
li x11, 2415919043
amomax.d.aq x20, x16, (x11)
mul x19, x16, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x14
fence.i
c.srai x13, 16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 35
fcvt.d.l f13, x16, rmm
csrrs x17, fflags, x0
remu x20, x17, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
or x13, x20, x15
feq.d x13, f19, f16
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 36
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x19, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x10, 2415919063
amoadd.d x13, x18, (x10)
sext.b x15, x20
li x8, 2415919040
sh x19, 5(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2283800197504104199 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -600228675076372362 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x11)
csrrci x13, mscratch, 18
lui x18, 958464
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 13(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x14
li x11, 2415919051
amomaxu.d.rl x15, x13, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919064
amominu.w.aq x13, x16, (x11)
fmul.d f14, f15, f15, dyn
csrrs x20, fflags, x0
c.add x20, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18
slt x14, x18, x17
li x12, 2415919060
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f18, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x14, x15
subw x13, x20, x19
flt.s x17, f13, f14
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
clz x15, x18
li x11, 2415919054
li x19, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x13, f16
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x19, x18, 36
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x14, x20, 294
li x11, 2415919058
amominu.w.rl x20, x16, (x11)
fmin.s f17, f14, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x15, f13
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
binv x14, x13, x15
c.addw x15, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x16
fli.s f20, 0.875
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x9)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x19
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
fence or, ir
li x8, 2415919069
lwu x14, 6(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x16, x15
fcvtmod.w.d x17, f17, rtz
csrrs x14, fflags, x0
li x8, 2415919060
li x16, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltu x13, x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x18, x16, x13
c.li x15, -21
bclri x20, x17, 25
sh1add x13, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f20, f13, f15
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x15, (x11)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 12(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
addiw x13, x18, -1909
fsgnjn.s f14, f16, f19
csrrs x14, fflags, x0
li x10, 2415919049
flw f16, 4(x10)
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1127
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 10
add.uw x19, x19, x17
li x11, 2415919049
amomaxu.d.aq x17, x19, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rdn
csrrs x13, fflags, x0
ori x14, x16, -616
li x10, 2415919037
fld f17, 12(x10)
csrrs x20, fflags, x0
fltq.d x14, f20, f16
csrrs x17, fflags, x0
li x8, 2415919038
c.sw x13, 4(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x18, x19
li x9, 2415919055
amominu.w.aq x18, x16, (x9)
mulhu x15, x20, x14
li x11, 2415919058
fld f19, 16(x11)
csrrs x20, fflags, x0
c.and x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 62
fence.i
srli x16, x19, 46
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x19
fcvt.w.s x14, f18, rtz
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x16
li x11, 2415919070
sb x18, 10(x11)
lui x14, 217088
li x8, 2415919037
amoor.w x19, x16, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x19, (x11)
fmaxm.d f17, f14, f16
csrrs x20, fflags, x0
fcvt.l.d x15, f13, rtz
csrrs x13, fflags, x0
xor x14, x19, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -25
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 1231
li x9, 2415919042
amomin.d.rl x15, x20, (x9)
fcvt.s.lu f15, x15, rmm
csrrs x16, fflags, x0
fence.tso
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x12)
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x14
fminm.d f20, f20, f18
csrrs x15, fflags, x0
c.li x20, -32
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x16
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x18, x18
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 15(x12)
c.nop
li x8, 2415919071
fld f19, 14(x8)
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x16
fmax.d f16, f16, f18
csrrs x15, fflags, x0
remu x17, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x17, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f16, f13, f19
csrrs x19, fflags, x0
srliw x18, x17, 20
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 16(x8)
csrrs x19, fflags, x0
fround.s f17, f16, rdn
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrwi x13, dpc, 11
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x12)
c.ebreak
srai x15, x19, 25
fmv.d.x f18, x14
csrrs x16, fflags, x0
sext.h x17, x20
c.slli x20, 28
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x19, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 21
fcvt.l.s x17, f15, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x13, -17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x13, x15
li x12, 2415919053
c.sd x14, 8(x12)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 1.0
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x14, 26
li x9, 2415919049
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x20, (x9)
c.slli x17, 17
li x10, 2415919050
lwu x17, 11(x10)
srai x17, x16, 48
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x14, x14
fence.i
remuw x19, x14, x16
fcvtmod.w.d x20, f17, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x15, x17, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x17, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.b x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x15, x18
bclr x19, x16, x16
fmaxm.d f19, f18, f18
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x15, x14, x19
fadd.s f14, f15, f16, rtz
csrrs x13, fflags, x0
remw x16, x15, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rdn
csrrs x14, fflags, x0
fminm.d f20, f16, f14
csrrs x19, fflags, x0
fleq.s x16, f20, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
maxu x15, x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x13, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x18, x15
fclass.s x15, f18
csrrs x14, fflags, x0
li x8, 2415919042
amominu.w x15, x13, (x8)
li x8, 2415919034
lh x17, 9(x8)
li x2, 2415919057
c.sdsp x18, 0(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x19, x18
c.add x14, x19
add x16, x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x16, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 678
li x10, 2415919060
amomin.w.aqrl x18, x18, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f20, f16, f17
csrrs x13, fflags, x0
sh3add x19, x20, x15
fence.i
sh3add.uw x18, x19, x20
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x15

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