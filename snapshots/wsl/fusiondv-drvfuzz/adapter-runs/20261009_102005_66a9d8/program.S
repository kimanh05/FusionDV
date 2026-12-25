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
li x13, 0xd233fb4a4551040d
li x14, 0xd8f698f53770ad8e
li x15, 0xa52199cfa8da8253
li x16, 0xe26b01e6cb404040
li x17, 0x828fff463d18adfe
li x18, 0x1ddd63bfd9e4ad69
li x19, 0x92faf312d7072a0f
li x20, 0x26b89ff0978b5e72
li x8, 0x75e003060e754c48
fmv.d.x f13, x8
li x8, 0xa7020f711d19f83f
fmv.d.x f14, x8
li x8, 0x94d84b595bc544bb
fmv.d.x f15, x8
li x8, 0xb40519c20752b3de
fmv.d.x f16, x8
li x8, 0x47fe95ec199f802b
fmv.d.x f17, x8
li x8, 0x597712844d09eb3
fmv.d.x f18, x8
li x8, 0x8e1748909a3a264b
fmv.d.x f19, x8
li x8, 0xbc624aa6bef4c8e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93b5d96c49cb25bb
sd x10, 0(x9)
li x10, 0x68cd41e242f18c8c
sd x10, 8(x9)
li x10, 0xc918d0e56e1397c
sd x10, 16(x9)
li x10, 0x1ee903817d2f65ff
sd x10, 24(x9)
li x10, 0x29cf325d8304b5cb
sd x10, 32(x9)
li x10, 0x7a12a217d444f10d
sd x10, 40(x9)
li x10, 0xb8b59a3e3b98b6f5
sd x10, 48(x9)
li x10, 0x462d29d81b346e96
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f19, x13
csrrs x19, fflags, x0
c.srai x14, 21
bexti x18, x16, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 1640
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x20, x18, 152
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x15, x16
xor x17, x19, x14
orc.b x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x16, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 14(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2817623525072610544
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x17
froundnx.s f15, f15, rmm
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x17, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x17, f16, dyn
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x15, 23
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f18, f15, f17
csrrs x13, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x13, fflags, x0
c.add x20, x16
c.addi x20, 7
fli.d f16, 3.0
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -765104583296398813 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4335386823141526192 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 57
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x20, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f18, f19, f15
csrrs x15, fflags, x0
remw x13, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x18, x14
c.xor x14, x15
c.nop
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x19, x19
fcvt.wu.s x17, f17, rmm
csrrs x19, fflags, x0
minu x14, x14, x18
fnmsub.s f18, f20, f14, f16, rdn
csrrs x13, fflags, x0
li x12, 2415919051
c.sw x14, 0(x12)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 14(x8)
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x19
li x11, 2415919062
lw x19, 8(x11)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, rtz
csrrs x14, fflags, x0
bclri x17, x18, 39
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 50
li x9, 2415919070
sw x18, 11(x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
fcvt.w.s x17, f14, rup
csrrs x20, fflags, x0
fcvt.l.d x14, f13, rtz
csrrs x20, fflags, x0
fsgnjn.d f14, f18, f14
csrrs x15, fflags, x0
fcvt.s.w f17, x20, rdn
csrrs x20, fflags, x0
slti x16, x16, 1852
c.add x17, x15
li x8, 2415919041
amominu.d.aqrl x16, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.d x16, f17, dyn
csrrs x20, fflags, x0
c.or x14, x14
zext.h x17, x16
li x16, 4615442366872509756
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x16
ctz x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 40
fle.s x20, f17, f17
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x19, x16, 1385
divuw x13, x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh1add.uw x18, x15, x18
c.addi x19, -15
c.sub x15, x15
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x17, x18, x19
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 22
fadd.d f14, f16, f15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f19, f14, f19
csrrs x16, fflags, x0
fli.d f20, min
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x17, x17, x20
c.nop
c.nop
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 0
li x8, 2415919052
amomin.d.aq x19, x16, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fsub.d f20, f19, f16, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x16, x17, (x9)
fence iow, rw
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
div x19, x19, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f16, f13, rtz
csrrs x20, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x15, fflags, x0
li x10, 2415919048
lwu x13, 13(x10)
li x11, 2415919065
sw x16, 16(x11)
min x14, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x14, (x8)
fminm.s f17, f17, f19
csrrs x13, fflags, x0
fsgnj.d f19, f14, f14
csrrs x18, fflags, x0
bext x14, x19, x16
fle.d x18, f20, f14
csrrs x19, fflags, x0
c.mv x20, x14
li x11, 2415919036
lb x15, 16(x11)
fleq.d x17, f17, f15
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rdn
csrrs x17, fflags, x0
subw x13, x17, x15
fcvt.lu.s x14, f19, rdn
csrrs x19, fflags, x0
fle.d x14, f16, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x19, f18, f16
csrrs x16, fflags, x0
bclr x17, x13, x14
li x8, 2415919033
fsd f15, 16(x8)
csrrs x19, fflags, x0
li x9, 2415919038
amominu.d.aqrl x13, x20, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 0(x11)
srli x16, x14, 37
fminm.s f14, f20, f13
csrrs x14, fflags, x0
mulh x13, x15, x18
fminm.s f18, f20, f20
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 9(x10)
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x8, 2415919072
c.ld x14, 16(x8)
sll x20, x19, x13
fcvt.d.l f13, x16, rdn
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x18
sh2add x13, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 1
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 46
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x17, x18, x20
li x8, 2415919053
amominu.d.aq x13, x14, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x18, 1366
c.li x19, -8
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x15, x14
fcvt.s.w f19, x14, rtz
csrrs x20, fflags, x0
feq.s x13, f14, f18
csrrs x17, fflags, x0
li x2, 2415919065
c.ldsp x17, 16(sp)
li x9, 2415919041
amoswap.d.aqrl x17, x17, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x15
fsqrt.d f20, f20, rtz
csrrs x17, fflags, x0
li x12, 2415919047
amoxor.w.aq x13, x19, (x12)
flt.s x14, f14, f16
csrrs x20, fflags, x0
li x8, 2415919061
amoadd.w x19, x13, (x8)
bclr x13, x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rmm
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x15, x14
fcvt.s.lu f16, x14, rmm
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
fnmsub.d f18, f13, f20, f20, rmm
csrrs x19, fflags, x0
flt.d x19, f15, f16
csrrs x20, fflags, x0
li x9, 2415919063
amominu.w x14, x18, (x9)
sh2add x18, x18, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x16, fflags, x0
bclri x13, x17, 17
fence.i
slt x16, x19, x14
c.or x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x2, 2415919048
c.swsp x19, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x15, (x10)
fcvt.lu.d x15, f20, rtz
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x13, x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x15, (x12)
fleq.d x14, f17, f13
csrrs x13, fflags, x0
sllw x17, x13, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x16, fflags, x0
xori x16, x19, -997
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 3
sub x18, x19, x19
sraiw x20, x14, 2
fsgnjx.d f20, f18, f16
csrrs x15, fflags, x0
flt.s x15, f20, f20
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x19
divuw x16, x17, x15
c.andi x13, -7
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x13, 1854
fcvt.s.d f19, f15, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x14, fflags, x0
sh1add.uw x13, x17, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rdn
csrrs x13, fflags, x0
li x11, 2415919050
fld f16, 16(x11)
csrrs x18, fflags, x0
fltq.s x16, f17, f14
csrrs x19, fflags, x0
c.slli x16, 8
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x16, (x9)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 15(x12)
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 2(x8)
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 19
li x17, 0 # SDModel boundary_value: integer boundary operand
bext x14, x17, x20
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3267485447 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 885718725 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x17, x16, 52
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x15
li x2, 2415919070
c.sdsp x14, 0(sp)
fsub.d f15, f19, f19, rtz
csrrs x20, fflags, x0
sh2add.uw x20, x16, x16
fadd.s f14, f16, f19, rmm
csrrs x19, fflags, x0
fmsub.d f18, f14, f18, f16, rup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x18, x18
add x15, x20, x14
fltq.d x18, f16, f14
csrrs x20, fflags, x0
li x9, 2415919059
amominu.w.rl x13, x18, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 42
fsgnj.s f15, f19, f19
csrrs x16, fflags, x0
fcvt.d.wu f18, x14
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x14, x13
li x10, 2415919042
lw x17, 5(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f16, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f20, f19, rmm
csrrs x18, fflags, x0
sext.h x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x17, f17
csrrs x13, fflags, x0
fminm.d f19, f13, f17
csrrs x13, fflags, x0
froundnx.s f19, f16, rne
csrrs x20, fflags, x0
lui x13, 991232
addw x20, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x20, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x16, (x11)
li x11, 2415919070
amoor.d.rl x13, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x15, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x18, 49
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x17, (x8)
li x9, 2415919057
lhu x20, 2(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rdn
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x16, fflags, x0
fence.i
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 6
fleq.s x17, f15, f17
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 0(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 0(x8)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x16, f20, f15
csrrs x14, fflags, x0
sub x17, x13, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
c.lui x17, 0xc
fltq.s x13, f18, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x19, x20
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x12)
froundnx.d f20, f17, dyn
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f15, f19, f20
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rne
csrrs x16, fflags, x0
fence.i
fnmadd.s f13, f14, f14, f16, dyn
csrrs x17, fflags, x0
c.nop
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 9(x11)
csrrs x20, fflags, x0
min x15, x19, x13
fleq.d x17, f18, f19
csrrs x19, fflags, x0
fsgnjn.d f13, f17, f16
csrrs x16, fflags, x0
fence.i
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x17, 0xfffe1
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 53
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x9)
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x16, x17
fence.i
bclri x15, x20, 55
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 8(x9)
csrrs x13, fflags, x0
li x17, 13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x17
sltu x18, x20, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x16, 60
divu x20, x20, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -5
lui x14, 974848
fence ir, iw
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rup
csrrs x14, fflags, x0
xori x20, x16, -956
c.lui x18, 0x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
c.li x16, -25
fence.tso
fcvt.l.d x20, f13, dyn
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x13
srliw x14, x20, 20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 16(x9)
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x19, (x9)
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
feq.d x16, f15, f13
csrrs x14, fflags, x0
fcvt.wu.d x20, f16, dyn
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
li x8, 2415919043
amoand.d.rl x15, x18, (x8)
fcvtmod.w.d x13, f18, rtz
csrrs x15, fflags, x0
fcvt.wu.d x18, f13, dyn
csrrs x19, fflags, x0
orc.b x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x20
addiw x16, x19, -812
fadd.d f16, f16, f16, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.wu f20, x18, rtz
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x20, x14
fmin.d f16, f13, f19
csrrs x20, fflags, x0
li x10, 2415919063
fsw f20, 0(x10)
csrrs x13, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x11)
li x9, 2415919062
amominu.w.aq x16, x13, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x15, x18
li x15, 20
csrrw x20, fflags, x15
li x9, 2415919041
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x14, (x9)
c.li x15, 9
binv x14, x16, x20
li x8, 2415919068
li x13, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x18, (x8)
fence iow, iorw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
binvi x19, x20, 40
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x19, fflags, x0
fsgnjn.d f14, f14, f18
csrrs x14, fflags, x0
slli.uw x13, x18, 54
srl x17, x20, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x20, -679
fleq.d x18, f16, f14
csrrs x15, fflags, x0
li x11, 2415919036
fld f15, 12(x11)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x17
froundnx.d f19, f15, rdn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x16, x19
flt.s x13, f13, f18
csrrs x16, fflags, x0
fmul.d f16, f13, f19, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x13, f16
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x15, (x8)
and x20, x17, x18
li x9, 2415919037
lw x16, 1(x9)
divu x16, x19, x14
fsub.s f20, f13, f19, rmm
csrrs x13, fflags, x0
li x8, 2415919052
amoadd.w x13, x17, (x8)
li x12, 2415919046
amomax.w.rl x19, x19, (x12)
li x10, 2415919062
fld f18, 1(x10)
csrrs x19, fflags, x0
fence ir, rw
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x16, x19
fclass.d x14, f17
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x19, x19
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
min x20, x20, x15
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x19
div x16, x18, x14
ctz x13, x14
fence.i
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x20, (x9)
sh2add x19, x13, x19
mulhsu x15, x19, x20
subw x13, x18, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
and x16, x15, x17
c.add x19, x14
fnmsub.s f15, f16, f16, f16, rne
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 13(x11)
li x9, 2415919034
amoxor.w.aqrl x14, x17, (x9)
fle.s x19, f18, f13
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x13, x17
clz x16, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rne
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 4
fli.s f16, min
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 0(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x20, x19
minu x17, x15, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x20
li x9, 2415919037
amoswap.d x17, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x15, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
sh1add x18, x18, x15
froundnx.s f14, f19, dyn
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
fcvt.d.l f20, x18, rne
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x13
fence.tso
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x12, 2415919038
amoand.d.aqrl x18, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f15, x16, rup
csrrs x18, fflags, x0
fround.d f13, f14, rup
csrrs x15, fflags, x0
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 16(x12)
fnmsub.s f15, f16, f19, f14, rne
csrrs x20, fflags, x0
slt x15, x17, x19
cpopw x16, x15
li x11, 2415919065
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x17, (x11)
feq.s x13, f19, f19
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x9)
csrrs x19, fflags, x0
fleq.s x15, f17, f18
csrrs x13, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x18, fflags, x0
fsgnjn.s f15, f20, f16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x16, f16, rup
csrrs x19, fflags, x0
min x20, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
binvi x14, x15, 59
fltq.d x19, f16, f14
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 27
fminm.s f14, f17, f20
csrrs x15, fflags, x0
fcvt.lu.s x18, f13, rup
csrrs x15, fflags, x0
li x12, 2415919064
amoxor.d.aqrl x17, x13, (x12)
fcvt.s.wu f17, x17, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3998892998 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3816364709 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x19, 0x11
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x8)
li x11, 2415919068
amominu.d.rl x13, x20, (x11)
srai x13, x13, 15
c.xor x15, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x19, x13, x14
fadd.s f14, f17, f16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add.uw x20, x19, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x14
li x16, -7388484536140417182
csrrw x13, dscratch1, x16
fsub.s f15, f19, f18, dyn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x16, fflags, x0
fence.tso
slli.uw x14, x14, 3
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x13, (x9)
clzw x19, x13
fcvt.s.l f14, x16, rne
csrrs x16, fflags, x0
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x18, (x12)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
slliw x15, x15, 4
fminm.s f17, f16, f13
csrrs x16, fflags, x0
fcvt.lu.d x15, f15, rtz
csrrs x16, fflags, x0
fence.tso
divw x20, x20, x19
c.or x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 17
li x10, 2415919072
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x13
c.srai x14, 31
li x10, 2415919045
fsw f19, 8(x10)
csrrs x17, fflags, x0
c.addiw x14, 15
fleq.s x14, f19, f18
csrrs x16, fflags, x0
rem x13, x20, x19
csrrwi x20, time, 2
binvi x15, x13, 56
fmax.d f15, f20, f17
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x14
fence.i
li x10, 2415919059
lb x16, 10(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f18, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
fsqrt.d f16, f18, rtz
csrrs x19, fflags, x0
fadd.s f18, f16, f14, rup
csrrs x13, fflags, x0
fmin.d f15, f18, f16
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add x13, x20, x16
mulh x20, x15, x19
minu x15, x16, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x19, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x14, (x8)
fminm.s f13, f17, f19
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x18, x17, -1848
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add x15, x19, x16
li x8, 2415919042
amoand.w x14, x18, (x8)
bclr x14, x19, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x15, x19, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x20, x17, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x18
c.li x19, -19
bclri x15, x17, 14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x16, -1277
li x8, 2415919054
amominu.w.aq x14, x15, (x8)
fsub.s f20, f14, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
sllw x14, x17, x17
li x12, 2415919057
lw x18, 2(x12)
fnmsub.s f16, f18, f16, f16, dyn
csrrs x17, fflags, x0
fsgnjx.d f15, f20, f18
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rtz
csrrs x15, fflags, x0
fsgnjn.s f18, f13, f13
csrrs x14, fflags, x0
fnmadd.s f18, f14, f14, f19, rdn
csrrs x14, fflags, x0
fence.i
bseti x15, x14, 18
fsqrt.d f19, f17, rup
csrrs x14, fflags, x0
fence.i
lui x13, 36864
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x14
sh2add x16, x19, x20
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 14(x11)
c.addi16sp sp, 16
xor x19, x19, x17
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 10(x12)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x14, (x9)
fcvt.s.lu f20, x16, rdn
csrrs x20, fflags, x0
fmv.w.x f20, x20
csrrs x14, fflags, x0
li x10, 2415919071
ld x13, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x13, x20, -1228
li x20, -1 # SDModel boundary_value: integer boundary operand
minu x18, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
fltq.s x20, f20, f18
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x11, 2415919033
fsw f18, 0(x11)
csrrs x18, fflags, x0
li x11, 2415919039
amoswap.w.aqrl x18, x17, (x11)
fli.s f13, -1.0
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x18, f19, f15
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x13
fsgnjx.s f17, f16, f19
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 8(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 52
fdiv.d f13, f19, f13, rne
csrrs x16, fflags, x0
bexti x13, x14, 46
srl x14, x17, x18
li x9, 2415919042
amomax.w.aq x15, x20, (x9)
sltu x20, x14, x15
slti x17, x20, 801
fsgnjn.s f18, f17, f15
csrrs x14, fflags, x0
li x11, 2415919038
lh x16, 13(x11)
fltq.d x13, f15, f17
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmadd.d f13, f13, f17, f16, rmm
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x9, 2415919060
amoxor.w.aqrl x15, x17, (x9)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x11)
c.and x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rtz
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x18, (x8)
slt x20, x20, x15
sraiw x14, x14, 9
fence.i
li x11, 2415919035
amominu.w.aqrl x13, x13, (x11)
fcvt.w.s x13, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919065
amomaxu.d x18, x16, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x13
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 6(x9)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
fadd.s f16, f16, f16, dyn
csrrs x13, fflags, x0
fadd.s f14, f15, f19, dyn
csrrs x14, fflags, x0
fnmadd.d f20, f19, f19, f19, rup
csrrs x18, fflags, x0
fcvt.s.wu f15, x18, rtz
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rup
csrrs x17, fflags, x0
li x10, 2415919069
amomax.w.rl x15, x17, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fsgnjn.s f14, f15, f13
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, dyn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
add x19, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 33
li x2, 2415919054
c.sdsp x14, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x15, x19
srai x15, x18, 38
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x19, 163
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x15
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x14
li x9, 2415919067
amoxor.w x20, x16, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
min x20, x18, x18
li x2, 2415919047
c.swsp x17, 12(sp)
mulh x15, x16, x14
li x15, 70266934039872604
csrrw x16, dpc, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
and x16, x18, x19
li x12, 2415919057
sb x15, 6(x12)
li x9, 2415919035
amoadd.d x15, x17, (x9)
c.add x15, x16
fleq.d x13, f14, f15
csrrs x17, fflags, x0
li x10, 2415919046
amominu.w.aq x15, x17, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
c.srai x15, 9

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