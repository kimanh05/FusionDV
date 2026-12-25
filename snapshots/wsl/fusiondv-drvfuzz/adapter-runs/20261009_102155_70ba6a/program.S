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
li x13, 0x245951ae1fecb5fc
li x14, 0x9d11569d730379c7
li x15, 0xdb8d0374e4d5489e
li x16, 0x8cc50776cf7635aa
li x17, 0x87f833bf000c97d0
li x18, 0x3cc8eff01e590a05
li x19, 0xdcacc53b1aa7e183
li x20, 0x37e0a6dc9b1a9831
li x8, 0x2a17df8e7c287def
fmv.d.x f13, x8
li x8, 0xe8e106f22eacff21
fmv.d.x f14, x8
li x8, 0xd159b58067ebf02a
fmv.d.x f15, x8
li x8, 0x95119d1f7e564ac0
fmv.d.x f16, x8
li x8, 0xc7469cd264876369
fmv.d.x f17, x8
li x8, 0x6e0bf4a3e2216cd1
fmv.d.x f18, x8
li x8, 0x90c3926396d1ca0a
fmv.d.x f19, x8
li x8, 0x6cb087a31f8b6dd9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14488d4b7377f5e2
sd x10, 0(x9)
li x10, 0x5e494969d827c359
sd x10, 8(x9)
li x10, 0xe38422411c1a610
sd x10, 16(x9)
li x10, 0xac73563e7f4e2e57
sd x10, 24(x9)
li x10, 0x59860fe7b1f949c0
sd x10, 32(x9)
li x10, 0x35d4c246e21a2039
sd x10, 40(x9)
li x10, 0xa8cc9b234773416c
sd x10, 48(x9)
li x10, 0xf1a2843e95a3c65a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919062
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x16, (x12)
fsqrt.d f13, f16, rdn
csrrs x15, fflags, x0
fmsub.d f13, f16, f13, f19, rdn
csrrs x13, fflags, x0
fnmsub.s f16, f20, f20, f15, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x18
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 5(x8)
bseti x13, x13, 40
li x12, 2415919062
amomin.w x18, x17, (x12)
divuw x14, x13, x13
bclr x14, x17, x14
sra x16, x19, x15
c.add x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1750501743 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f17, f13, f19, f14, rdn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
fcvt.d.s f15, f17
csrrs x14, fflags, x0
li x8, 2415919038
c.ld x14, 0(x8)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x12)
csrrs x16, fflags, x0
fcvt.s.w f20, x16, rtz
csrrs x20, fflags, x0
add x17, x14, x13
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x11)
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x8, 2415919070
li x20, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x17, (x8)
fence.tso
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x14
fcvt.s.l f17, x16, rtz
csrrs x13, fflags, x0
li x8, 2415919068
li x13, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x14, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
srlw x18, x13, x17
mulw x14, x19, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
max x18, x13, x14
or x17, x19, x20
sh1add x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x20, (x11)
csrrsi x15, dcsr, 15
xor x14, x16, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x20, 25
fence.i
li x10, 2415919069
c.ld x13, 16(x10)
fmv.d.x f13, x19
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 11(x10)
csrrs x15, fflags, x0
sh2add x19, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x14, f13, rtz
csrrs x14, fflags, x0
sltiu x15, x17, 207
sltiu x18, x19, -801
fcvt.w.s x14, f16, rtz
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919057
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x15, (x11)
divuw x17, x18, x20
li x11, 2415919048
c.sw x15, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919061
fsw f14, 16(x8)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919062
lb x14, 11(x9)
li x11, 2415919041
lh x20, 5(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x11)
csrrs x15, fflags, x0
divu x14, x15, x13
c.subw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x13, x15, 31
rem x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f14, f13, rup
csrrs x19, fflags, x0
fround.s f17, f19, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x20, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x14, x16
fsgnj.s f15, f20, f14
csrrs x16, fflags, x0
bseti x19, x17, 57
divw x16, x14, x17
li x2, 2415919037
c.sdsp x17, 0(sp)
sltu x14, x20, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919040
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x14, (x8)
sltiu x13, x17, -300
c.lui x14, 0xffff0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x14, x13
fltq.d x18, f13, f20
csrrs x18, fflags, x0
li x8, 2415919064
amoand.w.rl x15, x14, (x8)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 2
fnmadd.d f13, f18, f13, f15, rne
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 60
li x8, 2415919047
li x16, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x15, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x18
fmv.d.x f15, x19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.l.s x20, f15, rne
csrrs x17, fflags, x0
c.srai x13, 45
bclr x15, x14, x14
fadd.d f13, f17, f14, rdn
csrrs x15, fflags, x0
fadd.s f17, f17, f13, rmm
csrrs x18, fflags, x0
fround.s f18, f14, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
subw x18, x14, x14
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x12)
c.srli x15, 9
li x10, 2415919039
amoswap.d.aq x18, x20, (x10)
mulhu x16, x15, x13
fcvt.l.s x14, f13, rmm
csrrs x17, fflags, x0
fmv.d.x f20, x13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f17, f20, rne
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x19, 1336
orc.b x14, x14
remu x18, x14, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x16, x18
min x20, x14, x13
li x13, 1055741956066048530
csrrc x18, dscratch0, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x16, x17, -291
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 13(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x9, 2415919033
c.sd x14, 16(x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x13
c.sub x14, x13
li x9, 2415919037
sb x17, 10(x9)
c.srli x14, 41
remuw x17, x13, x19
c.srai x14, 6
fle.d x15, f15, f17
csrrs x13, fflags, x0
add.uw x17, x18, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmadd.s f15, f20, f20, f16, dyn
csrrs x19, fflags, x0
or x13, x20, x17
sext.h x18, x19
sh3add.uw x17, x17, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
min x18, x20, x15
clzw x17, x18
li x2, 2415919047
c.swsp x14, 4(sp)
li x8, 2415919065
amominu.w x19, x19, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x19
fmaxm.s f18, f19, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x15, x15, 34
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x11)
csrrs x15, fflags, x0
li x8, 2415919066
amomaxu.w x20, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x15
li x9, 2415919049
lhu x13, 13(x9)
fence.i
fle.d x18, f20, f13
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
fcvt.s.d f14, f15, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.srai x13, 57
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
slti x17, x17, 1356
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x18, fflags, x0
li x8, 2415919070
c.sd x13, 16(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x13, f19, f14
csrrs x18, fflags, x0
xor x15, x14, x17
li x9, 2415919066
amomin.w x14, x15, (x9)
fsqrt.s f16, f18, rup
csrrs x16, fflags, x0
fsub.d f19, f14, f18, dyn
csrrs x18, fflags, x0
sraw x14, x13, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x17
fcvt.d.lu f17, x13, dyn
csrrs x17, fflags, x0
fmsub.d f19, f20, f20, f14, rup
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x9, 2415919070
amominu.w.aqrl x16, x17, (x9)
fmaxm.s f15, f15, f13
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x14
c.andi x15, -29
c.lui x20, 0xd
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4123892822 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1471473640 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x17, x18, x18
or x18, x13, x13
li x12, 2415919070
lh x18, 6(x12)
fcvtmod.w.d x20, f17, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5360763851971410622 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5824888084165755567 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x16, x13, x19
c.andi x15, -4
fcvt.wu.d x13, f19, rtz
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x13, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x18
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rup
csrrs x19, fflags, x0
clzw x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x18, x17, -1582
fminm.s f13, f19, f17
csrrs x15, fflags, x0
fence i, r
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -829
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f20, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f20, f17, f18
csrrs x17, fflags, x0
c.srai x14, 52
srai x15, x13, 19
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x19, fflags, x0
fmv.x.d x18, f20
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x20, 34
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x19, x19, x15
c.lui x13, 0x8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x20, x17
fence.i
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x9)
clz x18, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 16(x12)
li x8, 2415919049
amomaxu.w.aqrl x13, x20, (x8)
fminm.s f19, f15, f13
csrrs x19, fflags, x0
orc.b x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x20
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x13
andi x13, x17, -581
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x20, -16
fsub.d f13, f14, f14, rne
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x17, x15, x13
li x9, 2415919062
amomaxu.d x14, x20, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x13, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x16, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x10, 2415919065
sw x18, 12(x10)
li x8, 2415919058
fld f15, 11(x8)
csrrs x19, fflags, x0
add x14, x18, x15
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x16
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x8)
fcvt.w.d x18, f19, rup
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 10(x11)
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x12)
fence.i
fcvt.s.l f19, x14, dyn
csrrs x20, fflags, x0
li x19, 24
csrrw x13, fflags, x19
min x16, x20, x20
fsub.s f20, f16, f19, rdn
csrrs x19, fflags, x0
orc.b x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x18
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 26
fmax.d f16, f16, f13
csrrs x19, fflags, x0
fence.i
srli x15, x14, 46
fcvt.s.wu f13, x16, rup
csrrs x13, fflags, x0
li x8, 2415919037
lwu x16, 14(x8)
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f14, f18, f18, f19, rdn
csrrs x16, fflags, x0
fsqrt.d f13, f15, rne
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -6
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919061
sb x15, 9(x10)
li x8, 2415919046
sw x15, 4(x8)
fcvt.wu.d x18, f20, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x18, x13, 8
min x13, x18, x19
li x10, 2415919051
lbu x17, 4(x10)
fence.i
li x8, 2415919070
amomax.d.aqrl x20, x14, (x8)
fcvt.l.d x17, f15, dyn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rtz
csrrs x17, fflags, x0
c.addi x18, -9
c.addi x17, -3
li x8, 2415919067
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x18, (x8)
fclass.s x15, f20
csrrs x13, fflags, x0
c.addi16sp sp, 16
fmax.s f13, f19, f18
csrrs x14, fflags, x0
subw x13, x15, x14
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x19
li x2, 2415919047
c.lwsp x14, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x13, x14
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x18, x15, 6
bext x15, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 0(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x8)
fsqrt.d f18, f19, rne
csrrs x14, fflags, x0
fdiv.d f20, f15, f16, rtz
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 12(x11)
csrrs x15, fflags, x0
fmv.w.x f18, x13
csrrs x13, fflags, x0
fmv.d.x f20, x14
csrrs x15, fflags, x0
li x2, 2415919050
c.sdsp x20, 16(sp)
sllw x13, x14, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
binv x13, x19, x20
srli x20, x13, 44
sh3add.uw x16, x15, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x16
bclri x13, x16, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f15, f19, f17, f18, rtz
csrrs x13, fflags, x0
c.li x20, 5
li x10, 2415919072
amoor.d.rl x13, x16, (x10)
mulw x17, x14, x19
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
max x14, x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x14, x16, -1855
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x18, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x18, (x9)
fence i, ir
fsgnj.s f14, f19, f15
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919063
lh x18, 11(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2557102507 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 73053254 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x17, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -18
c.and x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0x15
fsqrt.d f20, f13, rmm
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x19, x13, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -4740067443289964371
csrrc x20, dscratch0, x13
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 8(x10)
ctzw x17, x18
li x9, 2415919062
lhu x18, 13(x9)
csrrwi x16, fflags, 22
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
fsub.s f18, f17, f15, rdn
csrrs x16, fflags, x0
divu x16, x16, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x15, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f16, f17, rtz
csrrs x19, fflags, x0
fmsub.d f17, f17, f20, f13, rup
csrrs x14, fflags, x0
li x12, 2415919033
amominu.w.rl x13, x20, (x12)
fcvt.lu.s x19, f18, dyn
csrrs x13, fflags, x0
lui x15, 995328
slli x13, x15, 38
sraiw x16, x14, 17
fcvt.l.s x15, f14, rmm
csrrs x16, fflags, x0
li x10, 2415919047
amoadd.w x16, x15, (x10)
clzw x13, x16
fence.i
c.addw x15, x14
sh3add.uw x18, x15, x19
fcvt.lu.d x20, f19, rtz
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 23
fdiv.s f17, f16, f14, rne
csrrs x20, fflags, x0
fltq.d x20, f18, f20
csrrs x15, fflags, x0
li x12, 2415919038
lwu x17, 6(x12)
li x9, 2415919046
amoor.w.rl x17, x14, (x9)
flt.s x19, f16, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 41
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x20, x15, (x12)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 13(x8)
fltq.s x19, f16, f14
csrrs x19, fflags, x0
bclri x15, x13, 46
fence.tso
fsgnj.d f17, f13, f15
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919069
amoand.d x17, x16, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032
amoswap.d.aqrl x16, x20, (x8)
mul x16, x13, x13
fltq.s x17, f16, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919065
amoand.w.aq x20, x17, (x11)
fmadd.s f15, f18, f16, f15, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x14, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x17, x18
li x12, 2415919038
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x16, (x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f17, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add x17, x17, x17
c.add x16, x17
li x8, 2415919034
amomin.d x16, x13, (x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 5(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x20, x16
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x19
fcvt.d.w f13, x20
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8040743438394513008 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 7215145487816798862 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x19, x13
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 11(x8)
csrrs x13, fflags, x0
fcvt.d.w f17, x19
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x13, fflags, x0
fmsub.d f13, f15, f16, f13, rmm
csrrs x19, fflags, x0
fcvt.s.wu f16, x15, dyn
csrrs x13, fflags, x0
li x9, 2415919055
flw f18, 7(x9)
csrrs x20, fflags, x0
addiw x19, x13, 253
sll x19, x18, x13
fcvt.w.d x16, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli.uw x18, x19, 52
li x12, 2415919042
lb x17, 13(x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x19
li x8, 2415919034
li x17, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x13, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x17, x17, x17
bexti x14, x19, 18
ori x20, x17, -1392
srlw x19, x13, x18
fminm.d f14, f20, f14
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x18, x19, (x8)
li x8, 2415919070
amomaxu.w.aqrl x13, x16, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 39
li x11, 2415919052
lwu x19, 11(x11)
li x9, 2415919044
li x18, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x15, (x9)
fsub.d f16, f18, f18, dyn
csrrs x15, fflags, x0
binvi x16, x20, 62
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
mulhu x13, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x15, x14, 47
min x13, x17, x17
remu x19, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x14, x16, x15
clzw x18, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
add x14, x18, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x19
sh2add.uw x19, x15, x16
fcvt.s.wu f19, x20, rmm
csrrs x16, fflags, x0
c.xor x13, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x17
flt.s x16, f14, f15
csrrs x18, fflags, x0
li x11, 2415919050
lbu x18, 16(x11)
li x12, 2415919052
fsw f20, 0(x12)
csrrs x18, fflags, x0
clzw x13, x14
bext x14, x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x18, x13, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, -24
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x15, (x9)
ctzw x13, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x13, f17, rne
csrrs x19, fflags, x0
mulhu x20, x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x20, fflags, x0
sh2add x13, x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x13, (x10)
fmsub.s f15, f19, f16, f13, dyn
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x19, -383
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence iorw, iow
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 4(x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x16, x13, x16
fcvt.s.l f14, x19, rtz
csrrs x17, fflags, x0
sraiw x17, x18, 0
rem x13, x16, x13
mulh x18, x15, x13
li x18, 1124076736
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x16, x18, x14
max x17, x18, x19
or x20, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x14
li x10, 2415919039
amomaxu.w.aq x18, x14, (x10)
srlw x19, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x14, x17, 465
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x18
li x12, 2415919048
amoxor.w x17, x20, (x12)
fmax.d f16, f14, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x14, x17, x19
fmv.d.x f16, x20
csrrs x18, fflags, x0
li x11, 2415919067
amoor.d.aq x19, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919065
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x19, (x10)
fmv.d.x f13, x15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x15, x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x13, (x10)
fsqrt.s f18, f15, rmm
csrrs x15, fflags, x0
li x8, 2415919042
c.sw x13, 4(x8)
froundnx.s f16, f14, rmm
csrrs x18, fflags, x0
c.li x18, 30
fence.i
srl x16, x20, x17
fdiv.d f18, f18, f15, rne
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x15, x20
fmin.d f14, f15, f15
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
max x15, x14, x16
fminm.d f17, f15, f19
csrrs x15, fflags, x0
srlw x16, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x15
c.mv x13, x19
li x8, 2415919032
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x15, (x8)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f15, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f14, f17, f15, f15, rne
csrrs x17, fflags, x0
fmv.w.x f15, x20
csrrs x16, fflags, x0
li x9, 2415919033
amoxor.w x13, x15, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x14, f18
csrrs x16, fflags, x0
li x8, 2415919032
lb x14, 14(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x13, x17
fcvt.d.l f13, x14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.mv x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 15
fmin.s f18, f16, f16
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x13, x15
fcvt.d.w f19, x20
csrrs x14, fflags, x0
fcvt.l.d x16, f13, rdn
csrrs x14, fflags, x0
slli x13, x18, 3
lui x15, 1032192
fcvt.w.s x14, f14, dyn
csrrs x17, fflags, x0
srliw x15, x19, 20
remu x19, x20, x19
fltq.d x17, f16, f20
csrrs x13, fflags, x0
fcvt.d.s f19, f15
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x19, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f19, f15, f20, f20, dyn
csrrs x18, fflags, x0
fcvt.s.l f13, x19, rtz
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x13, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
fsgnjn.s f18, f13, f19
csrrs x20, fflags, x0
fli.d f20, 2.0
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x13
c.nop
fnmsub.s f18, f20, f14, f14, dyn
csrrs x16, fflags, x0
remu x20, x20, x15
c.mv x13, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x17, x17, x14
fnmadd.d f14, f20, f13, f15, rtz
csrrs x15, fflags, x0
fsgnjx.d f20, f13, f18
csrrs x17, fflags, x0
c.lui x15, 0xffff4
fcvt.s.lu f16, x14, rtz
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x16, x19, x14
li x9, 2415919062
lwu x14, 13(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x20
minu x15, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x20, (x10)
c.or x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x16
fence.i
sra x18, x20, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 61
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x19, 1868
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srli x20, x19, 62
fltq.s x16, f18, f14
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
fmul.s f18, f20, f19, rup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x15, f15, f13
csrrs x19, fflags, x0
li x11, 2415919062
amoand.w x16, x20, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x14, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -89
fcvt.s.wu f15, x14, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x13
c.nop
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x18, x17, (x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x19, x19, x14
divw x19, x18, x17
li x13, -8718574509400228434
csrrc x13, time, x13
fli.s f19, 32768.0
csrrs x20, fflags, x0
remuw x15, x14, x20
fleq.s x17, f20, f20
csrrs x17, fflags, x0
fence.tso
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 10(x9)
csrrs x13, fflags, x0
fsgnjn.d f20, f17, f20
csrrs x16, fflags, x0
fcvt.wu.s x13, f13, rtz
csrrs x16, fflags, x0
fnmadd.s f16, f17, f17, f17, dyn
csrrs x17, fflags, x0
max x20, x19, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1230
fsub.s f16, f13, f13, rtz
csrrs x18, fflags, x0
csrrci x19, instret, 1
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 13(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rne
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x15, x18, 1575
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919041
c.swsp x18, 0(sp)
sext.h x15, x15
li x2, 2415919038
c.lwsp x16, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fsgnjn.d f18, f20, f19
csrrs x17, fflags, x0
fmaxm.d f18, f20, f16
csrrs x19, fflags, x0
sllw x17, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x15, x20
min x13, x14, x13
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919039
c.swsp x20, 4(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f20, f14, f14, rne
csrrs x18, fflags, x0
fence o, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x13, x20, -570
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f15, f13, f18, dyn
csrrs x13, fflags, x0
max x14, x16, x20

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