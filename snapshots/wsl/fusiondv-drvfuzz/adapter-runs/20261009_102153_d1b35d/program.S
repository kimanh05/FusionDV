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
li x13, 0x3b4f5ca1c236fb71
li x14, 0x656d2b68926788c2
li x15, 0xb8a724fbd6c48779
li x16, 0x9ae89792fda46e14
li x17, 0xe8183456d6010081
li x18, 0x91eafc545082c45a
li x19, 0xe05a6b5eb88f5b32
li x20, 0xca9fc75ee6f09103
li x8, 0xb6da5c0e2c468364
fmv.d.x f13, x8
li x8, 0x3fa94bfa2eb6895b
fmv.d.x f14, x8
li x8, 0x6b54e82eae4b2a16
fmv.d.x f15, x8
li x8, 0x835e33529b6ae121
fmv.d.x f16, x8
li x8, 0xcc12f2cacaa562c4
fmv.d.x f17, x8
li x8, 0x33e576390a1debf9
fmv.d.x f18, x8
li x8, 0x27ee9228dd156b2
fmv.d.x f19, x8
li x8, 0xd5d1ef083749d776
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa4a8370afe98342b
sd x10, 0(x9)
li x10, 0x58e779b40df9448f
sd x10, 8(x9)
li x10, 0xc1942a7216cf55d8
sd x10, 16(x9)
li x10, 0xec2347113037208a
sd x10, 24(x9)
li x10, 0xb6ea66b1a7c371ed
sd x10, 32(x9)
li x10, 0xdcd946b1f4d1ad5e
sd x10, 40(x9)
li x10, 0x9109146fb97cf94d
sd x10, 48(x9)
li x10, 0xe44def0575a7d338
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fclass.s x15, f20
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
mulw x13, x16, x19
andi x17, x16, -602
li x8, 2415919070
amoor.w.aqrl x19, x18, (x8)
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x15, (x9)
sll x14, x15, x13
fmsub.d f20, f13, f17, f18, rne
csrrs x17, fflags, x0
mulhsu x20, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
bexti x14, x20, 58
c.nop
and x19, x15, x13
li x11, 2415919064
amoxor.w.aq x19, x18, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919066
amoswap.w.aqrl x17, x19, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 27
fli.d f20, -1.0
csrrs x17, fflags, x0
xor x14, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x14, 6
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
sraiw x19, x16, 5
fminm.s f14, f19, f13
csrrs x13, fflags, x0
srl x19, x17, x19
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x14, x18
div x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x17, f20, dyn
csrrs x18, fflags, x0
sh2add x15, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rtz
csrrs x13, fflags, x0
sh1add.uw x14, x18, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x16, x19
li x11, 2415919052
fld f20, 9(x11)
csrrs x16, fflags, x0
fsqrt.s f17, f20, rup
csrrs x18, fflags, x0
fcvt.s.w f20, x18, rmm
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x17
li x8, 2415919056
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x19, 1718
sh3add x19, x14, x15
or x20, x13, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x18, -1705
sh1add.uw x13, x20, x16
min x13, x19, x15
divuw x16, x17, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x2, 2415919058
c.lwsp x15, 16(sp)
orc.b x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 61
c.and x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 0(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 10(x11)
mulhu x19, x18, x15
max x15, x17, x17
fmin.d f17, f16, f19
csrrs x15, fflags, x0
fleq.d x17, f15, f13
csrrs x15, fflags, x0
li x8, 2415919039
lb x18, 9(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x8)
csrrs x15, fflags, x0
li x10, 2415919036
ld x18, 5(x10)
li x11, 2415919043
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -25
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
fminm.d f19, f18, f14
csrrs x17, fflags, x0
fround.s f13, f13, dyn
csrrs x13, fflags, x0
orc.b x16, x16
addw x17, x16, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x19
fmv.w.x f18, x16
csrrs x14, fflags, x0
fsgnj.d f20, f13, f15
csrrs x20, fflags, x0
fltq.d x16, f17, f15
csrrs x20, fflags, x0
mulhsu x18, x16, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x16
fcvt.w.d x16, f14, rne
csrrs x13, fflags, x0
addw x13, x18, x17
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 5(x9)
csrrs x17, fflags, x0
fli.d f13, 256.0
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x17, fflags, x0
fsub.d f17, f19, f15, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x17, x19, (x10)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 5(x9)
clz x15, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f18, f19, rtz
csrrs x13, fflags, x0
fcvt.wu.s x20, f19, rmm
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 4(x9)
srliw x14, x18, 30
sub x19, x20, x13
fsgnj.s f14, f14, f19
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
c.andi x14, -19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919072
lwu x18, 11(x8)
li x12, 2415919045
c.ld x15, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x20
li x9, 2415919053
amomaxu.d.aqrl x17, x18, (x9)
li x10, 2415919039
c.sd x15, 0(x10)
fmul.s f14, f15, f19, rup
csrrs x19, fflags, x0
remu x17, x18, x13
li x12, 2415919045
amomaxu.w.rl x17, x17, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, dyn
csrrs x18, fflags, x0
fence.i
li x2, 2415919069
c.lwsp x20, 0(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x17, x18
divu x13, x19, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x18, -264
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f15, x20, rup
csrrs x19, fflags, x0
clzw x20, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x19, 1972
c.mv x20, x20
li x12, 2415919032
amominu.d.aqrl x13, x16, (x12)
fli.s f14, 0x1.0p-15
csrrs x20, fflags, x0
zext.h x13, x18
bext x20, x15, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x20, x16, x14
fclass.d x18, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
c.li x20, 10
fmax.s f18, f18, f16
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 59
li x10, 2415919065
c.sw x15, 0(x10)
fleq.s x17, f14, f17
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 786586858 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919068
c.ldsp x18, 0(sp)
li x10, 2415919055
amoxor.d x20, x18, (x10)
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x18, f20, f20
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x20
li x8, 2415919065
lbu x18, 1(x8)
fleq.s x16, f16, f15
csrrs x20, fflags, x0
li x8, 2415919059
amominu.d.aq x16, x13, (x8)
li x10, 2415919045
lwu x20, 9(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x17, (x11)
c.ebreak
li x12, 2415919066
amoand.d.rl x19, x20, (x12)
fmsub.s f20, f19, f18, f16, rup
csrrs x17, fflags, x0
li x9, 2415919041
lw x18, 5(x9)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 2(x8)
li x11, 2415919068
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x16, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x18, x20
binvi x20, x13, 53
sraw x19, x17, x20
fmax.d f17, f17, f13
csrrs x17, fflags, x0
fcvt.d.s f19, f17
csrrs x13, fflags, x0
li x10, 2415919045
lhu x18, 15(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 48
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x16
c.li x14, 13
fleq.d x14, f20, f14
csrrs x14, fflags, x0
li x11, 2415919071
c.ld x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x9, 2415919052
amomaxu.w.rl x18, x13, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x18, x14, -584
fmaxm.s f13, f15, f14
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919034
lwu x14, 14(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x17, x16
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 640240909768218623 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4323590891843965492 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x17, 806912
mul x16, x15, x20
fcvt.w.d x15, f13, rup
csrrs x13, fflags, x0
fmaxm.d f17, f19, f18
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 0(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rdn
csrrs x14, fflags, x0
clzw x16, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x13, -100
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
cpopw x14, x16
fdiv.s f17, f18, f17, rne
csrrs x20, fflags, x0
fsub.d f15, f13, f20, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4284340446 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x14, x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 937
li x11, 2415919068
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x11)
li x2, 2415919035
c.sdsp x16, 0(sp)
or x17, x19, x19
sltu x15, x19, x13
fence ior, i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f17, x13
csrrs x13, fflags, x0
fcvt.d.s f15, f13
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x16, f14, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x19, f15, f19
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x15, (x8)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x15, fflags, x0
fcvt.s.d f14, f17, dyn
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 15(x11)
fleq.s x19, f17, f20
csrrs x17, fflags, x0
li x8, 2415919072
sd x20, 11(x8)
fence.tso
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
c.subw x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f15, f15, f15
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
sh3add.uw x13, x20, x14
fence.i
fmin.d f19, f15, f15
csrrs x20, fflags, x0
csrrwi x18, time, 15
fcvt.wu.s x20, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919034
fld f20, 12(x12)
csrrs x14, fflags, x0
fmadd.s f20, f14, f18, f16, rmm
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f13, x15
csrrs x17, fflags, x0
fcvt.l.d x18, f14, dyn
csrrs x13, fflags, x0
fcvt.d.s f19, f16
csrrs x15, fflags, x0
sltu x18, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
binv x20, x13, x18
srliw x14, x20, 9
add x15, x15, x19
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x20, x14
li x12, 2415919065
amoand.w x18, x19, (x12)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 2(x11)
fence.i
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1802539410 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2081073966 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x20, f13
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x15, (x9)
fence.i
fmaxm.d f15, f20, f14
csrrs x19, fflags, x0
fsub.d f15, f16, f18, dyn
csrrs x14, fflags, x0
fmin.s f17, f18, f17
csrrs x15, fflags, x0
fmax.s f18, f19, f20
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 3(x12)
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 6
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x19, dyn
csrrs x17, fflags, x0
fcvtmod.w.d x16, f14, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x20, x18, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x10, 2415919034
c.sd x13, 8(x10)
minu x17, x13, x16
fence.tso
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 1(x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x18
fsgnj.d f20, f15, f17
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
binvi x20, x15, 3
fsub.s f17, f14, f14, rup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x15, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x20
li x8, 2415919069
fld f20, 11(x8)
csrrs x19, fflags, x0
li x11, 2415919058
amoadd.d.aq x13, x19, (x11)
li x11, 2415919065
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x11)
c.ebreak
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
fclass.s x16, f19
csrrs x13, fflags, x0
c.nop
li x11, 2415919055
amominu.w x13, x13, (x11)
addiw x14, x14, -1843
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, rdn
csrrs x20, fflags, x0
c.srli x14, 45
orc.b x19, x15
sh3add.uw x15, x18, x20
sh2add x18, x15, x15
fence.tso
li x8, 2415919053
sb x14, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x20, x20
lui x15, 569344
fnmsub.s f14, f15, f15, f19, rtz
csrrs x19, fflags, x0
div x18, x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x17
sh1add x14, x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
mulhu x14, x14, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x20
fcvt.s.wu f17, x17, rup
csrrs x18, fflags, x0
fmsub.s f16, f17, f16, f16, rup
csrrs x15, fflags, x0
c.slli x17, 19
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x19
fcvt.d.s f20, f14
csrrs x17, fflags, x0
fle.s x13, f15, f17
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 2(x12)
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2290732969527359372 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919039
amoor.d x17, x15, (x10)
li x8, 2415919055
amoand.w.aqrl x17, x13, (x8)
li x9, 2415919072
lw x18, 15(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f17, f15, f13
csrrs x19, fflags, x0
fence.i
c.srli x13, 47
fcvt.d.l f19, x14, rup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 16(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x17, x14
fsgnj.d f17, f16, f16
csrrs x13, fflags, x0
fcvt.s.lu f16, x15, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x16, x20, x15
sll x17, x20, x18
remu x14, x20, x13
li x12, 2415919041
ld x17, 1(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x16, -1737
bexti x18, x17, 41
li x9, 2415919044
amominu.d.aq x18, x16, (x9)
fence.i
c.subw x13, x15
li x12, 2415919064
sb x18, 1(x12)
subw x17, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x16
mulh x16, x14, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x14, (x11)
csrrsi x20, instret, 24
fcvt.l.s x15, f20, rup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x18, x17, x19
c.lui x13, 0x4
li x8, 2415919059
amomax.w.aq x18, x15, (x8)
fnmsub.s f16, f15, f16, f19, rmm
csrrs x20, fflags, x0
fence ir, ir
fmin.s f19, f19, f18
csrrs x15, fflags, x0
ctz x20, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x15, fflags, x0
fleq.s x16, f17, f17
csrrs x20, fflags, x0
li x8, 2415919051
amoswap.d.aq x18, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
fsqrt.s f17, f19, rdn
csrrs x16, fflags, x0
fmax.d f17, f18, f16
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
add x20, x16, x16
rem x19, x13, x18
fli.s f13, 0x1.0p-3
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x10)
fltq.d x18, f20, f19
csrrs x17, fflags, x0
bseti x16, x16, 40
fsgnj.d f17, f13, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x15, x16, x15
fcvt.lu.s x20, f19, rdn
csrrs x15, fflags, x0
li x8, 2415919067
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x13, 503808
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
max x13, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x14, x19, -1040
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x16, (x12)
fmaxm.d f19, f15, f14
csrrs x14, fflags, x0
li x10, 2415919056
lbu x18, 6(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x20, x13, x20
li x12, 2415919034
sb x15, 9(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919042
c.lwsp x14, 12(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x18, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x15, x14
li x8, 2415919038
amoswap.w.aqrl x15, x15, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x17
fence.tso
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 12
fcvt.wu.s x15, f20, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1253283315052592955 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f19, f20, f18, f15, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x13
flt.d x13, f18, f20
csrrs x19, fflags, x0
li x11, 2415919033
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x13, (x11)
li x9, 2415919058
lh x16, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919043
lbu x14, 15(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x14, x19, x18
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x15, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x18, -8
c.sub x14, x13
c.addw x15, x13
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919055
c.sdsp x15, 0(sp)
c.and x14, x14
c.and x14, x15
c.nop
fdiv.d f17, f17, f19, dyn
csrrs x20, fflags, x0
fence.i
fence.i
fsqrt.s f18, f16, rdn
csrrs x13, fflags, x0
li x8, 2415919068
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x19, (x8)
srlw x19, x19, x13
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 8(x9)
c.nop
remw x18, x19, x15
bset x14, x17, x13
li x2, 2415919066
c.lwsp x13, 12(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
and x19, x18, x15
li x9, 2415919043
amoor.w.rl x20, x19, (x9)
ctz x13, x16
li x11, 2415919044
amominu.w.aq x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x16, (x10)
srl x13, x13, x20
sh2add x17, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x18, 17
andi x16, x19, 670
li x10, 2415919055
flw f15, 4(x10)
csrrs x16, fflags, x0
sra x17, x14, x15
fle.d x15, f16, f16
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sh2add.uw x16, x16, x18
addi x18, x20, -915
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x19, (x8)
c.andi x15, -30
sext.h x16, x13
li x11, 2415919051
ld x17, 15(x11)
fsgnjx.d f18, f13, f20
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x20, -438
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x19, fflags, x0
binv x15, x14, x13
fsqrt.s f14, f13, rtz
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x19
bext x18, x20, x18
max x20, x13, x16
fcvt.w.d x14, f18, rtz
csrrs x16, fflags, x0
bclri x17, x14, 8
li x9, 2415919034
amomin.d.aqrl x13, x19, (x9)
li x8, 2415919068
amoadd.d.aq x13, x20, (x8)
fence.i
c.xor x14, x14
remu x19, x20, x17
fminm.d f17, f19, f13
csrrs x13, fflags, x0
c.nop
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 3(x8)
csrrs x13, fflags, x0
fmul.d f20, f17, f15, dyn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x16, fflags, x0
li x10, 2415919041
amoand.d.rl x17, x15, (x10)
fminm.d f13, f13, f14
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 14(x8)
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
mulhu x15, x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x13, -141
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
sh1add.uw x15, x18, x17
c.and x13, x14
c.addiw x18, 6
fmadd.s f17, f20, f14, f14, dyn
csrrs x17, fflags, x0
fminm.d f14, f16, f13
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x19
fence.i
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x17
li x10, 2415919036
amoadd.w.aqrl x13, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f18, f19, f20
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmin.s f15, f19, f17
csrrs x17, fflags, x0
li x10, 2415919061
fsd f20, 10(x10)
csrrs x15, fflags, x0
bexti x15, x20, 50
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3586332946 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1786356375 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919047
ld x18, 6(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x19, (x12)
fmin.s f17, f13, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
fmv.d.x f13, x16
csrrs x15, fflags, x0
li x12, 2415919034
amoor.d.aqrl x14, x13, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rne
csrrs x18, fflags, x0
fadd.s f15, f19, f18, dyn
csrrs x20, fflags, x0
ctzw x17, x16
fmaxm.d f18, f18, f19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x20, fflags, x0
c.li x17, 27
clzw x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.d x13, f18
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 14(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
srl x20, x14, x18
max x17, x18, x15
fsgnjn.s f16, f14, f18
csrrs x14, fflags, x0
fle.d x18, f15, f19
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsgnj.d f13, f16, f19
csrrs x14, fflags, x0
li x8, 2415919041
lhu x20, 0(x8)
addw x14, x18, x17
srliw x18, x17, 26
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x17, (x11)
fcvt.lu.s x18, f18, rmm
csrrs x13, fflags, x0
fle.s x14, f19, f14
csrrs x14, fflags, x0
fcvt.wu.d x16, f17, rne
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 32
and x14, x17, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919042
lw x19, 5(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x15, x19
li x2, 2415919032
c.swsp x13, 12(sp)
fmin.s f15, f16, f20
csrrs x17, fflags, x0
fleq.d x14, f19, f13
csrrs x17, fflags, x0
fcvt.d.s f18, f13
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x15, x15, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x18
fround.d f13, f18, dyn
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x9)
c.mv x15, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x18, x14
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x13, x16, x16
fsgnjx.d f18, f14, f20
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 35
li x2, 2415919061
c.lwsp x16, 0(sp)
csrrsi x16, cycle, 25
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 55
minu x20, x14, x16
c.addi16sp sp, 16
c.and x15, x13
c.nop
lui x16, 929792
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x16, (x12)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 14(x9)
fence.i
froundnx.s f19, f17, rdn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x17
fround.d f17, f14, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x17, f13, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rmm
csrrs x13, fflags, x0
divu x13, x14, x14
flt.d x14, f13, f20
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x13
fsgnj.d f18, f20, f15
csrrs x14, fflags, x0
clzw x17, x15
fadd.s f19, f18, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x15, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x16
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 10(x10)
li x11, 2415919039
ld x18, 0(x11)
sraiw x17, x20, 1
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x18, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x19, x19, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
max x17, x17, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x12)
csrrs x15, fflags, x0
fcvt.d.l f15, x15, rdn
csrrs x19, fflags, x0
fence.tso
li x9, 2415919049
amomax.d.rl x15, x16, (x9)
sra x17, x18, x14
li x9, 2415919055
ld x13, 12(x9)
bset x13, x18, x20
fmaxm.d f14, f20, f17
csrrs x20, fflags, x0
fcvt.s.d f16, f15, dyn
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x18
fcvt.l.d x13, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919071
lwu x15, 16(x8)
fmax.s f20, f18, f15
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, dyn
csrrs x15, fflags, x0
srai x19, x18, 45
li x2, 2415919036
c.swsp x19, 0(sp)
li x14, 3839948020265638349
csrrs x16, time, x14
or x16, x19, x16
fmax.s f19, f15, f13
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x15, x19, -1935
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x17, x16, x20
fsqrt.s f16, f18, dyn
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 9
sh1add x15, x19, x20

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