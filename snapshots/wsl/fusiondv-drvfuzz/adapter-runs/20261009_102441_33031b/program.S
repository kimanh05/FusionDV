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
li x13, 0x9fedd419e52fc55f
li x14, 0x6c7917376a0f2883
li x15, 0xda1fde70abb478ba
li x16, 0xc7b7bbb140bedf42
li x17, 0x4da0b33e0af10f4c
li x18, 0xb6688bda4c29bbc1
li x19, 0xdbc2079af11d2d16
li x20, 0x7af1b247d08d9761
li x8, 0x7bf6aeccc381d34d
fmv.d.x f13, x8
li x8, 0x33191e7adddd6eae
fmv.d.x f14, x8
li x8, 0xe6ec9ff6c25134cb
fmv.d.x f15, x8
li x8, 0xb1867dbd273e7d39
fmv.d.x f16, x8
li x8, 0x61715c4aed68bd4b
fmv.d.x f17, x8
li x8, 0x5c43df3c2f2410e
fmv.d.x f18, x8
li x8, 0x5a0f623d8385c2b5
fmv.d.x f19, x8
li x8, 0xc060331e562008f5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc31c66baafc156f0
sd x10, 0(x9)
li x10, 0xf82050f5bbc6ca8
sd x10, 8(x9)
li x10, 0xe9477ba8f7e050e3
sd x10, 16(x9)
li x10, 0xbd5d0f26cef635fc
sd x10, 24(x9)
li x10, 0x2dfc74342887b559
sd x10, 32(x9)
li x10, 0xfdaa0cfd937d6cf9
sd x10, 40(x9)
li x10, 0xc655da97344c93d6
sd x10, 48(x9)
li x10, 0x4792c2a4cf75736d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divuw x15, x17, x20
li x11, 2415919060
sd x18, 15(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
fnmadd.d f18, f20, f15, f14, rmm
csrrs x15, fflags, x0
divu x16, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x20, x14, x19
csrrsi x17, mtval2, 17
li x12, 2415919037
amoor.w.rl x18, x13, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x13
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x20, (x9)
fcvt.lu.s x14, f15, dyn
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 28
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x9)
sh1add.uw x14, x13, x18
li x9, 2415919072
fsd f17, 0(x9)
csrrs x17, fflags, x0
fence rw, iow
c.subw x14, x13
fence iw, iw
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x17
fmv.x.w x18, f13
csrrs x20, fflags, x0
max x13, x16, x16
fminm.s f18, f15, f17
csrrs x19, fflags, x0
fcvtmod.w.d x15, f19, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x15, x18, 1933
fcvt.s.w f20, x18, rmm
csrrs x14, fflags, x0
fnmadd.s f13, f17, f17, f18, rup
csrrs x14, fflags, x0
fmax.s f14, f18, f16
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f19, x17
csrrs x17, fflags, x0
fnmadd.d f18, f17, f13, f19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x13
fsqrt.s f14, f16, rne
csrrs x14, fflags, x0
li x10, 2415919036
amominu.w.aqrl x15, x15, (x10)
fence.i
fltq.d x13, f16, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f19, f18, f20
csrrs x16, fflags, x0
bclri x14, x18, 3
addiw x16, x18, -1795
sh1add.uw x15, x13, x19
fence.i
li x18, -1087526716530166787
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, mscratch, x18
orc.b x16, x14
fmax.s f14, f17, f16
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x16
add x19, x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x18, x20
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x14
c.lui x14, 0xfffe7
fsgnjn.d f18, f15, f20
csrrs x13, fflags, x0
fcvt.s.wu f19, x17, dyn
csrrs x15, fflags, x0
mulhsu x16, x18, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x17, -542
li x11, 2415919034
sb x16, 10(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x17, 338
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rmm
csrrs x19, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 6(x11)
srlw x14, x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -1673
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x13
srai x14, x16, 29
li x2, 2415919045
c.ldsp x16, 0(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x20, x15, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x16, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x16
slli x15, x16, 0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
fltq.d x20, f16, f20
csrrs x19, fflags, x0
subw x13, x15, x15
subw x18, x18, x18
c.li x15, -6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2919755156 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x17, x20, x14
c.srli x14, 49
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x20, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x19, x20
fnmadd.d f14, f15, f18, f13, rtz
csrrs x15, fflags, x0
binvi x14, x14, 3
flt.d x14, f19, f19
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 4(x9)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 13(x9)
fminm.s f18, f16, f17
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2349856930667466284
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x20, (x11)
li x11, 2415919068
amomax.w x20, x19, (x11)
slli.uw x20, x19, 0
li x11, 2415919051
amoadd.d.rl x18, x18, (x11)
fmv.x.w x13, f20
csrrs x17, fflags, x0
fdiv.d f17, f16, f19, rtz
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 1
li x16, 5585190307569405900
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval, x16
fmv.w.x f20, x14
csrrs x15, fflags, x0
add x13, x13, x16
min x15, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, rtz
csrrs x14, fflags, x0
zext.h x15, x18
c.subw x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 88
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
binvi x15, x16, 6
remuw x16, x16, x18
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh1add x14, x15, x19
binv x18, x18, x20
li x10, 2415919063
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x20, (x10)
li x2, 2415919050
c.ldsp x20, 0(sp)
fli.d f18, 2.5
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x13, 45
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fnmadd.d f13, f15, f13, f13, rtz
csrrs x14, fflags, x0
mul x15, x20, x20
c.nop
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, rne
csrrs x16, fflags, x0
c.mv x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f19, f16, f18
csrrs x18, fflags, x0
fsqrt.d f18, f15, dyn
csrrs x16, fflags, x0
fclass.d x16, f20
csrrs x18, fflags, x0
fence.i
fcvt.d.w f20, x13
csrrs x18, fflags, x0
fmax.d f16, f19, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.wu f20, x16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 33
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919046
lw x18, 16(x9)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x11, 2415919063
amomaxu.w.aqrl x19, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919050
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x15, (x8)
fdiv.s f20, f19, f16, rmm
csrrs x14, fflags, x0
sltu x17, x16, x18
fsub.s f20, f14, f19, rtz
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bset x20, x15, x18
fmaxm.s f15, f16, f13
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
max x17, x17, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x15, (x9)
li x9, 2415919054
c.sw x15, 0(x9)
fnmadd.d f16, f17, f16, f15, rmm
csrrs x13, fflags, x0
clzw x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
bseti x17, x20, 59
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x20, 835584
fnmsub.d f14, f19, f14, f14, rdn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
sh2add.uw x19, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence i, i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
slt x18, x13, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x13, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x16, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 26
li x8, 2415919058
amoand.d.rl x18, x19, (x8)
slti x19, x17, -336
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x16
fround.d f16, f20, dyn
csrrs x16, fflags, x0
fsgnj.s f15, f13, f20
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x13, x14
ori x15, x17, -490
fcvt.d.wu f18, x14
csrrs x16, fflags, x0
addi x19, x18, -155
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x19, (x9)
fsgnj.d f17, f17, f13
csrrs x13, fflags, x0
fcvt.d.w f19, x19
csrrs x14, fflags, x0
mul x16, x17, x20
li x12, 2415919043
lw x17, 9(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rdn
csrrs x13, fflags, x0
fli.s f17, 0.4375
csrrs x16, fflags, x0
fsgnjx.d f14, f17, f20
csrrs x14, fflags, x0
li x9, 2415919059
lbu x15, 11(x9)
c.srli x15, 13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x15, x15, (x9)
bseti x20, x14, 23
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 2(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x17, x16, -882
slli.uw x13, x15, 5
li x11, 2415919046
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x15, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x15, fflags, x0
fence.i
fcvt.s.lu f16, x15, dyn
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x16
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 4(x12)
fleq.d x15, f14, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bexti x17, x13, 48
li x9, 2415919037
fsd f18, 8(x9)
csrrs x15, fflags, x0
c.subw x15, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x17, x20, -398
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x18, x19, x19
sh2add.uw x13, x15, x14
fsgnjx.d f19, f15, f15
csrrs x14, fflags, x0
mul x19, x17, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
lui x20, 249856
fround.s f17, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x13, (x10)
fsqrt.s f13, f20, rmm
csrrs x14, fflags, x0
c.lui x14, 0xffff9
fence.i
sh1add x19, x13, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x15, x14
li x11, 2415919051
c.ld x15, 16(x11)
sh1add.uw x18, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x18, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x15, 5
c.or x15, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
fcvt.w.s x18, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
min x17, x18, x20
li x8, 2415919043
amominu.w.rl x13, x16, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rdn
csrrs x18, fflags, x0
slli.uw x20, x15, 32
csrrci x20, dpc, 23
fsgnjx.d f19, f17, f14
csrrs x18, fflags, x0
fence.i
fcvt.l.d x18, f20, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x16, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x13, x14
csrrwi x17, fcsr, 20
li x12, 2415919040
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x15, (x12)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 14(x11)
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x15
li x12, 2415919052
sw x18, 6(x12)
c.or x15, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
srai x17, x13, 44
binvi x14, x13, 43
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x19
fleq.s x16, f17, f13
csrrs x17, fflags, x0
li x11, 2415919057
lbu x13, 9(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 391188108 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f18, f16, rup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
fmin.d f20, f13, f13
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x13, (x10)
mul x13, x13, x14
c.addw x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x17, -1052
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x16, x17, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x19, x13
addi x13, x18, 1062
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x16, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x19, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
add.uw x18, x16, x18
li x11, 2415919071
amominu.w.aq x19, x13, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x16, x13, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 10
li x11, 2415919068
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x11)
fence ir, irw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919059
ld x16, 7(x9)
fence.i
fli.s f13, 1.75
csrrs x15, fflags, x0
fmin.s f17, f13, f17
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x12)
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
fminm.d f19, f17, f16
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x15, (x9)
li x11, 2415919050
amomaxu.d.aqrl x19, x20, (x11)
c.nop
fsub.s f16, f18, f19, rtz
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x18, x20
c.nop
c.li x19, -25
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 11(x12)
fli.s f18, 128.0
csrrs x19, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 2(x8)
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x18, x20, x17
fcvt.w.s x20, f13, rmm
csrrs x14, fflags, x0
mulh x14, x14, x20
sh3add.uw x14, x20, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
li x9, 2415919050
lwu x18, 0(x9)
fround.s f14, f18, dyn
csrrs x19, fflags, x0
c.addiw x20, 13
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 55
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x19
fmadd.d f17, f16, f18, f18, rne
csrrs x20, fflags, x0
li x18, 4
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x17, frm, x18
bclri x20, x19, 31
li x11, 2415919071
fld f13, 8(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x14
c.add x15, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 20
fcvt.s.lu f20, x15, rne
csrrs x20, fflags, x0
fence.i
lui x16, 20480
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x20, 368
li x8, 2415919039
amoor.d.rl x13, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f16, f13, f13, dyn
csrrs x16, fflags, x0
fcvt.wu.s x20, f19, rne
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 23
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5867422945187585871 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8013852859629305162 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f14, f20, f16, rmm
csrrs x17, fflags, x0
fnmadd.d f18, f19, f20, f15, dyn
csrrs x20, fflags, x0
fmv.x.w x16, f17
csrrs x17, fflags, x0
li x10, 2415919042
amoadd.d.aq x14, x15, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x17, x19
li x8, 2415919052
sd x17, 9(x8)
divu x15, x19, x19
srli x14, x13, 22
c.or x13, x13
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x19
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 1(x12)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4970284988015682925 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x20, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919068
amoadd.d.aq x19, x19, (x10)
divw x16, x15, x17
fmv.w.x f15, x15
csrrs x18, fflags, x0
fcvt.l.s x13, f13, dyn
csrrs x20, fflags, x0
fence.i
li x10, 2415919053
amomin.d x17, x19, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
subw x18, x13, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x15, f13, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x17
fcvt.d.lu f19, x20, dyn
csrrs x15, fflags, x0
fence.i
fsgnj.s f16, f15, f20
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x18, (x10)
fcvt.wu.s x19, f20, rup
csrrs x14, fflags, x0
sh3add x13, x13, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x9)
cpopw x13, x17
fsgnjn.d f17, f13, f17
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x17, 2030
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x18, 1896
c.lui x19, 0xffff3
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
fmsub.s f20, f13, f14, f15, rdn
csrrs x20, fflags, x0
fsqrt.s f18, f13, rup
csrrs x15, fflags, x0
c.or x15, x14
froundnx.d f20, f16, rmm
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x14
divuw x18, x14, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x15, (x9)
fence.i
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x20
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x11)
sltiu x14, x13, 949
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
c.slli x14, 4
fmul.d f17, f14, f14, rtz
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x15, 2
fsgnjn.d f20, f16, f16
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 7(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f15, f13, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
fsgnjx.d f15, f18, f13
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919053
c.lwsp x19, 12(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 22
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x8)
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x18
fltq.s x20, f19, f17
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x16, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x19
fli.s f14, 1.25
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 5
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
binvi x20, x14, 41
li x9, 2415919064
amoand.d.aqrl x18, x19, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x13, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x13, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 10
fdiv.d f14, f16, f16, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x16, x17
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x16
fround.d f18, f17, rmm
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 2
li x9, 2415919035
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x20, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 48
li x8, 2415919044
amomax.w.rl x16, x14, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x18, (x11)
fsgnj.s f18, f17, f15
csrrs x17, fflags, x0
srliw x18, x18, 28
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x17, fflags, x0
fleq.s x16, f16, f13
csrrs x15, fflags, x0
ctzw x14, x14
li x11, 2415919037
fld f16, 4(x11)
csrrs x14, fflags, x0
bexti x19, x14, 2
c.addiw x19, -26
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 47
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 4(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x20
addi x19, x13, -1342
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x20, f17, f20
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
fence.i
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
fcvt.w.s x20, f14, dyn
csrrs x15, fflags, x0
c.lui x16, 0xfffe4
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x18, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x20, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919065
li x15, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x14, (x10)
fmin.d f16, f13, f16
csrrs x18, fflags, x0
fence.tso
li x12, 2415919046
lw x20, 15(x12)
sltiu x19, x15, 1603
li x11, 2415919037
sd x19, 12(x11)
li x9, 2415919070
fsw f19, 0(x9)
csrrs x14, fflags, x0
fmsub.s f13, f19, f20, f14, dyn
csrrs x19, fflags, x0
sra x15, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032
amomin.w x13, x15, (x11)
sh2add.uw x14, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f16, f18, f18, f13, rdn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x15, x13
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x18, x19
fleq.s x13, f19, f14
csrrs x15, fflags, x0
cpopw x18, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 11(x12)
csrrs x17, fflags, x0
li x12, 2415919062
amoor.w.rl x15, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x14, x13
binvi x14, x16, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
ctzw x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x18, f14, f14
csrrs x14, fflags, x0
li x9, 2415919044
ld x16, 16(x9)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 3(x8)
li x9, 2415919032
amomaxu.w.aq x16, x19, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, 1090
fsgnjn.d f16, f17, f15
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x15, x14, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x8)
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x17, (x12)
clz x14, x15
li x11, 2415919038
amoand.d x16, x15, (x11)
maxu x15, x17, x14
c.addw x13, x13
fcvt.l.s x13, f14, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x19
clzw x20, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x20, x20
li x2, 2415919040
c.ldsp x16, 0(sp)
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x19
c.srai x15, 48
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x19
lui x15, 167936
fnmsub.d f20, f18, f13, f20, dyn
csrrs x20, fflags, x0
flt.d x18, f18, f18
csrrs x16, fflags, x0
fli.s f13, inf
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x14
sext.h x20, x13
li x11, 2415919069
amoand.w.aqrl x17, x14, (x11)
sh1add.uw x15, x16, x18
csrrwi x19, fflags, 12
sh3add x15, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f16, f14, f17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, instret, 29
fcvt.d.l f13, x16, rdn
csrrs x15, fflags, x0
and x15, x13, x20
slt x14, x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sll x15, x19, x20
srai x18, x13, 2
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919042
amoand.w.rl x13, x17, (x11)
c.nop
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 17
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 10(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 23
fle.s x14, f14, f19
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 7
divw x14, x17, x13
sltu x17, x13, x17
fnmsub.d f16, f20, f13, f16, rne
csrrs x17, fflags, x0
fcvtmod.w.d x17, f15, rtz
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rne
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2896698099 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 120319761 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 8
li x11, 2415919039
sb x13, 8(x11)
li x11, 2415919050
sb x15, 7(x11)
fminm.d f19, f14, f13
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x14, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x17, 680
fence.tso
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x16, x13
fnmadd.d f13, f16, f17, f20, rne
csrrs x13, fflags, x0
feq.s x13, f13, f14
csrrs x16, fflags, x0
cpopw x18, x16
flt.s x14, f14, f14
csrrs x13, fflags, x0
fsqrt.d f14, f20, rmm
csrrs x17, fflags, x0
fence rw, ow
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 2
li x2, 2415919037
c.lwsp x15, 16(sp)
sllw x17, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x14, x19, 49
ori x19, x19, 1675
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x17
addi x17, x19, 749
fence r, orw
fmadd.d f20, f17, f17, f15, dyn
csrrs x16, fflags, x0
divu x17, x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x13, (x11)
xor x16, x13, x13
clzw x17, x19
li x12, 2415919032
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x15, x18
slt x13, x19, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
sraiw x20, x13, 8
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
sext.b x16, x18
c.mv x14, x20
fcvt.l.s x19, f16, rup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f20, x18
csrrs x17, fflags, x0
remw x15, x20, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x20
fcvt.w.s x20, f17, rdn
csrrs x20, fflags, x0
fmul.s f14, f15, f15, rmm
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x14, x20, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
bclr x18, x20, x16
fleq.d x17, f19, f20
csrrs x15, fflags, x0
c.andi x13, 1
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
zext.h x17, x18
sext.h x17, x20
fadd.s f17, f17, f17, rne
csrrs x15, fflags, x0
fence.tso
fcvt.d.lu f18, x14, dyn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x16, x18, 24
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x14
maxu x18, x16, x17
fcvt.wu.d x18, f14, dyn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x18, x16, x15
li x16, -2759563277029752779
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, cycle, x16
rem x13, x15, x20
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 10(x11)
fcvt.d.lu f16, x20, rdn
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x15
csrrwi x19, mscratch, 14
fcvt.d.l f14, x20, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x18, f17, f17
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
cpop x20, x16
bclri x15, x17, 49
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x9, 2415919051
amoand.w x15, x15, (x9)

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