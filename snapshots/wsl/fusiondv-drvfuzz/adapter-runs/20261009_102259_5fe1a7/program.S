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
li x13, 0xb21f5e5d7bc5065d
li x14, 0x671c13c7656ea183
li x15, 0x4800b6b2df00e0b1
li x16, 0x650dc16622dc400b
li x17, 0x85327f114a32f865
li x18, 0xfa7929de0ddac187
li x19, 0x33651c7a918b072f
li x20, 0xf050c13cfb9a92e3
li x8, 0x3da9f2fe91578d95
fmv.d.x f13, x8
li x8, 0x4488f1d0ec263eff
fmv.d.x f14, x8
li x8, 0x8c70b082875bd59f
fmv.d.x f15, x8
li x8, 0x6b75db4aa1eb1717
fmv.d.x f16, x8
li x8, 0xceea7179cca9d671
fmv.d.x f17, x8
li x8, 0x5fc68574398602d5
fmv.d.x f18, x8
li x8, 0xd646b8a4407e79ef
fmv.d.x f19, x8
li x8, 0xcac1bb11e811f610
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x197c34774cf69d13
sd x10, 0(x9)
li x10, 0xe95297db392622ce
sd x10, 8(x9)
li x10, 0x5983b7349b0a648
sd x10, 16(x9)
li x10, 0xeff4c2ab542625b5
sd x10, 24(x9)
li x10, 0x627053179af7ec4a
sd x10, 32(x9)
li x10, 0x238ae78d53de4327
sd x10, 40(x9)
li x10, 0xe67f6ec9e0cc997d
sd x10, 48(x9)
li x10, 0xa9bd036e6600a836
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -298
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x13, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
ori x15, x20, 970
li x19, 0 # SDModel boundary_value: integer boundary operand
max x17, x19, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x16, 1 # SDModel boundary_value: integer boundary operand
and x17, x16, x15
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x20, x15, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x14, x17, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
or x17, x20, x17
fli.d f13, 65536.0
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x18, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919035
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x19, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x13, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x14, (x11)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919063
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x17, (x12)
li x9, 2415919061
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x13, (x9)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x11)
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x20, x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x19, x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x19, x17, -1996
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x18, x15, 12
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
c.ebreak
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x13, x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -167
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f13, f15, f15, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x15, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x14, 5
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x17, 494
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 32
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x14, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x17, 1664
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x20, x14
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x14, x16, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fleq.s x17, f15, f17
csrrs x13, fflags, x0
li x8, 2415919043
li x15, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x15, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, -30
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x16, fflags, x0
li x12, 2415919039
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
lui x18, 983040
fmaxm.d f16, f18, f20
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x15, x17
fence.i
fmul.d f16, f15, f15, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x17, x19
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x13, x18
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 3(x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x15, x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 22
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 10
fltq.d x14, f19, f15
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x16, (x9)
fdiv.s f15, f19, f19, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 9(x12)
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 920236513 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1189669471 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 28
fminm.d f20, f19, f19
csrrs x14, fflags, x0
csrrci x17, dscratch1, 11
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
and x17, x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x17, x15, 32
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x17, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x18, (x11)
fmaxm.d f17, f20, f15
csrrs x16, fflags, x0
li x10, 2415919045
li x18, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x17, 53
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 63
fleq.d x17, f15, f15
csrrs x13, fflags, x0
fli.d f20, 0.375
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
max x15, x17, x19
fltq.d x16, f18, f15
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x13, x14, x18
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 3(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
fmsub.d f20, f20, f14, f14, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 49
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 26
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
srli x15, x18, 18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x18, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x19, x16, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 994
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 15(x8)
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x18, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x8, 2415919048
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x14, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x16, f20, f20
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x13, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x13, (x12)
c.nop
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1933
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 7(x8)
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x19, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x18, -1576
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 888016386 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1530640693 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x18, x18, x15
fleq.s x18, f14, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 24
fleq.d x15, f16, f19
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x15
fltq.s x13, f19, f16
csrrs x20, fflags, x0
csrrci x20, fflags, 6
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x16, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x13, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x15, -1744
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x13, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x9)
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x15
fleq.s x13, f16, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x19
fsgnjx.d f15, f14, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x20, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 41
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x17, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 27
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x16, (x9)
fmaxm.d f14, f16, f19
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x19, 11
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x13, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x20
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 8(x8)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 21
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 1(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 59
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f15, f14, f20
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x19, 1572
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x20, f17, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 55
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -7
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x19, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x15, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rdn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x17, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x19, x14, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x14, x14, x20
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x15, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x17, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x14, x20
fltq.s x17, f14, f15
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
fleq.s x19, f15, f19
csrrs x13, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 2(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 4(x10)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 8098140924292203096
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 14
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x17, x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x15, (x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 4(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x18, x14, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x19, x13, 345
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f20, f18, f18, dyn
csrrs x20, fflags, x0
csrrsi x16, instret, 18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 34
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x14, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x13, x14
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 8
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 52
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x15, (x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1717
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x15, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 56
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x20, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, -27
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x13, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 5(x10)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 9(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 4(x10)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 585916525816828405 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3718731392798512076 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 11
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x18, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f19, f16, f13, f13, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 26
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 5
fleq.s x20, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f17, f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x20, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x18, x16
fltq.s x20, f19, f18
csrrs x15, fflags, x0
fence.i
fmadd.s f20, f18, f18, f19, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x17, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, rtz
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x17
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x13, x15
fleq.d x14, f15, f20
csrrs x16, fflags, x0
fltq.s x17, f20, f14
csrrs x19, fflags, x0
li x10, 2415919056
li x15, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x10)
fle.s x17, f13, f13
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x18, (x11)
li x8, 2415919064
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x18, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add x13, x20, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x16, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 41
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -5
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 2
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x14, x15, x13
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x13, x14
fmax.s f16, f13, f13
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x20, 483
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 8(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x18, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x17, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x9, 2415919062
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x19, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x19, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x19, -1564
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x19, (x9)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x15, x20
c.nop
fltq.s x17, f13, f14
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 55
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x14, x20, 25
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x15, (x10)
fltq.s x20, f16, f14
csrrs x16, fflags, x0
fence.tso
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x17
fence.i
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 16(x10)
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x17, -1094
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x16, (x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x16, 56
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x18, x18
li x12, 2415919064
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x19, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x19, (x8)
fltq.d x18, f14, f19
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f14, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x20, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 15(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 28
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 14
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 5(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x20, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 8(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 10(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
max x19, x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x13, x20, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 3(x12)
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x14, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x17
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919062
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x16, (x9)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 13(x9)
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x17, x15
fli.s f14, 0.5
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x15, x13
li x10, 2415919042
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x13, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 14
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 3(x11)
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x17, 8
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x12)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 10(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x9, 2415919065
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x14, (x9)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1544
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x14, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x13, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x19, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 0(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
add x18, x17, x18
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rdn
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f19, f20
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x14, 55
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x13, (x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 22
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x16, x20
feq.s x17, f14, f14
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x20, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6468749427341929506 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1547248445714273851 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x17
fmsub.s f13, f19, f19, f18, rtz
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 3(x12)
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 29
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmin.d f16, f14, f14
csrrs x19, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x18, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x15, f14, f15
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -658
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, -1091
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x15
fmaxm.s f20, f14, f20
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x15, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x18
c.li x17, 8
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 6(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 41
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x19, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, 26
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x18, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x16, x13, 1954
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x15, f20, f14
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x16, x20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.s f19, f17, f18
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x20, 47
fmsub.d f14, f20, f14, f14, rne
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 8(x10)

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