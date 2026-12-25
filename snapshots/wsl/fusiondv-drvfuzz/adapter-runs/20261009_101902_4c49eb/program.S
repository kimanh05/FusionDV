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
li x13, 0x1ad74fcf1ee98a0d
li x14, 0x32e0c22eed490fae
li x15, 0x83850835e7d99a79
li x16, 0xe7d6ee2377715aa
li x17, 0x401d66eea01c3494
li x18, 0x9fffad192238cea6
li x19, 0x469b4ff2a8b08622
li x20, 0xcc5be884acf10f71
li x8, 0xbe0ec35ee8d2e72d
fmv.d.x f13, x8
li x8, 0xcd752a81c65beeed
fmv.d.x f14, x8
li x8, 0x4f318721f1259fe5
fmv.d.x f15, x8
li x8, 0xbdbc209f2d325a5b
fmv.d.x f16, x8
li x8, 0x610af3594b89e3a4
fmv.d.x f17, x8
li x8, 0x76b4542c8d94fe0c
fmv.d.x f18, x8
li x8, 0xc336716ff9fa5624
fmv.d.x f19, x8
li x8, 0xec693261d1f92332
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee752e745a5d5bc1
sd x10, 0(x9)
li x10, 0xad8d507dfe1d55eb
sd x10, 8(x9)
li x10, 0xa7e567240df4249d
sd x10, 16(x9)
li x10, 0xb13f95acad1aa6cd
sd x10, 24(x9)
li x10, 0x96373fc375a2d0e7
sd x10, 32(x9)
li x10, 0x2671b55a161e307c
sd x10, 40(x9)
li x10, 0xe613938112a729bc
sd x10, 48(x9)
li x10, 0xd11192de5ea82490
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x14, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x15, 695
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, 1531
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x14, 1545
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x11, 2415919069
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f16, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ior, ior
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x18, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x16, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6679178998663697362 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4975757152827160296 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 233
fleq.d x15, f18, f14
csrrs x15, fflags, x0
c.lui x17, 0x5
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -1142
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rdn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
and x19, x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x17, x14
fleq.s x15, f14, f13
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rmm
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x13, x15, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f16, f17, f20
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x17, (x9)
li x10, 2415919056
li x17, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x15
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 11(x12)
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x17
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 5
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 58
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x20, x17, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 11
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x18, fflags, x0
fence ow, ior
li x17, -1 # SDModel boundary_value: integer boundary operand
ori x13, x17, -1571
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x17
fence ior, ow
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x17, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 3(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 19
fmaxm.s f15, f18, f18
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 47
csrrsi x16, dpc, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x14
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x12)
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x8)
csrrwi x15, mtval, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 22
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x18, (x11)
li x9, 2415919043
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x13, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x18
lui x16, 241664
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x14
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
fli.s f16, 0.5
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x19, 28
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x14
li x11, 2415919053
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x20, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
fnmsub.s f20, f20, f20, f20, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f17, 2.5
csrrs x18, fflags, x0
fadd.d f14, f15, f15, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, rup
csrrs x16, fflags, x0
csrrwi x15, mtval, 5
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x20, -383
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 6(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x16, x16, x14
fleq.s x13, f18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x19, 1172
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
fmaxm.s f14, f20, f15
csrrs x13, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x11, 2415919051
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x20, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x20, x20, x15
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, dyn
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 46
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x13, x15
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x18
fleq.d x14, f16, f15
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x19, -165
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f16, f13, f18
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x15, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x14, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 213
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x19, 294912
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x16, f17, f19
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 4(x11)
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x20, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 56
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 22
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919059
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x15, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 8(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x13, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x19, (x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3490472248 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1353266986 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -592674376355495464
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, dpc, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x13, (x11)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x14
fence.i
feq.s x20, f15, f15
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
or x16, x19, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence w, i
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x20, x18
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
add x18, x16, x17
fence.i
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 1(x10)
li x11, 2415919072
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x13, (x11)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 5(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8424487580308421985 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9074241288968365602 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f20, f15, f15
csrrs x13, fflags, x0
fle.d x19, f15, f15
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
add x16, x16, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 13
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 8
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x15
fsgnjx.d f18, f17, f17
csrrs x15, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x17, (x12)
li x11, 2415919066
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x19, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f17, f14
csrrs x13, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x14, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rmm
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x17, x16, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x14, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x20, x15, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
and x14, x20, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 1
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 34
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f20, 2.0
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
add x16, x16, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x14
fminm.s f16, f15, f15
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x16, 29
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x14, (x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
li x10, 2415919060
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x14, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, dyn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rmm
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 8(x11)
fmaxm.s f13, f13, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
fmul.d f18, f14, f14, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, -10
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x19, (x9)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 7(x8)
csrrs x20, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x17, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x19, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x19, x19, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -38
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 4(x8)
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x19, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x17, -913
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, dyn
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x13, fflags, x0
fsgnj.d f19, f17, f17
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rdn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x16, -42
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 23
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x17
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 2
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x16, -742
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x17, x15, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x13, 1025
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 12(x11)
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x13, 27
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x13, (x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x16, 1214
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 61
fleq.d x17, f15, f16
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 51
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x20, 1818
c.lui x18, 0x1f
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x19, -530
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x13, x15, 37
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 19
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
min x15, x18, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 1240
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 7(x8)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x10)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x14, x17, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x18, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 38
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 47
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x12, 2415919043
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x16, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x16
fmaxm.s f19, f15, f18
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 43
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 5(x9)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rmm
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -969
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 24
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 56
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 4
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 1
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x16, 23
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 22
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 12
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x9)
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x12)
fence.i
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x10)
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x17, x13, 15
fltq.s x15, f17, f14
csrrs x16, fflags, x0
fmaxm.s f16, f13, f20
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x18
lui x20, 118784
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x17
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 4(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x16, x20, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x11)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 4(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x16, (x9)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x10)
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x15, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 31
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -144
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 397
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x19, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x14, 55
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x19
csrrsi x16, frm, 10
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x17, 1541
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x17, (x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x18, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 12
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x20
li x10, 2415919062
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x13, (x10)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x17
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 2(x11)
fence.i
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x15
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 5(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, rtz
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
fleq.d x19, f18, f15
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f13, f15, f15
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x18, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -12
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x16, (x10)
c.lui x19, 0xffffb
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 7(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x20, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 39
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x15, (x8)
fmaxm.d f18, f16, f18
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x18, x14, x16
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 93481869 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1276293525 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1692506156 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x17, x19, x14
fsub.s f16, f16, f16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x13
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x13, fflags, x0
li x10, 2415919058
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x15, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 14
fmaxm.s f16, f20, f14
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x18, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x13
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 3(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x17, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 31
fmaxm.d f19, f18, f15
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x15, x17, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x17, x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x18, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x17, x18, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x18, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1764
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x15, -497
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x17, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f18, f14, f17
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x13, fflags, x0
c.ebreak
fleq.d x18, f19, f18
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x14, (x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x8)
c.lui x19, 0x10
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919064
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x18, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x14, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x15, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, dyn
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x17, x19
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x16
li x17, 8918998442318343110
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x14, instret, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1575
li x18, 1 # SDModel boundary_value: integer boundary operand
add.uw x15, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, fflags, x20
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x18, (x11)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x20
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 10(x12)
fminm.d f14, f20, f13
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 9
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rdn
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 23
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 3(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rne
csrrs x18, fflags, x0
fsgnjx.d f18, f18, f18
csrrs x17, fflags, x0
fence r, o
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x15, x15, x18
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 12
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x16, f14, f13
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x15, (x12)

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