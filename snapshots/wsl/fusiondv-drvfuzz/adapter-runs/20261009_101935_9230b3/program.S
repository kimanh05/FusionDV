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
li x13, 0x5e6b478999f3835e
li x14, 0xf83381a8002ef5e6
li x15, 0x4c2b179a3544b690
li x16, 0x1dcf1c68f302fd79
li x17, 0x49152880aeba5a48
li x18, 0x441903eee1d49dc6
li x19, 0xcde305c0cd256494
li x20, 0xddc2f97449ffea31
li x8, 0x7740cdced054a7e4
fmv.d.x f13, x8
li x8, 0xc862de052e69b6bb
fmv.d.x f14, x8
li x8, 0xb5ce18a21819460b
fmv.d.x f15, x8
li x8, 0x4c3ffcaa7dd7046e
fmv.d.x f16, x8
li x8, 0x1f143df6633780df
fmv.d.x f17, x8
li x8, 0x28fbe5524b0330b8
fmv.d.x f18, x8
li x8, 0x8f77f2edf5d0611b
fmv.d.x f19, x8
li x8, 0x78dbdcca5254a9e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad7f2d2dd8048778
sd x10, 0(x9)
li x10, 0xb15057fa7e6715cb
sd x10, 8(x9)
li x10, 0xd3e39d50facd2b4c
sd x10, 16(x9)
li x10, 0xd26b0f644e3d429c
sd x10, 24(x9)
li x10, 0xff52066c1873e3ea
sd x10, 32(x9)
li x10, 0x65bfc4303302d391
sd x10, 40(x9)
li x10, 0xa9e67d21dc16a2b1
sd x10, 48(x9)
li x10, 0x7369083c8120bd6a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
lui x17, 598016
li x19, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x17
slt x15, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x20, (x9)
froundnx.d f18, f16, rne
csrrs x13, fflags, x0
mulw x17, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fsgnjx.d f19, f14, f17
csrrs x15, fflags, x0
sll x16, x17, x13
remu x16, x17, x17
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 7(x12)
fcvt.l.s x19, f19, rup
csrrs x18, fflags, x0
srl x16, x17, x15
li x11, 2415919032
fsw f14, 13(x11)
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 8
cpopw x19, x19
fsub.d f13, f14, f18, dyn
csrrs x14, fflags, x0
fmax.d f18, f13, f13
csrrs x15, fflags, x0
divw x13, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x18, x17, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x16, x19, x20
li x8, 2415919068
amomaxu.w.rl x19, x15, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x16
fltq.s x15, f19, f14
csrrs x19, fflags, x0
fsgnj.d f18, f14, f16
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x12)
fnmadd.s f13, f15, f14, f14, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
bext x14, x15, x15
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 3(x11)
csrrs x19, fflags, x0
fminm.d f19, f18, f20
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
fence.i
fence.i
fcvt.d.w f20, x18
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 58
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 63
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x18, 481
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x14
fminm.s f18, f14, f15
csrrs x15, fflags, x0
fadd.d f19, f13, f14, dyn
csrrs x19, fflags, x0
ctzw x17, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x14
fnmadd.d f16, f17, f13, f13, rne
csrrs x19, fflags, x0
fadd.s f20, f14, f17, rmm
csrrs x15, fflags, x0
divu x17, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1302
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x16, (x11)
fence.i
fround.s f17, f17, rtz
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x18, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence or, ior
fminm.d f14, f14, f13
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x20
li x11, 2415919050
lwu x16, 8(x11)
li x8, 2415919057
amominu.w.aq x13, x17, (x8)
mulw x17, x17, x18
li x8, 2415919043
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x19, (x8)
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x20, x14, 786
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x17
c.add x16, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x16, -1167
fmul.d f16, f17, f20, dyn
csrrs x20, fflags, x0
c.or x13, x13
c.add x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f17, f20, f20
csrrs x13, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x16
fence.i
fsqrt.s f14, f18, dyn
csrrs x19, fflags, x0
fnmadd.s f19, f14, f14, f16, rtz
csrrs x19, fflags, x0
fmv.d.x f18, x18
csrrs x18, fflags, x0
mulw x19, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x13, f18
csrrs x19, fflags, x0
c.or x14, x13
froundnx.s f16, f18, rtz
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 9(x10)
fround.d f13, f20, rmm
csrrs x20, fflags, x0
li x10, 2415919071
amomax.d.rl x14, x18, (x10)
c.nop
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 54
fsgnjx.d f13, f13, f18
csrrs x14, fflags, x0
slli x17, x16, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x14, x16, -1345
csrrci x16, mtval2, 4
li x12, 2415919049
amoswap.w x17, x15, (x12)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 11(x11)
csrrs x17, fflags, x0
fence.i
fnmsub.s f20, f14, f17, f18, rtz
csrrs x14, fflags, x0
fsgnjx.s f19, f14, f20
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x13, fflags, x0
fmv.x.d x14, f19
csrrs x20, fflags, x0
fmv.d.x f14, x19
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
mulhu x20, x17, x13
fmul.s f13, f19, f20, rup
csrrs x13, fflags, x0
sh2add x13, x20, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x17, x18, 41
fsqrt.d f17, f17, rne
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
ctzw x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 14
binv x14, x14, x15
ctzw x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x16, f14, dyn
csrrs x16, fflags, x0
andi x13, x16, -1013
li x11, 2415919042
amomaxu.w.rl x17, x20, (x11)
fmul.s f14, f16, f20, rtz
csrrs x13, fflags, x0
c.lui x16, 0xfffec
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fmv.x.w x18, f18
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f13, f17, f20
csrrs x15, fflags, x0
slti x19, x13, -1892
sext.h x14, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x16
li x8, 2415919058
amoswap.w.aq x20, x18, (x8)
max x20, x20, x16
li x9, 2415919056
fsw f18, 15(x9)
csrrs x17, fflags, x0
minu x17, x14, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x18, x17, 212
c.addw x15, x13
li x2, 2415919049
c.swsp x13, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.s x14, f19, dyn
csrrs x13, fflags, x0
fmv.d.x f18, x19
csrrs x20, fflags, x0
fence ow, ow
c.srli x15, 3
li x2, 2415919050
c.swsp x19, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x17, fflags, x0
c.addw x14, x14
ctz x18, x13
li x12, 2415919045
lwu x15, 9(x12)
fcvt.d.w f14, x19
csrrs x13, fflags, x0
sh1add x19, x17, x16
fsgnjn.s f17, f14, f14
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 14(x12)
csrrs x14, fflags, x0
fminm.d f13, f18, f20
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x17, x13, 1544
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
li x11, 2415919064
amoxor.w.aq x15, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x20, x16, x19
li x16, 17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, mcause, x16
fleq.d x17, f13, f18
csrrs x17, fflags, x0
fsqrt.d f18, f14, rup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x16, (x11)
fmv.x.w x15, f15
csrrs x19, fflags, x0
addi x14, x19, -1855
fcvt.s.d f14, f18, rdn
csrrs x20, fflags, x0
mulhsu x18, x15, x16
li x8, 2415919061
sb x20, 12(x8)
li x12, 2415919055
amominu.w.rl x18, x18, (x12)
li x11, 2415919072
fld f16, 1(x11)
csrrs x17, fflags, x0
sh3add x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919035
amomax.w.aqrl x17, x14, (x10)
addw x18, x17, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fsgnjn.d f14, f13, f14
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x13, fflags, x0
li x2, 2415919067
c.ldsp x14, 8(sp)
slli x13, x19, 17
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x10)
binvi x14, x15, 13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x13
fcvt.s.d f14, f14, rup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x13, x19
bclr x17, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x20, -1037
fnmsub.s f20, f18, f20, f13, dyn
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x15, (x11)
fsgnjx.s f16, f17, f17
csrrs x16, fflags, x0
srliw x15, x19, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f16, f18, f19, f18, rtz
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x20, (x12)
c.addi16sp sp, 16
li x10, 2415919064
li x15, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x13, x17, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x18, x18
fsgnjx.d f14, f18, f13
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 1270
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x14, x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x15, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 61
fli.d f16, 0.25
csrrs x15, fflags, x0
fcvt.s.lu f18, x19, dyn
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x16
bset x19, x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 27
sll x19, x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x17, x16
binv x18, x15, x18
addiw x18, x13, -1507
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x16, x19, (x10)
c.srai x14, 46
fleq.s x19, f17, f14
csrrs x16, fflags, x0
li x9, 2415919072
c.ld x15, 0(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1114
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraw x19, x15, x17
sext.b x13, x16
fcvt.s.l f15, x17, dyn
csrrs x16, fflags, x0
li x9, 2415919032
amoand.d.aq x16, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x16
fnmsub.s f20, f16, f15, f13, rup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x19
li x11, 2415919059
lbu x14, 10(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 5
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919047
amoswap.w.aqrl x17, x20, (x11)
fclass.s x14, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x19, x19
addw x16, x16, x15
li x2, 2415919061
c.swsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
clzw x16, x15
fltq.d x13, f15, f20
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x17
fsgnjn.s f20, f18, f18
csrrs x19, fflags, x0
c.ebreak
c.lui x17, 0xfffe7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919034
sw x15, 6(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x11)
orc.b x13, x13
li x10, 2415919052
amoor.d.aqrl x13, x15, (x10)
li x8, 2415919063
amomax.w.rl x16, x20, (x8)
srli x17, x20, 49
c.subw x13, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x19, f14, f13
csrrs x16, fflags, x0
li x2, 2415919045
c.swsp x17, 12(sp)
li x10, 2415919046
amoswap.d x16, x19, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x19, (x10)
li x10, 2415919033
amoadd.w x17, x15, (x10)
fleq.s x17, f13, f14
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x19
fmsub.s f13, f14, f14, f15, rne
csrrs x18, fflags, x0
fcvt.wu.d x18, f13, rdn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fmv.w.x f17, x15
csrrs x16, fflags, x0
binvi x19, x20, 52
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 6
fmaxm.s f20, f18, f18
csrrs x13, fflags, x0
fclass.d x16, f15
csrrs x15, fflags, x0
fence.tso
slli x14, x15, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x17
fcvtmod.w.d x14, f14, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rtz
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 48
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919059
amoand.w x15, x17, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x18, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x14, fflags, x0
fcvt.d.s f16, f20
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 21
fsgnj.s f14, f17, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x19, f15
csrrs x20, fflags, x0
fence.tso
flt.d x15, f20, f15
csrrs x17, fflags, x0
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x2, 2415919049
c.lwsp x15, 4(sp)
lui x15, 921600
fsgnjx.s f20, f16, f15
csrrs x13, fflags, x0
feq.d x17, f18, f15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f19, f14, f16, f20, rup
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 15(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x14, x18, x14
fmaxm.d f15, f20, f15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 11
sraiw x16, x19, 20
fsqrt.d f19, f20, dyn
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x17, 49
li x12, 2415919037
amominu.d x14, x15, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x20, x20, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x17, (x9)
lui x13, 905216
li x9, 2415919069
amoadd.w.aqrl x14, x13, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f20, f15
csrrs x18, fflags, x0
fcvt.s.d f19, f15, rtz
csrrs x15, fflags, x0
fmin.d f13, f18, f15
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x15, x15, x15
fsgnj.s f17, f19, f19
csrrs x19, fflags, x0
fcvt.lu.s x20, f13, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x18, x20
li x8, 2415919061
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x16, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f14, f19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
binvi x18, x17, 48
fcvt.s.lu f19, x17, rne
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x14, x17
max x20, x14, x13
li x10, 2415919048
amomin.w x18, x17, (x10)
li x10, 2415919045
amoor.d x16, x19, (x10)
li x12, 2415919046
c.lw x13, 4(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.andi x14, 29
fminm.s f17, f17, f18
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x20, x13, x14
mulh x16, x13, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x17, fflags, x0
li x11, 2415919071
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x17, (x11)
li x8, 2415919069
amoand.w.aqrl x13, x14, (x8)
fmsub.s f18, f15, f16, f19, rup
csrrs x14, fflags, x0
clz x17, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
fcvt.s.wu f15, x18, rne
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 2(x8)
li x12, 2415919072
amoadd.w.rl x16, x15, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
fle.d x17, f13, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x19, x13, 635
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f14, x18, rdn
csrrs x13, fflags, x0
fcvt.w.s x20, f20, dyn
csrrs x18, fflags, x0
sll x16, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.nop
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 23
li x2, 2415919070
c.lwsp x13, 12(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x19, -514
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x18, (x10)
rem x13, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x14, x14
fleq.s x19, f17, f18
csrrs x20, fflags, x0
cpop x13, x13
c.xor x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x13, x15, -949
c.and x15, x13
fcvt.l.d x14, f17, rne
csrrs x15, fflags, x0
minu x13, x14, x15
fleq.s x20, f17, f20
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x13
bexti x15, x13, 38
fcvt.d.w f13, x13
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919054
c.ld x14, 16(x8)
fsub.d f15, f20, f17, rup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x16
li x9, 2415919072
lhu x15, 4(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
bset x13, x17, x13
sh1add x17, x16, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x17, x15
sraw x20, x17, x14
c.lui x15, 0x17
fltq.d x13, f19, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x13
fcvt.wu.s x17, f18, rmm
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 1(x11)
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x18, 1815
clz x15, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x18, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
li x8, 2415919064
sw x20, 9(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x19, x17, x13
orc.b x16, x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 1(x10)
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, -31
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x20, (x9)
add x18, x20, x20
fence.i
mulw x18, x14, x15
li x10, 2415919061
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x14, (x10)
divu x17, x19, x13
sraw x14, x19, x18
fence.tso
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, -27
fcvt.s.lu f14, x19, dyn
csrrs x13, fflags, x0
fcvt.l.d x16, f17, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919070
fld f15, 14(x12)
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f13, f16, f15, f16, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 9(x10)
csrrs x13, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x20, x13, -503
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 9(x10)
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
li x11, 2415919069
sd x19, 4(x11)
c.ebreak
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x19, x14
sh2add x18, x13, x19
fcvt.lu.d x16, f18, dyn
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7094062193166474066 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1145062981561623793 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
clzw x13, x19
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x13
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x13
ctz x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x20, x19
fmv.d.x f14, x19
csrrs x19, fflags, x0
zext.h x15, x13
flt.s x20, f16, f16
csrrs x19, fflags, x0
c.subw x13, x14
li x16, 1141506316
csrrs x20, dcsr, x16
fsub.d f15, f18, f13, rmm
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x18, 12
sra x15, x14, x13
fcvt.d.s f19, f13
csrrs x16, fflags, x0
cpopw x20, x19
and x16, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x16, 508
fmax.d f20, f16, f18
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
li x8, 2415919059
lhu x13, 0(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x16, x15, (x8)
fmaxm.s f16, f20, f20
csrrs x18, fflags, x0
sll x13, x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x14, 57
fsgnjx.d f14, f18, f15
csrrs x19, fflags, x0
mulhu x16, x20, x13
sltiu x19, x13, -530
li x12, 2415919037
amomaxu.w.rl x16, x16, (x12)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x15
ctz x19, x18
li x10, 2415919070
fsw f14, 6(x10)
csrrs x19, fflags, x0
li x11, 2415919065
amominu.w x16, x13, (x11)
fadd.s f14, f13, f20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
fmsub.s f16, f19, f19, f20, dyn
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x15, x13
fsub.s f17, f16, f17, dyn
csrrs x13, fflags, x0
fsgnj.s f17, f13, f16
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x15, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x13, x20
fsqrt.d f19, f17, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x20, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x16
fnmadd.s f16, f14, f14, f19, rdn
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x13
remw x14, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
addw x20, x14, x13
li x8, 2415919070
amomin.d.aqrl x15, x17, (x8)
feq.s x13, f20, f13
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x16
slli.uw x19, x20, 10
c.xor x13, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sub x18, x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x18, (x11)
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x13, x18, x20
addi x14, x16, 1661
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x15, -25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x18, x13, x14
xori x20, x14, -140
c.sub x14, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
fleq.s x18, f19, f15
csrrs x19, fflags, x0
bseti x15, x16, 62
xor x14, x18, x19
c.addi x20, 22
li x11, 2415919070
fsd f19, 16(x11)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
sh1add x17, x19, x16
subw x19, x17, x16
fadd.d f14, f15, f15, rne
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
or x13, x14, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 10(x12)
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x16, f15, f19
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, -1322
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x10)
fnmadd.s f14, f18, f20, f19, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 12(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7910001914588420907 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3365870968617057023 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x17, x18
sltu x14, x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x20, x17
li x12, 2415919038
amoswap.w.aqrl x19, x14, (x12)
fence.i
fence.i
fclass.s x20, f16
csrrs x15, fflags, x0
fcvt.d.s f15, f20
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x15, 259
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f13, f17, f14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x20
fsgnjn.d f13, f14, f20
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919035
ld x15, 12(x8)
fminm.d f13, f19, f15
csrrs x14, fflags, x0
li x11, 2415919049
amoadd.d.aq x18, x17, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x13, x17
li x12, 2415919061
amomaxu.w.aq x19, x19, (x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 0(sp)
li x8, 2415919069
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x17, (x8)
fcvt.s.lu f15, x19, rdn
csrrs x16, fflags, x0
li x16, -9223372036854775795
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x16
srlw x14, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919055
c.sdsp x14, 8(sp)
slti x15, x13, -35
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x10)
fmv.w.x f18, x15
csrrs x19, fflags, x0
fli.s f16, 1.0
csrrs x15, fflags, x0
c.lui x16, 0xffff7
li x12, 2415919036
c.lw x13, 4(x12)
subw x17, x15, x20
c.mv x13, x20
li x8, 2415919037
amoswap.w x20, x19, (x8)
fcvt.d.l f14, x14, dyn
csrrs x14, fflags, x0
c.nop
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x15, (x12)
fcvt.l.d x16, f13, rup
csrrs x16, fflags, x0
subw x13, x17, x13
fnmsub.d f19, f16, f19, f13, rup
csrrs x19, fflags, x0
c.subw x14, x13
andi x15, x20, 17
fnmadd.d f18, f17, f17, f16, rdn
csrrs x19, fflags, x0
fnmsub.s f13, f17, f19, f19, dyn
csrrs x19, fflags, x0
mulh x15, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3685857365 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4220471150 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 8958179107331046700
csrrs x16, dpc, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x18, -569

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