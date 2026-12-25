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
li x13, 0x7498d76378bd761e
li x14, 0x30d7d8d1756fe2a0
li x15, 0x9f2b6eed38c21600
li x16, 0xd5694a4ae854169e
li x17, 0x3ca24dace38d51c0
li x18, 0x923f3b2f96e1a09f
li x19, 0x3edae282794a0667
li x20, 0x2d67e6dcae86b7ac
li x8, 0xffe0b5ebd2649dae
fmv.d.x f13, x8
li x8, 0xfd7d80d5953afe16
fmv.d.x f14, x8
li x8, 0x9ecaa0163992791a
fmv.d.x f15, x8
li x8, 0xc3b07c183bd0f04a
fmv.d.x f16, x8
li x8, 0x4a441a429f3d380d
fmv.d.x f17, x8
li x8, 0x4ff07f050858d4b4
fmv.d.x f18, x8
li x8, 0x42e6e9b621e1b4d3
fmv.d.x f19, x8
li x8, 0x453b738b9f40d0a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc3810b319d10fea7
sd x10, 0(x9)
li x10, 0x8ac0f351c0c4b1d3
sd x10, 8(x9)
li x10, 0x11a75f7b14e710e1
sd x10, 16(x9)
li x10, 0xa65588649b133948
sd x10, 24(x9)
li x10, 0x85df04f6ef0bca12
sd x10, 32(x9)
li x10, 0x8d1164a4b8867c3e
sd x10, 40(x9)
li x10, 0x13c6e1975c2826ba
sd x10, 48(x9)
li x10, 0x950ee3ca65715bdf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 1
lui x14, 712704
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x19, (x8)
fminm.s f17, f18, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919053
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x13, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x19, fflags, x0
fmaxm.s f18, f15, f20
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 13(x11)
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f13, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2541027808 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2965391517 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f18, f20, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x14, x14
csrrwi x14, mtval, 24
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 10(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x13, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x13, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
fnmadd.s f13, f17, f17, f15, rup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x20
flt.d x19, f20, f20
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 12
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x19, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x20, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x15, (x12)
csrrci x20, frm, 24
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, dyn
csrrs x16, fflags, x0
li x16, -7898578052324034125
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x17, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x16, (x10)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1966
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f17, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 18
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x17, x20
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x13, x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 8
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x12)
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 6(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x16, 8
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x18
li x9, 2415919066
li x18, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x16, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x14, (x10)
li x10, 2415919034
li x20, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x20, (x10)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2965339088730814487
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch0, x15
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 6(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x20, 52
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
fadd.s f15, f14, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x15, (x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1535
fence.tso
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 15(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x17, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x17, (x10)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 11(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x14, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 45
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x15, 565
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 41
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x19, x20, 838
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x19, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, 343
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2415919035
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x20, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f18, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 10
fence.i
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x19, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x14, x18
c.lui x14, 0xffff3
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 11(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x14, x13, x13
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x14, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x20, -1644
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 59
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x14, (x10)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x16, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f14, f14, f16
csrrs x18, fflags, x0
fleq.s x16, f15, f16
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 14(x8)
fence.tso
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 34
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 16
fleq.d x18, f18, f19
csrrs x14, fflags, x0
fleq.s x20, f17, f18
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 14(x12)
csrrs x14, fflags, x0
fminm.s f16, f14, f17
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add x19, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3814664692 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2650027570 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 8(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f19, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 35
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x16, 1782
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x19, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x20, 546
li x20, 0 # SDModel boundary_value: integer boundary operand
min x17, x20, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -633
li x14, 0 # SDModel boundary_value: integer boundary operand
and x14, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x18
li x9, 2415919034
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x19, (x9)
fltq.d x13, f18, f19
csrrs x20, fflags, x0
fmsub.d f19, f17, f17, f15, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x19, x15, 41
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x17, 33
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 1(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 7
c.lui x18, 0x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 7
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x10)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x16, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 28
c.ebreak
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x19
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x13, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x18, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 7
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x19, x17, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 55
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x19, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 2
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x19, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x14, -1586
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3810112048190421251 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7922260996753497788 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
and x14, x17, x19
lui x20, 389120
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x19, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x16, x19
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence iw, ir
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rtz
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x16, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x16, x16
csrrsi x14, time, 26
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 58
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x17, x19, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f19, f20, f16, f16, rne
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x20, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x17, fflags, x0
fence.tso
fminm.d f13, f15, f13
csrrs x15, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x20, x17, -1349
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x18, x13, 1238
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x19, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 6(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rne
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x20, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 4
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x19, x18, -1429
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rtz
csrrs x17, fflags, x0
li x15, 64738434387768932
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x15
li x8, 2415919069
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x14, (x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x16, x17
fmaxm.s f15, f20, f18
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919048
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x15, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 20
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x17
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 13(x9)
fltq.s x19, f15, f13
csrrs x19, fflags, x0
fmaxm.s f19, f19, f17
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 45
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 8
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 14(x11)
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x14, x18, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rne
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 31
fmaxm.d f14, f16, f13
csrrs x20, fflags, x0
c.ebreak
li x19, 0 # SDModel boundary_value: integer boundary operand
clz x19, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.lui x19, 0x12
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -30
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919043
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x16
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 3(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x20
c.ebreak
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x14
fsgnjx.s f16, f13, f13
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 12(x11)
csrrs x17, fflags, x0
fence ow, ir
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x15
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x15, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x15
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x13, fflags, x0
c.lui x19, 0x11
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 12(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fleq.d x19, f14, f14
csrrs x15, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x14, 43
fmul.d f17, f14, f14, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrwi x17, instret, 24
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 19
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x14, (x10)
c.lui x15, 0xfffe2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x15, x17, 38
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x15, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 9
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x17, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 1
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x19, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x17, mtval2, 10
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x18, f18, f19
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x17
li x10, 2415919041
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x16, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x13, x18, 567
li x11, 2415919046
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
min x16, x13, x14
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, rdn
csrrs x18, fflags, x0
fltq.s x19, f19, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rmm
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x15, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x15, 55
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x17, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x19, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x18, x20
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
add x20, x14, x16
fli.d f15, 2.5
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rup
csrrs x20, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 12(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, -21
li x11, 2415919034
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x13, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -31
fence irw, ir
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
li x8, 2415919063
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x20, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x18, 47
csrrsi x14, dscratch0, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 2
csrrci x13, fcsr, 31
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
li x9, 2415919037
li x17, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x16, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x14
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x18, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x14, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x16, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 197
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x13, x16, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 38
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x11)
fltq.d x13, f19, f13
csrrs x14, fflags, x0
fence.i
fmaxm.s f16, f18, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 573797261665364659 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x8)
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 19
fli.s f18, 0.4375
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x19, 0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1176
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
c.li x15, -16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f19, f13, f18
csrrs x20, fflags, x0
fence io, ior
fnmadd.s f20, f17, f17, f13, dyn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 3
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x18, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 8
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x20, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x16, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x15, 52
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 41
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 4
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 5(x11)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 11(x11)
csrrs x14, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x18, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x13, x20, (x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 1(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6853376746556062608 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5504892705631937085 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 15(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x17, (x11)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 14(x12)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x12)
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x19, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x20, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rdn
csrrs x13, fflags, x0
c.lui x16, 0x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x16, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919035
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 19
feq.s x18, f13, f13
csrrs x20, fflags, x0
fminm.d f18, f17, f14
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x20, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x20, x17
fmaxm.d f19, f14, f18
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 3(x9)
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 11(x9)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f16, f14, f14
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 3(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 36
fminm.d f13, f18, f15
csrrs x20, fflags, x0
fli.d f18, 0x1.0p-3
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x14, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 51
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x15, x14, 27
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x13, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0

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