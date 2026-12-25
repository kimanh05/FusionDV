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
li x13, 0x6eebc91632ea31b3
li x14, 0x9bb5717a2a0afc49
li x15, 0x38626ebf8da49065
li x16, 0x247ec55b075ac2fb
li x17, 0xd88bdf6a46a0a04a
li x18, 0xf9b4bd162ef07adb
li x19, 0x15b010c1705f9f76
li x20, 0xbebd1816d0c54e76
li x8, 0xdc0662242ee9ff5
fmv.d.x f13, x8
li x8, 0xcb3d5f3f699e4aef
fmv.d.x f14, x8
li x8, 0xc7167bb042cd2ba1
fmv.d.x f15, x8
li x8, 0x3bc6c69093a0306
fmv.d.x f16, x8
li x8, 0x611649600232ff6a
fmv.d.x f17, x8
li x8, 0xfbdfdae53f9afbb8
fmv.d.x f18, x8
li x8, 0x1d2c279f13540120
fmv.d.x f19, x8
li x8, 0x908c809f8996c311
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x32ce929b9e2585c1
sd x10, 0(x9)
li x10, 0xc2c185acfa907711
sd x10, 8(x9)
li x10, 0x31e0774c0b43d7a9
sd x10, 16(x9)
li x10, 0x46540b89231c1486
sd x10, 24(x9)
li x10, 0xa21839bf668a3cb5
sd x10, 32(x9)
li x10, 0x5c406c7ba1ec070a
sd x10, 40(x9)
li x10, 0xed2777dd4a9630f7
sd x10, 48(x9)
li x10, 0xafab686faf2d2081
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 10(x11)
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x18, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x17, x13
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x12)
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence i, i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fli.s f16, 0x1.0p-15
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
c.li x13, 12
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 15(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x16, (x12)
c.lui x13, 0xffff2
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, rne
csrrs x14, fflags, x0
c.ebreak
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 15(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
min x14, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x14
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x18, x16, -1085
fli.s f17, 0.625
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -800125721000404469 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f14, f17, f20, f20, rne
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x19, (x10)
fmaxm.s f13, f19, f14
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
and x17, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x17, f16, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f15, f18, f18
csrrs x17, fflags, x0
fence ir, ir
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x20, 1124833224
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x16, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x16, x18
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 15(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x16, (x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
fltq.d x18, f15, f15
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, -21
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rtz
csrrs x16, fflags, x0
fltq.s x20, f18, f17
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rtz
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x17, (x10)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 3(x8)
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 16
li x11, 2415919066
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x17, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x16, (x8)
c.ebreak
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x14
csrrci x19, cycle, 6
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x13, (x12)
csrrsi x13, frm, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f13, f14, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x17, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
feq.s x19, f14, f14
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
c.li x15, -16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2515539593 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 10
fence.tso
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, rmm
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1135517395 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2290026763 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3003940573197742935 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x19, x20
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x10)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 11(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x16
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x18, 744
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x14
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x16
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 4(x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x13, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
max x19, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919040
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x13, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 0(x11)
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 8(x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x8)
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 7
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 16(x10)
fleq.s x18, f13, f17
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -172
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x13
fltq.d x14, f13, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 32
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1150
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x16, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x20, x17
fleq.s x19, f13, f18
csrrs x19, fflags, x0
fmsub.d f16, f17, f14, f14, rtz
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
feq.s x19, f17, f17
csrrs x19, fflags, x0
li x19, -5592627219323873012
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, dyn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x17, (x11)
fltq.d x20, f13, f13
csrrs x19, fflags, x0
fnmsub.d f16, f13, f13, f13, rne
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x15, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x17
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x11)
feq.s x13, f15, f15
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x17, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 7
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 8(x8)
csrrs x14, fflags, x0
fence.tso
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x13, 41
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x13, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1775
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x16, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x17, x13
li x16, 23
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, mcause, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 1965
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -31
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x15, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x15
li x14, 3390604020471155881
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, dscratch0, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x14, x18
lui x13, 983040
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x13, x19
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 4(x11)
csrrs x19, fflags, x0
fmax.d f15, f14, f14
csrrs x18, fflags, x0
fmaxm.s f18, f14, f14
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x15
fltq.d x19, f19, f14
csrrs x17, fflags, x0
fli.s f20, 0.625
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 12
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 327083694 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 359239836 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x20, f16, f17
csrrs x13, fflags, x0
li x11, 2415919054
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x11)
fmax.s f15, f13, f13
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x14, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 17
fminm.s f19, f17, f15
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 0(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 3(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x20
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x14, -1183
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 7(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, rmm
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x19, (x8)
fmul.s f16, f20, f20, rup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x16
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 11(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rtz
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x14, (x11)
li x10, 2415919066
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x20, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 60
li x20, -1166097524791412864
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, dpc, x20
fminm.d f20, f14, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x16, x16, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x16, (x11)
fnmsub.s f16, f18, f19, f19, rdn
csrrs x19, fflags, x0
fltq.s x13, f19, f18
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x16, x16, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x17, -191
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x15, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x19, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x16
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x17, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x17
fmaxm.d f16, f14, f15
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x17, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 55
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x10)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x17, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x15, -818
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 11
li x15, 5313393455201629213
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, time, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 16(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, 820
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x17, (x10)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 7(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x18, -589
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
fli.d f16, 1.0
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x16, x15, 1317
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x16
lui x15, 471040
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x13, x18, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 41
fmsub.d f18, f15, f14, f14, dyn
csrrs x18, fflags, x0
c.li x14, -9
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 20
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 11(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 1606
li x14, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 46
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x14, x13
fence.i
c.lui x19, 0x1b
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 7
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x15, x15, 1430
li x15, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 56
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x16, x18
li x13, 2278247845629176082
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, cycle, x13
fadd.d f16, f13, f13, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x17, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x16, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x18, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x19
lui x13, 466944
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x14, (x8)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x19, f15, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, dyn
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 2
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 14(x10)
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x18, (x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x14, fflags, 22
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, dyn
csrrs x17, fflags, x0
li x18, 132
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1402
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x20
li x8, 2415919068
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x17, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x17
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x19, (x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 6(x10)
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 14(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fminm.d f20, f19, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x15, x15, x16
fmul.s f19, f13, f13, rdn
csrrs x17, fflags, x0
fltq.d x13, f19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x15, 42
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
add x15, x13, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 13(x12)
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x14, -1399
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919061
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x20, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
fminm.d f16, f17, f20
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x16, -1577
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x19, x16, 43
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x17
fltq.d x16, f13, f14
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x14, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x17, (x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
fleq.s x17, f14, f13
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x15, x14
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 7(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 61
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x19, x16, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 60
li x8, 2415919033
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x13, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fltq.s x17, f20, f15
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x19, -193
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x14, fflags, x0
fmaxm.d f20, f20, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 12(x8)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x16, x20, -954
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x20, (x8)
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x19, x13
fli.s f17, 65536.0
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
fsub.s f17, f15, f15, rmm
csrrs x15, fflags, x0
fmaxm.s f15, f16, f15
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x14
li x12, 2415919043
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x14, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -1121
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x19, (x12)
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 5(x10)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x18, x13, 30
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x18, (x8)
fnmadd.s f18, f15, f16, f16, rup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x18, x17, -920
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x16, x19, 884
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4222995011215044871 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x19
c.lui x17, 0xfffe6
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x15, 4
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x16
fli.s f15, 0.375
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
fltq.d x13, f18, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x13, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rdn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x19, f19, f19
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x15, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x18, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x19, x18, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 55
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x17, x16, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x18, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x18
li x8, 2415919070
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x14, (x8)
fmsub.d f19, f20, f13, f13, rdn
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x20, x16, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x17, x17, 30
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rmm
csrrs x15, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x15
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 10(x12)
fleq.s x15, f14, f18
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fminm.s f14, f17, f14
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 30
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 6(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2182936085439242843 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3837140629815175045 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x14, f18, f14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x13, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x19
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 53
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x20, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x15, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -9
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 6(x9)
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x18, (x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f14, f13, f15
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, 4
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addw x17, x19, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x17, x20, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x17, x16, -481
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
fence.i
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x15, -1958
li x14, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 20
fmadd.s f16, f14, f15, f15, dyn
csrrs x15, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 13(x9)
fdiv.s f19, f16, f16, rmm
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rmm
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rne
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 59
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x18, -1304
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x17, (x8)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5769694536309147055 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6327459619871082846 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 24
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x14, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 2
li x16, 1 # SDModel boundary_value: integer boundary operand
add x15, x16, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 49
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 35
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 10
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x20, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x18, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, dyn
csrrs x16, fflags, x0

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