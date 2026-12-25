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
li x13, 0xb9b81000347b6b3e
li x14, 0xf9e09d19fed784a2
li x15, 0xa7b8ce34ea2ceabd
li x16, 0x9a1a5f2396cec9f8
li x17, 0x13f778aa4749718f
li x18, 0x9905e49852b13d0f
li x19, 0x91694e1f46c5f7a0
li x20, 0x37bb0d1b3d13b197
li x8, 0x6342117ab5b636a1
fmv.d.x f13, x8
li x8, 0x1f0c527fb9ee12a6
fmv.d.x f14, x8
li x8, 0xcad5454778eed9ce
fmv.d.x f15, x8
li x8, 0xd45e2af517babb0c
fmv.d.x f16, x8
li x8, 0x83655bac6184992
fmv.d.x f17, x8
li x8, 0xf070f48e1aa6495e
fmv.d.x f18, x8
li x8, 0x753fd8ffb75c0847
fmv.d.x f19, x8
li x8, 0xedc0266d09bcf147
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x564e111b13fdc2df
sd x10, 0(x9)
li x10, 0x3d2c04fb6bbacc4
sd x10, 8(x9)
li x10, 0xd6e65b66887626eb
sd x10, 16(x9)
li x10, 0xc952466928567c7f
sd x10, 24(x9)
li x10, 0xc2aa7a08953f9dbf
sd x10, 32(x9)
li x10, 0xbe7caaeba39cf7ce
sd x10, 40(x9)
li x10, 0x74d733cfcfc3896f
sd x10, 48(x9)
li x10, 0xb2c413044b5f48ac
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x18, x15, (x11)
fadd.s f17, f15, f15, dyn
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x15, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x13, -1724
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x14, x18
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 14(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 10(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x18, (x10)
c.lui x20, 0xfffe2
c.lui x13, 0xfffef
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f13, f17, f13
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
fminm.d f20, f15, f14
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x8, 2415919034
li x15, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x20, (x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x15, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 8
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x16, (x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x14, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x20
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 2(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x17, f17, f18
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x9)
fmin.s f18, f15, f15
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f19, f17, f17, dyn
csrrs x18, fflags, x0
li x14, -3919057473173251370
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 30
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x14, x17, 45
li x11, 2415919068
li x20, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 7(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -1868
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f13, 1.5
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x16, x14
li x9, 2415919050
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x15, (x9)
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x18, f18, f19
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x14, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x20, (x11)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 5(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x19
fminm.s f18, f14, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x13, x19, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x11)
csrrs x13, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 6(x9)
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x14, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x17
fmaxm.s f20, f19, f14
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x18, -187
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919052
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x19, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 11
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fminm.d f18, f17, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 1023
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2073102382 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1425430037 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x14, f19, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1934
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence ior, ior
fmin.d f14, f18, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3224424422 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f19, f15, f14, f14, dyn
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 63
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 10(x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 14(x11)
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x19, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x18, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x15, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x19, x19, -1830
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x13, fflags, x0
fleq.d x18, f16, f16
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 0(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x17, x19, -599
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x18, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rne
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919049
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x14, (x10)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x11, 2415919049
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x13, x15
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x20, x20, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x15, 36
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x17, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 15(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x17
fence iw, i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x20, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x14, x14, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -8
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, dyn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, -2
fmaxm.s f13, f15, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 1
fmin.d f19, f15, f15
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x14, 6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x14, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x10)
fence ir, iorw
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 18
li x16, 8848964006203404478
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x15
csrrsi x20, instret, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
lui x19, 147456
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, -25
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x10)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 3(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rtz
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x19
fleq.d x18, f13, f19
csrrs x18, fflags, x0
fmadd.d f19, f17, f17, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919058
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x19, (x11)
li x12, 2415919046
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
fltq.d x18, f19, f16
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
fence.i
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 14(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x19, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 0(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x15, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x17, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x15
c.li x13, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x15, x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x15, x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x18, x18, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x18, (x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f18, 0.875
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x20, x20
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x20, f17, f15
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x19, 1570
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x18, 44
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xffffe
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x16, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 50
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6489591529000282889 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9029042714429018577 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919061
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x13, (x11)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
c.nop
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -3
lui x15, 126976
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x19, x13, 51
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 15(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x20
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x16, (x10)
fltq.s x20, f16, f14
csrrs x20, fflags, x0
fmsub.d f18, f17, f17, f16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x17, -1 # SDModel boundary_value: integer boundary operand
bext x16, x17, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x16, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x19, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, rmm
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x19, x13, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x18, (x8)
fnmadd.d f20, f20, f14, f14, dyn
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x13, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x18, x16, 34
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x18, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 7
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
lui x18, 888832
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x14, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rne
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, dyn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
fleq.d x16, f16, f14
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x19, (x10)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 12(x12)
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x20, 25
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rdn
csrrs x13, fflags, x0
fadd.d f20, f16, f16, rdn
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x8)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
lui x17, 630784
fleq.d x20, f18, f15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 15
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 1(x11)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 12(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x13, x16
fltq.s x20, f17, f13
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rne
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fltq.d x19, f19, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x14, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
li x20, 1 # SDModel boundary_value: integer boundary operand
or x17, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x16, x19, -875
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 13(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 9
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x13, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x18, (x8)
csrrwi x19, mtval2, 4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 2
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919070
li x13, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x14, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x14, x20
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 13(x8)
csrrs x19, fflags, x0
lui x15, 20480
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 13(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x16, x20
li x9, 2415919053
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x19, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f14, f13, f13, f20, rup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x13, 0xfffef
lui x14, 970752
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 36
fle.s x14, f15, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x16, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x13
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x14, x20, x20
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 1(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x19, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x17, (x8)
fltq.d x19, f14, f18
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x18, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x15
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x15, dcsr, 19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x19
fence.tso
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x8)
fleq.d x17, f18, f19
csrrs x19, fflags, x0
fli.s f17, 256.0
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x14, x13
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 9(x10)
csrrs x19, fflags, x0
lui x15, 69632
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x14, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x14, x13, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 72
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3090320664 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x20, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x13, -708
fmaxm.d f17, f19, f14
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -350
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 2(x9)
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f14, f17, f17
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 0
fltq.s x20, f17, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x16, (x10)
fleq.s x14, f13, f14
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x19
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x15, x18, -198
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x16, x19
fli.d f14, 1.5
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f20, 0.75
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x17, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 55
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x20, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x16, x20, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x16
li x10, 2415919056
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x16, (x10)
fle.s x15, f17, f17
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x18
fdiv.d f19, f17, f17, dyn
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 11(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x20, 10
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 16(x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 16(x8)
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x19, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 12(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x17, x19
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 9(x11)
fminm.d f19, f18, f18
csrrs x19, fflags, x0
fli.s f14, 0x1.0p-7
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 8(x8)
li x10, 2415919038
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x16, (x10)
c.ebreak
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x13, x18, (x9)
lui x20, 245760
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x18
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 25
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x12)
fltq.d x15, f18, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x17, x16, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 238587893227992734 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2958178412701385353 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x18, 0x14
fence.i
fleq.d x18, f20, f15
csrrs x18, fflags, x0
c.li x16, -30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -1933
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 59
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 1(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 16
lui x16, 761856
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 10(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 20
li x11, 2415919050
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x18, (x11)
c.lui x14, 0xfffe5
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x17
fli.d f18, 0.75
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x15, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x18, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 10(x12)
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x15, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x16, fflags, x0
fence.i
fsub.s f18, f15, f15, dyn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x15, x15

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