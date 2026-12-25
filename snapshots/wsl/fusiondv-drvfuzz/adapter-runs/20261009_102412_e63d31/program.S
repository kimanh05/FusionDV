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
li x13, 0xc3fc8a44f3728de5
li x14, 0x2488c25b15fbcb51
li x15, 0x30a1d0751e559d2d
li x16, 0x918a294e101ff18a
li x17, 0x87979f9edff1d3aa
li x18, 0xe384be1ce2e08972
li x19, 0x734d2429f030efe0
li x20, 0xfbcf52770f34e851
li x8, 0xbecfd4c915b7d58f
fmv.d.x f13, x8
li x8, 0x9aa14b2b9e8b4cac
fmv.d.x f14, x8
li x8, 0x43477e2cf2e99f8c
fmv.d.x f15, x8
li x8, 0xa8db8924dbca12db
fmv.d.x f16, x8
li x8, 0xcfabb5b131dadf9
fmv.d.x f17, x8
li x8, 0xa9c5b86ca2aac20f
fmv.d.x f18, x8
li x8, 0xf6be1b0eb334d189
fmv.d.x f19, x8
li x8, 0xf30ed8bcec1161d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1f63463bde0022e4
sd x10, 0(x9)
li x10, 0x9b1c3400f3c513a8
sd x10, 8(x9)
li x10, 0x6fe9dbe8d9f82b2b
sd x10, 16(x9)
li x10, 0xe9f5c4004ec86ba7
sd x10, 24(x9)
li x10, 0xa64e532740d2a620
sd x10, 32(x9)
li x10, 0x2ed83597f2428fc4
sd x10, 40(x9)
li x10, 0x3c0ba0cd03e73836
sd x10, 48(x9)
li x10, 0x33a0347df09be626
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsgnj.s f13, f15, f15
csrrs x19, fflags, x0
sltiu x15, x16, -1068
slt x13, x19, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x19
fnmadd.s f14, f15, f13, f14, rtz
csrrs x13, fflags, x0
c.li x15, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x13
divuw x13, x16, x14
li x10, 2415919068
amomax.w x16, x13, (x10)
fltq.d x15, f13, f14
csrrs x16, fflags, x0
addi x17, x18, -1398
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x16, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rtz
csrrs x18, fflags, x0
sltu x17, x15, x18
fmax.s f18, f18, f18
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rdn
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 10(x11)
fminm.d f13, f20, f15
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 41
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 15(x11)
csrrs x15, fflags, x0
fsgnjx.s f14, f18, f18
csrrs x17, fflags, x0
cpopw x16, x15
div x15, x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x17
fsgnjx.s f19, f15, f19
csrrs x14, fflags, x0
li x2, 2415919057
c.swsp x15, 12(sp)
bclri x17, x19, 23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x15, -1369
fli.s f13, 1.75
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x16, x16, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x18, (x8)
srl x17, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x13, x20, x14
c.or x15, x15
li x9, 2415919063
c.ld x13, 0(x9)
lui x18, 589824
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x17, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x14
fcvt.s.w f15, x18, rdn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x19, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x15
c.nop
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -6
feq.d x14, f17, f17
csrrs x17, fflags, x0
li x9, 2415919043
c.sd x14, 8(x9)
sll x14, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1070236405 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x17, (x12)
li x10, 2415919036
amoand.w.rl x15, x13, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rne
csrrs x19, fflags, x0
clz x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x13, x20, x16
fmaxm.s f14, f20, f19
csrrs x17, fflags, x0
c.andi x15, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x20, x18, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x13, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x13
lui x18, 20480
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x13, 27
ori x19, x19, -1492
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x16, f13, f19
csrrs x14, fflags, x0
li x12, 2415919048
c.sd x15, 8(x12)
li x10, 2415919059
flw f17, 2(x10)
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f17, x15, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x13, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 20
sext.b x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x19, x15, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x20, -522
c.srli x13, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmin.s f16, f16, f16
csrrs x14, fflags, x0
li x11, 2415919058
amoand.w x20, x14, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
fcvt.w.s x19, f17, rne
csrrs x17, fflags, x0
fence.tso
divu x20, x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x18, (x9)
c.addw x15, x14
mulhsu x20, x16, x19
and x19, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 5
minu x15, x14, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
fmv.x.w x17, f20
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919053
c.sdsp x18, 0(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rne
csrrs x18, fflags, x0
fsqrt.d f17, f19, rup
csrrs x16, fflags, x0
xori x13, x15, -1995
c.lui x14, 0xfffe5
li x11, 2415919050
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x20, (x11)
add x20, x18, x17
fence.i
fcvt.s.w f17, x17, rtz
csrrs x18, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x16, x19, 184
sub x14, x16, x13
sh1add x20, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add.uw x18, x14, x20
csrrci x20, fflags, 21
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
flt.d x15, f16, f18
csrrs x20, fflags, x0
c.addiw x18, 20
sh2add.uw x14, x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x20, (x10)
fmv.d.x f17, x17
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x14, (x11)
li x10, 2415919042
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x17, (x10)
c.addw x15, x13
c.mv x15, x16
fclass.d x13, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x13, x18, x17
froundnx.s f18, f19, dyn
csrrs x20, fflags, x0
li x11, 2415919051
lhu x18, 1(x11)
li x8, 2415919057
amoor.w.rl x13, x17, (x8)
ctzw x18, x13
fleq.s x19, f17, f16
csrrs x15, fflags, x0
mulhsu x16, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x15
fcvt.d.s f17, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919058
c.ldsp x14, 0(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x20, x15, 47
clz x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 2
li x11, 2415919063
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x15, x18, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rne
csrrs x17, fflags, x0
c.li x20, 12
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x15
srai x14, x17, 52
fsgnjx.d f17, f13, f18
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x18, x20, 42
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x18, 931
binvi x15, x13, 48
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
li x2, 2415919050
c.sdsp x13, 8(sp)
remu x15, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3365198873 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2436196713 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x15, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, 847
addw x20, x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 18
fence.i
fence.i
sltu x13, x20, x15
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x9)
fle.s x17, f16, f14
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rup
csrrs x13, fflags, x0
fcvt.s.lu f14, x20, dyn
csrrs x15, fflags, x0
fsgnjx.s f19, f16, f18
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x16, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rtz
csrrs x15, fflags, x0
li x12, 2415919050
amoand.d x13, x19, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -16
sltu x14, x17, x19
c.addi16sp sp, 16
li x2, 2415919038
c.swsp x14, 12(sp)
ctz x20, x14
clzw x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 34
fcvt.d.w f15, x16
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x16, f15
csrrs x13, fflags, x0
li x2, 2415919053
c.lwsp x18, 12(sp)
fadd.d f17, f15, f20, dyn
csrrs x18, fflags, x0
fcvt.s.d f13, f19, dyn
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x15, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x13, f18, f18
csrrs x16, fflags, x0
subw x16, x19, x14
fcvt.l.d x19, f17, rdn
csrrs x19, fflags, x0
li x12, 2415919071
lh x14, 14(x12)
fcvt.d.lu f14, x18, rne
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 9(x11)
fround.s f19, f15, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x15, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 40
ctzw x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x13, fflags, x0
mulw x19, x17, x16
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x16
li x9, 2415919054
sb x14, 12(x9)
li x10, 2415919046
c.lw x15, 16(x10)
sllw x15, x16, x17
fsgnjx.d f20, f14, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x15, f15, f17
csrrs x20, fflags, x0
fclass.d x17, f17
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4094391005836394706 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3587765115955845882 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x14, x19
fcvt.d.l f15, x13, rup
csrrs x15, fflags, x0
c.li x18, 16
li x9, 2415919039
amomin.w x17, x13, (x9)
fminm.d f14, f15, f16
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x20, x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2512898469510904458 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4936774173314524198 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919052
sd x14, 4(x9)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x19, x16, 30
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rmm
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f16, f15, f17
csrrs x19, fflags, x0
fltq.s x16, f14, f20
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x14, -7228336375219390967
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x14
froundnx.d f13, f18, rtz
csrrs x17, fflags, x0
fcvt.s.d f18, f16, dyn
csrrs x16, fflags, x0
slliw x19, x16, 9
remu x13, x20, x20
li x8, 2415919042
lwu x16, 15(x8)
fltq.d x20, f13, f18
csrrs x15, fflags, x0
bexti x14, x13, 15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 42
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f17, f14, rne
csrrs x17, fflags, x0
c.srli x14, 33
andi x16, x17, 143
sra x19, x16, x15
fence.i
cpopw x19, x13
fcvt.s.w f14, x17, rne
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
c.or x14, x15
fround.s f19, f15, dyn
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x16, x20
fround.d f15, f14, rne
csrrs x18, fflags, x0
fmax.d f16, f16, f20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x18, x15, 15
bset x16, x17, x16
fcvt.wu.d x14, f17, dyn
csrrs x15, fflags, x0
and x18, x14, x19
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 14(x8)
csrrs x16, fflags, x0
sext.b x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x19, 12
slli x18, x13, 50
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 4(x11)
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x2, 2415919042
c.lwsp x16, 12(sp)
fmaxm.d f16, f16, f19
csrrs x17, fflags, x0
fnmsub.d f14, f19, f15, f13, dyn
csrrs x20, fflags, x0
fcvt.w.s x19, f16, rdn
csrrs x20, fflags, x0
fcvt.s.wu f13, x20, rtz
csrrs x19, fflags, x0
c.li x13, -9
c.and x15, x15
c.addiw x15, 26
max x19, x14, x20
sub x18, x14, x18
fmadd.d f17, f15, f13, f14, rmm
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x19, 3279250997819797588
csrrs x19, dpc, x19
div x14, x15, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x19, fflags, x0
li x12, 2415919043
amomaxu.d.aq x18, x16, (x12)
sub x18, x18, x20
fcvt.s.w f13, x14, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
fcvt.d.w f13, x16
csrrs x13, fflags, x0
sltiu x19, x15, -1007
rem x16, x18, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 26
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 13(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x19, f15, rtz
csrrs x17, fflags, x0
sh3add.uw x19, x15, x16
sraiw x20, x18, 8
clzw x15, x13
li x12, 2415919058
sw x17, 9(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rmm
csrrs x18, fflags, x0
li x11, 2415919034
amomin.w x20, x14, (x11)
c.nop
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x12, 2415919060
amoadd.d x15, x16, (x12)
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x20, x13
froundnx.s f13, f19, rdn
csrrs x18, fflags, x0
fmul.s f17, f17, f19, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fcvt.w.s x14, f20, rtz
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 49
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 3(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
ctz x14, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x16, x18
li x11, 2415919070
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x16, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 61
srai x18, x15, 36
li x12, 2415919037
li x16, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x17, (x12)
li x10, 2415919072
amoor.w.rl x13, x16, (x10)
c.nop
li x11, 2415919067
amoor.w.aq x13, x13, (x11)
mulhsu x15, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 151244766 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1691159496 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x18
orc.b x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x17, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6373510079965635574 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x19, x16, x13
srlw x14, x13, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x17, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x17, x13, x16
bset x16, x13, x16
fleq.d x19, f18, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
bseti x15, x19, 56
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 1(x9)
csrrs x17, fflags, x0
li x12, 2415919050
sw x15, 2(x12)
ctzw x20, x17
remw x20, x16, x15
orc.b x16, x15
flt.d x14, f18, f18
csrrs x16, fflags, x0
fltq.s x14, f13, f15
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x16, x19, x13
xor x17, x16, x17
li x12, 2415919065
sd x16, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add x17, x17, x17
fleq.d x17, f16, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rmm
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 894
li x9, 2415919039
c.sw x15, 8(x9)
fmax.s f14, f14, f14
csrrs x15, fflags, x0
li x9, 2415919050
amoor.d.aqrl x17, x20, (x9)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x9)
li x8, 2415919065
amoor.w.aq x16, x17, (x8)
csrrwi x18, mtval2, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f16, f20, f14, dyn
csrrs x19, fflags, x0
fmaxm.d f16, f14, f17
csrrs x17, fflags, x0
remw x17, x17, x13
add x19, x15, x16
c.sub x14, x13
fmul.s f18, f18, f20, dyn
csrrs x19, fflags, x0
fsgnjn.d f20, f19, f17
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 0(x11)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x20, x20
fence.i
li x2, 2415919043
c.lwsp x17, 8(sp)
li x9, 2415919046
amoand.d.aqrl x15, x17, (x9)
c.addi16sp sp, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x14, fflags, x0
sh3add.uw x20, x18, x17
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x17, (x10)
li x9, 2415919052
amomin.w x15, x17, (x9)
li x8, 2415919072
fld f17, 9(x8)
csrrs x15, fflags, x0
c.addiw x15, 23
fle.d x15, f16, f20
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
fltq.s x17, f13, f16
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x13, (x9)
feq.d x13, f15, f19
csrrs x17, fflags, x0
fle.d x15, f18, f18
csrrs x14, fflags, x0
li x11, 2415919037
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x15, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
or x20, x17, x15
li x12, 2415919061
lh x15, 15(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
fcvt.w.d x16, f16, rdn
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x14, (x9)
addi x16, x13, 642
li x12, 2415919067
amoand.d.aq x18, x20, (x12)
lui x18, 757760
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 4
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 52
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x17, x17
fmadd.d f20, f19, f18, f15, rmm
csrrs x13, fflags, x0
fcvt.d.lu f17, x18, dyn
csrrs x20, fflags, x0
mulw x15, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
bset x14, x15, x16
li x12, 2415919049
amominu.w.rl x18, x16, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x16, (x8)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 9(x10)
fnmsub.s f17, f14, f20, f13, dyn
csrrs x20, fflags, x0
fleq.s x18, f16, f14
csrrs x19, fflags, x0
li x12, 2415919035
flw f18, 5(x12)
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f17, f19, f18
csrrs x13, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 16(x8)
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919053
c.ldsp x19, 16(sp)
div x15, x15, x20
fltq.s x20, f20, f19
csrrs x20, fflags, x0
binv x13, x16, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, dyn
csrrs x14, fflags, x0
sh2add.uw x13, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x17
flt.d x13, f18, f16
csrrs x15, fflags, x0
li x10, 2415919056
amominu.w.aq x20, x15, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
clz x19, x19
fmv.x.w x18, f16
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x19, x19, x14
and x15, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
flt.d x20, f20, f14
csrrs x13, fflags, x0
fmul.s f15, f16, f13, rdn
csrrs x13, fflags, x0
fnmadd.s f13, f19, f19, f14, dyn
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x18
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x10)
fsqrt.d f19, f16, rne
csrrs x18, fflags, x0
sltu x19, x19, x19
li x11, 2415919032
c.ld x13, 8(x11)
rem x18, x16, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x17
fmsub.d f17, f15, f13, f15, rtz
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x18
sext.h x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x13, x18, x16
c.xor x13, x14
min x15, x19, x17
fmaxm.s f14, f16, f15
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x12)
slli x13, x15, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x16, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 1454
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x8)
sra x14, x14, x20
feq.d x14, f13, f20
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x16, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 33
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x15
fminm.s f13, f16, f15
csrrs x20, fflags, x0
fleq.d x20, f16, f16
csrrs x18, fflags, x0
max x16, x15, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919071
c.sd x14, 8(x8)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 3(x9)
li x2, 2415919069
c.sdsp x14, 16(sp)
li x8, 2415919049
amominu.d x16, x17, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 52
addw x15, x13, x15
fsgnj.d f16, f18, f16
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x14, x18, -1058
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x15, x13, 47
li x15, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x16
fence r, iorw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919061
amomax.d.aq x19, x20, (x12)
fleq.s x15, f15, f15
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x14, x17
fence.i
c.addiw x17, -30
fround.d f13, f19, dyn
csrrs x13, fflags, x0
c.addw x15, x14
sh3add x16, x19, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919066
amomin.d.aq x17, x17, (x9)
fmv.x.d x15, f16
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add x18, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919050
amomax.w.aq x20, x20, (x12)
xor x20, x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x14, (x11)
divw x17, x16, x14
div x20, x14, x13
cpop x13, x18
c.addi x20, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add x13, x16, x17
srai x19, x16, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x17, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x14
c.addw x14, x13
fence.tso
fltq.s x13, f15, f20
csrrs x13, fflags, x0
lui x14, 290816
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x18
slliw x13, x18, 23
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.d x19, f17, f17
csrrs x19, fflags, x0
fsgnjn.s f13, f13, f14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x14
c.nop
maxu x13, x14, x13
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x16
sh1add x14, x20, x17
fli.s f18, 4.0
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
binv x13, x16, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x18
fnmadd.d f17, f13, f13, f15, rup
csrrs x13, fflags, x0
fli.d f18, 4.0
csrrs x16, fflags, x0
fcvt.w.d x13, f17, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f16, f19, f14, f20, rne
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 12(x12)
mulhu x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f17, f14, f19, f15, rtz
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x20, fflags, x0
fmaxm.d f14, f20, f17
csrrs x19, fflags, x0
li x11, 2415919034
amoswap.w.rl x14, x14, (x11)
fsgnj.s f15, f19, f16
csrrs x17, fflags, x0
c.nop
bexti x15, x15, 27
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1526
c.lui x19, 0xffff2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f18, f15, f18, f16, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f19, f18, f19, dyn
csrrs x13, fflags, x0
fmv.d.x f14, x15
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x13, (x12)
csrrci x17, dscratch1, 28
li x8, 2415919068
lb x20, 15(x8)
li x12, 2415919046
amomax.d.aq x16, x14, (x12)
mulhsu x18, x15, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x13, x13, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
ctzw x18, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x20, fflags, x0
li x10, 2415919052
sh x13, 0(x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 2(x10)
csrrs x20, fflags, x0
mulh x14, x19, x17
fcvt.lu.d x19, f16, rtz
csrrs x15, fflags, x0
li x10, 2415919062
li x18, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x13, (x10)
srai x16, x15, 40
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
li x10, 2415919063
lh x16, 9(x10)
li x8, 2415919035
amomax.d.aqrl x19, x18, (x8)
fcvt.d.lu f17, x20, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2501915370 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
clz x19, x19
srlw x13, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1532
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x18, 40
divuw x19, x19, x19
fadd.s f18, f20, f20, dyn
csrrs x15, fflags, x0
li x12, 2415919039
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x18, (x12)
fence.i
fmsub.d f16, f15, f16, f16, rne
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)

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