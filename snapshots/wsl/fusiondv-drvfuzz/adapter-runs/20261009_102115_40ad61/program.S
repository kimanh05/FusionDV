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
li x13, 0xa309f3b8373a2450
li x14, 0x2e66931c7e93c530
li x15, 0xc7ef8a233e9551cf
li x16, 0xcbd121dbd16643ff
li x17, 0x122925ac8d4e0d11
li x18, 0xf80c46c6f89cbc45
li x19, 0x14815cb137d4caa1
li x20, 0x6a10a20a443dfc47
li x8, 0x972601a0887095e6
fmv.d.x f13, x8
li x8, 0x142e1034935c5fc0
fmv.d.x f14, x8
li x8, 0xe34b359519546c0b
fmv.d.x f15, x8
li x8, 0xed6066a3bd6a8231
fmv.d.x f16, x8
li x8, 0xf2873c5e68ce125
fmv.d.x f17, x8
li x8, 0x2fb5f37b4b694760
fmv.d.x f18, x8
li x8, 0x4c72465d5c42e127
fmv.d.x f19, x8
li x8, 0x4476eb7c23e2c537
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x286c1779de961866
sd x10, 0(x9)
li x10, 0x2f1b12b196ca2827
sd x10, 8(x9)
li x10, 0xa1e0b04343a1b6a8
sd x10, 16(x9)
li x10, 0x200bd4368afe6dac
sd x10, 24(x9)
li x10, 0x98f070c93f111939
sd x10, 32(x9)
li x10, 0x30a12bf2b5f37020
sd x10, 40(x9)
li x10, 0x6c49c543424fde31
sd x10, 48(x9)
li x10, 0xadebb8710217d755
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x19, x17
fcvt.lu.s x20, f16, rup
csrrs x17, fflags, x0
li x11, 2415919049
sh x18, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x2, 2415919047
c.ldsp x19, 8(sp)
sh2add x16, x19, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rdn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x18, (x11)
li x12, 2415919052
amoxor.d.aqrl x19, x17, (x12)
remu x19, x20, x16
c.srli x13, 31
fmaxm.d f14, f16, f17
csrrs x19, fflags, x0
or x19, x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x18
sltiu x17, x19, 2027
fminm.s f17, f20, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence.i
fmin.s f15, f20, f13
csrrs x20, fflags, x0
li x8, 2415919042
amomax.w.aq x13, x14, (x8)
li x9, 2415919056
amominu.d.aq x17, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f15, 0x1.0p-8
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x15
ctz x20, x18
div x18, x17, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x13
feq.d x14, f14, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 1(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
fcvt.d.lu f18, x18, dyn
csrrs x19, fflags, x0
fence.i
binv x13, x19, x17
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh2add x14, x20, x18
bext x13, x17, x19
sll x14, x16, x16
fnmadd.s f13, f13, f13, f20, rtz
csrrs x19, fflags, x0
li x12, 2415919065
lhu x19, 12(x12)
c.sub x15, x14
li x11, 2415919047
c.ld x14, 0(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x12)
csrrsi x18, mtval, 30
sra x14, x18, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x19, (x9)
sh3add.uw x16, x17, x17
fround.s f15, f19, rdn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x13, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x13, x19, -125
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x19, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x18
fleq.s x13, f20, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0x11
addi x18, x15, -1445
sllw x20, x14, x13
bset x16, x18, x16
li x10, 2415919042
amomax.w.aq x13, x18, (x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x17, f18, f18
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x15, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x19, (x8)
li x10, 2415919066
amoand.w x15, x18, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x14, (x12)
maxu x13, x13, x16
max x19, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x20, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x19, 0x13
li x11, 2415919048
c.sw x15, 16(x11)
li x12, 2415919048
sw x14, 6(x12)
cpopw x16, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
fmaxm.d f14, f13, f13
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 34
mulw x13, x16, x15
sub x14, x19, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
andi x16, x19, -450
li x8, 2415919044
sw x20, 8(x8)
fleq.s x13, f16, f19
csrrs x16, fflags, x0
srli x15, x19, 61
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6968284856126122711 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 672074817232805494 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919055
c.sd x14, 16(x11)
feq.d x15, f14, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f14, f14, dyn
csrrs x14, fflags, x0
binv x20, x19, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rtz
csrrs x13, fflags, x0
slli.uw x13, x17, 3
flt.s x20, f15, f14
csrrs x17, fflags, x0
flt.s x20, f17, f15
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rmm
csrrs x19, fflags, x0
cpopw x17, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
li x10, 2415919057
sd x13, 12(x10)
cpopw x17, x14
fleq.d x20, f18, f19
csrrs x16, fflags, x0
fmul.d f20, f15, f16, dyn
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 1(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rtz
csrrs x19, fflags, x0
fnmsub.s f17, f14, f17, f15, rne
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x14, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x20
fltq.d x15, f18, f14
csrrs x20, fflags, x0
sltiu x15, x13, -823
mul x18, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fmaxm.d f17, f20, f20
csrrs x17, fflags, x0
fmsub.d f13, f19, f19, f17, rne
csrrs x14, fflags, x0
fminm.s f20, f13, f16
csrrs x17, fflags, x0
fli.d f13, 1.25
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x13
or x20, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x8, 2415919038
lhu x15, 10(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x16, x16
fclass.d x13, f18
csrrs x19, fflags, x0
fmadd.s f14, f20, f16, f16, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
addi x16, x18, -1794
divu x16, x19, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x13, x13
add.uw x13, x13, x15
fsub.d f14, f18, f14, dyn
csrrs x18, fflags, x0
fadd.s f18, f17, f16, dyn
csrrs x17, fflags, x0
froundnx.d f17, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919058
sh x13, 8(x12)
li x11, 2415919047
sh x20, 8(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x19, x18, x18
fsgnjx.s f19, f17, f19
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 4(x10)
csrrs x13, fflags, x0
li x9, 2415919060
flw f13, 2(x9)
csrrs x15, fflags, x0
c.addi x17, 20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x15
li x8, 2415919060
amominu.w.rl x16, x15, (x8)
fence.i
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 2(x10)
csrrs x20, fflags, x0
fclass.d x14, f16
csrrs x15, fflags, x0
min x20, x16, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
fminm.d f13, f15, f17
csrrs x20, fflags, x0
li x12, 2415919039
sb x17, 6(x12)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, dyn
csrrs x19, fflags, x0
srl x20, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x14
li x11, 2415919051
sb x13, 9(x11)
bclr x19, x14, x17
sll x17, x20, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x19, x17, x17
fsgnjn.s f17, f16, f14
csrrs x17, fflags, x0
fsgnjn.d f19, f16, f18
csrrs x16, fflags, x0
li x12, 2415919047
flw f13, 5(x12)
csrrs x19, fflags, x0
add x20, x17, x19
fcvt.s.lu f14, x15, rdn
csrrs x19, fflags, x0
lui x17, 98304
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 0
li x9, 2415919041
amomaxu.w.rl x13, x13, (x9)
csrrci x15, fflags, 14
c.xor x13, x15
li x2, 2415919048
c.lwsp x20, 16(sp)
c.lui x15, 0x19
clz x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x19, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x16
sext.h x15, x13
fle.s x17, f14, f17
csrrs x20, fflags, x0
add.uw x16, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f18, x17, rdn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x16, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 9
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
clz x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f18, f19, f20
csrrs x19, fflags, x0
fltq.s x18, f18, f19
csrrs x18, fflags, x0
and x15, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x13, x15, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x16, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x20
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x8)
fmin.s f19, f15, f19
csrrs x14, fflags, x0
fsgnj.d f14, f16, f20
csrrs x19, fflags, x0
li x2, 2415919066
c.sdsp x13, 8(sp)
fcvt.w.s x19, f18, rup
csrrs x14, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x9)
max x20, x15, x20
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x9)
fnmsub.d f16, f17, f18, f18, dyn
csrrs x13, fflags, x0
fround.d f20, f14, rne
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x16, x16
fence o, iow
c.addi16sp sp, 16
mulhsu x17, x15, x13
li x10, 2415919035
sd x13, 12(x10)
fadd.d f16, f16, f20, dyn
csrrs x19, fflags, x0
fcvt.l.d x15, f18, rtz
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x10, 2415919045
lh x19, 13(x10)
sraw x15, x19, x14
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
li x8, 2415919046
lw x18, 14(x8)
fcvt.wu.s x14, f19, dyn
csrrs x19, fflags, x0
mul x20, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x13, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x16, x20, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.li x14, 16
li x12, 2415919063
c.lw x13, 8(x12)
fsqrt.d f17, f13, rne
csrrs x18, fflags, x0
li x8, 2415919032
amomin.w.aq x19, x18, (x8)
li x8, 2415919033
sb x19, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
bexti x18, x17, 32
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x8, 2415919053
fsd f16, 0(x8)
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 8(x10)
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x15
sraw x20, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f16, f13, f15
csrrs x18, fflags, x0
fnmadd.d f20, f19, f19, f19, rne
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x14, (x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x15
sub x15, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x13, (x11)
fmaxm.d f20, f17, f20
csrrs x14, fflags, x0
li x2, 2415919050
c.ldsp x14, 0(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x12, 2415919056
lhu x15, 14(x12)
add x17, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
srli x16, x20, 3
add x16, x20, x15
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 4
c.srli x13, 50
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fnmadd.s f14, f16, f15, f17, rdn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919039
amomax.d.aqrl x17, x13, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
add x14, x16, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x16
li x8, 2415919051
ld x16, 5(x8)
li x12, 2415919042
li x20, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x17, (x12)
li x9, 2415919060
fld f20, 1(x9)
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x18, x16, x18
c.lui x13, 0xc
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x13, (x9)
fcvt.d.w f14, x17
csrrs x20, fflags, x0
fence iorw, io
fmul.s f17, f19, f13, dyn
csrrs x20, fflags, x0
slt x13, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x16
li x9, 2415919033
amoswap.w.rl x16, x17, (x9)
li x12, 2415919050
amomax.d.aqrl x15, x17, (x12)
fle.s x15, f17, f20
csrrs x15, fflags, x0
fltq.d x18, f18, f20
csrrs x14, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f13, 0x1.0p-4
csrrs x18, fflags, x0
fmin.d f20, f20, f13
csrrs x18, fflags, x0
li x12, 2415919065
amominu.w x16, x19, (x12)
c.addiw x13, 25
fround.d f16, f19, rup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x15, (x8)
fmax.d f18, f15, f17
csrrs x20, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 9(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x19, fflags, x0
fmsub.s f19, f16, f17, f16, rup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x14, (x8)
fcvt.d.wu f13, x14
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x14, x13, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 7(x9)
csrrs x14, fflags, x0
bext x17, x18, x15
fle.d x15, f18, f16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x18
fleq.s x15, f14, f14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 8(x11)
fminm.s f13, f14, f20
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 8(x8)
xori x19, x19, -243
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x13
sh2add.uw x20, x15, x17
fround.s f13, f18, dyn
csrrs x16, fflags, x0
li x10, 2415919037
amoadd.d x14, x15, (x10)
fence.i
fli.s f14, 1.0
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 3(x8)
fcvt.s.w f19, x17, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x15, (x10)
minu x20, x13, x16
slli.uw x20, x19, 59
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 5
lui x19, 557056
mul x13, x19, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rne
csrrs x16, fflags, x0
fcvt.w.d x18, f16, rmm
csrrs x18, fflags, x0
fmaxm.s f19, f13, f18
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 6
li x10, 2415919058
amoand.w x20, x14, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x15, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x16, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 16
sraiw x20, x18, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -1889
li x11, 2415919040
fsw f16, 2(x11)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x14, 7
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
fle.s x15, f16, f18
csrrs x15, fflags, x0
fnmadd.s f19, f15, f13, f14, dyn
csrrs x13, fflags, x0
fence.i
fence iw, io
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x15, -1719
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x18, x17
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x19, f19, f16
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x17
c.srli x13, 28
bclri x17, x18, 31
li x12, 2415919050
amomin.d.rl x15, x16, (x12)
sh1add.uw x18, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x18, x19, x17
fsgnjn.d f19, f16, f15
csrrs x17, fflags, x0
c.and x13, x15
li x8, 2415919067
amomax.d x13, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f13, f19, f20
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
min x13, x18, x20
fleq.d x15, f17, f16
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, dyn
csrrs x18, fflags, x0
fle.d x19, f13, f13
csrrs x15, fflags, x0
slt x14, x17, x16
li x8, 2415919059
lw x20, 3(x8)
fmaxm.d f14, f15, f14
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x16, x17
fminm.d f19, f18, f16
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
min x17, x18, x20
divuw x16, x17, x19
li x10, 2415919052
amomaxu.w.rl x20, x20, (x10)
c.srli x14, 24
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 52
li x11, 2415919042
amoswap.d.aq x19, x16, (x11)
fcvt.d.w f13, x13
csrrs x16, fflags, x0
or x13, x16, x18
fminm.d f13, f16, f20
csrrs x19, fflags, x0
fclass.s x15, f17
csrrs x13, fflags, x0
fltq.s x18, f16, f19
csrrs x19, fflags, x0
li x10, 2415919064
li x14, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x14, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraw x16, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bext x17, x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 11
fmsub.s f18, f15, f15, f19, rup
csrrs x16, fflags, x0
li x8, 2415919046
lwu x18, 1(x8)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x8)
fmul.d f18, f14, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x17, (x12)
fcvtmod.w.d x14, f19, rtz
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x14
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 49
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
fmaxm.d f15, f18, f17
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rup
csrrs x16, fflags, x0
li x10, 2415919055
amoor.d.aqrl x18, x20, (x10)
fence irw, ior
fmaxm.d f15, f19, f14
csrrs x19, fflags, x0
fclass.s x15, f13
csrrs x18, fflags, x0
xori x17, x16, -239
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 4
fmul.s f18, f13, f20, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f14, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x14, x17, x20
li x9, 2415919045
lbu x16, 14(x9)
srl x13, x19, x15
fence.i
fcvt.d.s f15, f19
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rdn
csrrs x16, fflags, x0
c.ebreak
sext.b x19, x16
remw x14, x16, x15
fcvt.s.lu f15, x19, rdn
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x19, fflags, x0
fsgnjn.d f17, f20, f13
csrrs x13, fflags, x0
fleq.s x18, f14, f15
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x20
binvi x17, x16, 5
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
fmaxm.s f13, f20, f15
csrrs x16, fflags, x0
fmv.w.x f14, x15
csrrs x19, fflags, x0
ctz x16, x16
fence.tso
fence.i
fmv.x.d x16, f19
csrrs x14, fflags, x0
fminm.s f15, f19, f15
csrrs x19, fflags, x0
slli.uw x20, x16, 43
bclri x16, x18, 34
fclass.s x18, f15
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x16, x16
or x13, x15, x14
max x16, x20, x15
li x12, 2415919049
li x18, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x13, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x20, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
xor x19, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
fence.i
li x11, 2415919043
lb x16, 3(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 54
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, dyn
csrrs x14, fflags, x0
fnmsub.s f13, f15, f17, f17, rup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x11, 2415919034
amoswap.w.aq x15, x14, (x11)
li x12, 2415919057
c.sd x15, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f20, f14, f17, f14, rdn
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rtz
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x17, x14
fence.i
li x9, 2415919038
amomax.w.aq x19, x16, (x9)
orc.b x20, x19
max x14, x15, x14
remu x18, x20, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x17
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 3(x12)
fmv.x.w x19, f14
csrrs x15, fflags, x0
sraiw x13, x17, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srai x13, x17, 42
div x18, x15, x19
li x9, 2415919057
sd x17, 5(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2537522482 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1350744190 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x20
fround.s f18, f18, rdn
csrrs x20, fflags, x0
c.sub x14, x14
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
add x14, x17, x16
sext.b x14, x15
fltq.d x15, f16, f16
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x15
fsub.s f16, f14, f14, rup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x18, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x15, x16
li x11, 2415919054
amoand.w.aq x19, x17, (x11)
and x13, x13, x13
mulw x17, x20, x19
c.nop
li x8, 2415919037
fld f17, 13(x8)
csrrs x14, fflags, x0
fmaxm.d f20, f20, f17
csrrs x15, fflags, x0
li x12, 2415919067
sw x18, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x18, x17, x19
fclass.s x18, f14
csrrs x16, fflags, x0
srl x13, x20, x15
fcvtmod.w.d x14, f16, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6078627530336600511 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6493098294453558084 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 15
bclr x13, x14, x18
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 3(x11)
csrrs x13, fflags, x0
fmin.s f15, f19, f20
csrrs x19, fflags, x0
fence irw, or
bseti x14, x16, 53
li x12, 2415919035
amoor.d.rl x13, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 606254861 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 759345129 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f20, f17, f19
csrrs x19, fflags, x0
c.add x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x10, 2415919062
amoswap.d.rl x19, x20, (x10)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 10(x9)
mulh x17, x18, x16
cpopw x16, x16
fmv.d.x f17, x13
csrrs x16, fflags, x0
sllw x20, x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x15, (x12)
fcvt.lu.d x17, f14, dyn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 47
fround.d f18, f13, dyn
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
and x18, x20, x17
flt.d x19, f18, f19
csrrs x17, fflags, x0
mulw x20, x18, x20
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x19, -537
li x11, 2415919042
amominu.w.aqrl x20, x14, (x11)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x17
subw x13, x20, x20
flt.s x19, f16, f13
csrrs x17, fflags, x0
fence iw, orw
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
zext.h x16, x13
cpop x15, x20
fence.i
li x9, 2415919035
amominu.w.aqrl x15, x15, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x16, x18
bclri x17, x13, 5
fnmadd.d f18, f14, f14, f19, rmm
csrrs x15, fflags, x0
li x9, 2415919051
fsw f15, 11(x9)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sra x14, x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rmm
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x19, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 15
c.addiw x20, -1
slt x16, x17, x19
c.and x15, x15
c.lui x15, 0xfffee
slti x14, x13, 1921
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f20, f16, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x20, x15, x20
cpopw x20, x18
sraw x13, x20, x14
fmv.x.d x19, f17
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 40
ori x18, x18, -1991
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x17, x20, (x11)
fround.s f15, f13, rdn
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f16, f15, f13, rtz
csrrs x19, fflags, x0
li x11, 2415919043
lb x13, 16(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fdiv.d f14, f17, f16, rne
csrrs x13, fflags, x0
li x12, 2415919034
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919061
c.sw x13, 12(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x17, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x17, x17, (x9)
fmv.x.w x14, f13
csrrs x19, fflags, x0
li x11, 2415919040
amomaxu.d.rl x20, x16, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
fleq.d x19, f18, f20
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919054
amomin.w.rl x18, x15, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, dyn
csrrs x15, fflags, x0
c.lui x14, 0x2
mulh x18, x13, x13
c.ebreak
fcvt.s.d f19, f13, rmm
csrrs x16, fflags, x0
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x16
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 11(x11)
csrrs x20, fflags, x0
addi x16, x18, 835
remu x20, x19, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 21
fcvt.d.l f16, x13, dyn
csrrs x19, fflags, x0
li x2, 2415919035
c.ldsp x14, 16(sp)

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