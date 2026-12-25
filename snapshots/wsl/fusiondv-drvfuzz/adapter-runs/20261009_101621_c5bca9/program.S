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
li x13, 0xa769315e7a8fd622
li x14, 0x72cb9039eb5a2034
li x15, 0x427969038eda8b
li x16, 0x8fee4ed57bf3a7ad
li x17, 0xc9f104cbd0314abc
li x18, 0xb9b59fcf242d658d
li x19, 0xb14595b4b875d83a
li x20, 0xfcf4eab149828d53
li x8, 0x70f7d21ffffc54c6
fmv.d.x f13, x8
li x8, 0x2f71ca2761b9c4c
fmv.d.x f14, x8
li x8, 0x1c5e2962da25ebaf
fmv.d.x f15, x8
li x8, 0xcb88985ec2c45049
fmv.d.x f16, x8
li x8, 0x4d3ac78d520ba19e
fmv.d.x f17, x8
li x8, 0x3eb0a66f392e23b3
fmv.d.x f18, x8
li x8, 0x274fa51fd30342bd
fmv.d.x f19, x8
li x8, 0x71a976a70aaaf6e0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3520a89d448c1690
sd x10, 0(x9)
li x10, 0x448b852264bb94de
sd x10, 8(x9)
li x10, 0x906f656886030e0e
sd x10, 16(x9)
li x10, 0xffd0d6372a627c7d
sd x10, 24(x9)
li x10, 0xd281a51f711c1d71
sd x10, 32(x9)
li x10, 0xf68fa00f68f4f82f
sd x10, 40(x9)
li x10, 0x9bd54f99f67ab46a
sd x10, 48(x9)
li x10, 0x44dd0f1ec2a12048
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x13, -1141
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x16, -958
fence.i
li x10, 2415919052
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x17, (x10)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919035
sh x18, 4(x10)
c.subw x14, x13
sllw x13, x19, x19
c.lui x18, 0xfffe9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 371721928 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 636953116 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x17, x18
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 5(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x15, x13
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x19, f17, f18
csrrs x14, fflags, x0
mulhu x18, x19, x20
c.srli x14, 55
li x14, 1 # SDModel boundary_value: integer boundary operand
max x19, x14, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x18, (x9)
li x10, 2415919070
lw x16, 2(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rmm
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919042
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x14, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x14
li x9, 2415919045
lwu x18, 16(x9)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f13, f13, f15, dyn
csrrs x15, fflags, x0
fence irw, io
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, -1838
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919054
amoadd.w.rl x16, x13, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x15, x18
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 6(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x13, 1980
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh2add x15, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919071
amomaxu.d.rl x17, x20, (x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x14, 51
fence.i
mulw x15, x14, x17
fli.d f13, 0.5
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x13, fflags, x0
li x14, 8009414885464613112
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 0(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x13, x14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x17, 172032
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x16, (x10)
fcvt.d.l f13, x20, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f18, f17, f17, rtz
csrrs x16, fflags, x0
li x12, 2415919047
amomaxu.d.rl x18, x17, (x12)
fsgnjx.s f14, f17, f17
csrrs x18, fflags, x0
maxu x13, x16, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x20, fflags, x0
fmv.w.x f14, x18
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x14, x14, 30
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x16
cpop x20, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -504449034001149630 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2906332631242514821 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f17, f16, f16, rne
csrrs x17, fflags, x0
fsgnjx.d f16, f16, f20
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 7(x10)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 4(x11)
fence.i
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x12)
fmaxm.s f19, f15, f18
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x14, 17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x16, x17
li x13, 1107363588
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919037
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x13, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
fmv.d.x f15, x14
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x14, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x19, x17
fcvt.l.s x17, f18, rup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x15, x15, x14
fsqrt.d f14, f15, rup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x13, x19, -1455
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x18, fflags, x0
fsgnj.d f17, f15, f13
csrrs x18, fflags, x0
fle.d x18, f17, f13
csrrs x20, fflags, x0
srli x16, x17, 52
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmaxm.d f19, f15, f16
csrrs x14, fflags, x0
li x10, 2415919069
c.sw x13, 8(x10)
li x8, 2415919034
flw f18, 10(x8)
csrrs x13, fflags, x0
li x9, 2415919067
li x20, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x18, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 28
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srli x19, x19, 36
fmax.d f15, f13, f19
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fli.d f19, 0.25
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x16
fltq.d x20, f15, f16
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x20, 1395
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x13, x20, -378
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x16, 0xffff2
li x12, 2415919051
amominu.d.aqrl x13, x19, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x14, -23
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 42
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x20
li x10, 2415919041
amomaxu.d x13, x18, (x10)
li x10, 2415919038
amomaxu.d x18, x16, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1920
li x10, 2415919043
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x17, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919071
amoxor.d.aq x19, x17, (x10)
li x10, 2415919063
fsw f13, 15(x10)
csrrs x15, fflags, x0
li x11, 2415919058
sw x13, 16(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fcvt.d.w f17, x15
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f15, f16, f20
csrrs x14, fflags, x0
fmax.d f16, f19, f16
csrrs x13, fflags, x0
fround.s f19, f20, rdn
csrrs x18, fflags, x0
li x11, 2415919044
sd x17, 9(x11)
div x20, x13, x18
li x11, 2415919044
fsd f20, 1(x11)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -9
fcvt.lu.s x20, f18, rtz
csrrs x16, fflags, x0
fmaxm.s f13, f20, f17
csrrs x20, fflags, x0
li x18, 4
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, frm, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x17, x18, x15
fmsub.s f18, f15, f18, f19, rne
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x14
fli.s f18, 1.0
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x12)
fsgnj.d f16, f18, f18
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
li x11, 2415919049
lb x15, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ir, irw
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x19, (x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, -2
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x20, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x17, x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 5
li x8, 2415919032
sh x17, 10(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919057
c.sd x14, 16(x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 19
li x10, 2415919055
amoadd.w.aqrl x13, x14, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x13, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 0(x12)
li x11, 2415919061
amomax.w x17, x19, (x11)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
fnmadd.d f15, f15, f15, f17, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f15, f20, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
fcvt.w.s x14, f13, dyn
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x8)
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x19, x18, x13
fence ir, ir
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.srai x14, 59
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x2, 2415919072
c.sdsp x17, 0(sp)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 14(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x17
sh2add.uw x13, x17, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919041
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x13, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x18, (x12)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x16, x13, 574
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919071
li x15, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x17, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, dyn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x19, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x16, 187
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fleq.s x13, f13, f17
csrrs x15, fflags, x0
fli.s f15, 0.875
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x19, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x17
fsgnjn.s f18, f14, f13
csrrs x17, fflags, x0
fadd.s f14, f16, f17, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 16(x10)
li x9, 2415919065
sw x18, 8(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rmm
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 49
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x8, 2415919063
amomin.d x13, x17, (x8)
fnmadd.d f18, f15, f15, f20, dyn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 7(x11)
fmul.d f15, f20, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x20, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x15, 9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x18, f18, rtz
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x13, x20, 243
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x17
li x12, 2415919063
amomin.d.rl x20, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 9(x12)
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x15, x14
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.s x20, f20, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x16, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x17, fflags, x0
li x18, -8863947753280219043
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x18
divu x19, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x16, x17, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binv x16, x16, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2639846906 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f15, f14
csrrs x16, fflags, x0
fclass.s x16, f19
csrrs x14, fflags, x0
li x11, 2415919052
c.sd x15, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -5
fcvt.d.l f17, x16, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 1
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x14, x19
fsgnjx.d f15, f18, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x18, x19, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
max x17, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x20
min x14, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh1add.uw x20, x19, x13
li x8, 2415919066
lbu x13, 16(x8)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x8)
c.lui x15, 0xffff8
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 13
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x14
fmax.d f15, f15, f13
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x20, x19
clz x16, x14
sh3add.uw x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
cpop x13, x19
li x10, 2415919072
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x19, (x10)
li x11, 2415919051
lb x19, 1(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x15, (x10)
xori x20, x20, -1580
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x20, x18, 1013
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
c.li x20, 21
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x15
li x8, 2415919035
lbu x14, 3(x8)
clz x15, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f14, f18, f18
csrrs x14, fflags, x0
c.ebreak
fminm.s f15, f17, f15
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x20, x16
li x12, 2415919036
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x19, (x10)
fli.d f13, 3.0
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x15, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x17, x14
c.lui x15, 0xfffe5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 2
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 4
fli.s f20, 0.375
csrrs x16, fflags, x0
li x8, 2415919034
c.sd x13, 0(x8)
fminm.d f14, f13, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1082698496 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x18, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -2
fmv.x.w x15, f14
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f16, f13, f13
csrrs x15, fflags, x0
fsgnjn.s f17, f18, f18
csrrs x14, fflags, x0
orc.b x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x13, fcsr, 5
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x13, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x13
bexti x19, x16, 11
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x20, 909
fleq.d x19, f16, f17
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 3(x12)
fnmsub.s f15, f17, f16, f16, dyn
csrrs x16, fflags, x0
fcvt.l.s x13, f14, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x16, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 37
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x18
fcvt.s.wu f13, x15, rne
csrrs x20, fflags, x0
fleq.s x13, f17, f13
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x20, (x11)
fence.i
fleq.d x20, f13, f19
csrrs x17, fflags, x0
fle.s x17, f17, f20
csrrs x15, fflags, x0
feq.s x18, f17, f17
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrsi x17, dscratch1, 27
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x19, x13
fcvt.d.l f14, x18, rup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x16, -268
li x11, 2415919068
amoswap.d.aq x16, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x11, 2415919048
amomin.w x20, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1194829977 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 66609368 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rtz
csrrs x20, fflags, x0
li x12, 2415919045
sd x20, 13(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, dyn
csrrs x20, fflags, x0
li x11, 2415919033
sd x20, 1(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x12, 2415919051
lwu x16, 16(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
fence.i
fmul.d f15, f20, f17, rne
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rne
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rne
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 49
fminm.d f16, f15, f14
csrrs x17, fflags, x0
fmaxm.s f17, f19, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x14, f18, f18
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x11, 2415919063
amoadd.d.aq x15, x13, (x11)
fli.d f19, 0.75
csrrs x15, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 14(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x14, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x13
li x8, 2415919067
amoand.w.aq x14, x19, (x8)
addw x19, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x16, x20, 2016
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4893314525646657098 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5101537261269155469 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x15, f16, f20
csrrs x19, fflags, x0
li x10, 2415919045
ld x16, 2(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x11, 2415919055
ld x17, 16(x11)
rem x17, x15, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f16, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919038
flw f15, 3(x8)
csrrs x17, fflags, x0
ctz x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 35
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x17
fmsub.s f18, f14, f14, f19, rtz
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x16, -264
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x20, x16, x17
fence.i
sub x14, x14, x20
addi x16, x14, 651
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x18, (x8)
sltu x15, x14, x20
addiw x13, x14, -205
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 16(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x13, x13, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x14, fflags, x0
fsub.d f14, f16, f13, dyn
csrrs x19, fflags, x0
srli x19, x15, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x14, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x13, x19, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
fcvt.s.d f15, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 5(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 40
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 7(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x18, x17
sub x20, x14, x13
binvi x13, x20, 28
fcvt.d.wu f15, x18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 21
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 15(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x16, x16, (x11)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 1(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
fle.d x16, f15, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 5(x8)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x13
fmaxm.d f18, f19, f13
csrrs x15, fflags, x0
sh2add x16, x16, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x15, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x20, x19, 996
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x18, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x18
bclr x19, x20, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x13
sub x15, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x12)
li x12, 2415919052
amomaxu.d.rl x13, x18, (x12)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 14(x12)
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srl x20, x16, x15
ctzw x17, x13
fltq.d x15, f16, f17
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x13, 685
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x15, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, dyn
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x18
fli.s f14, 1.5
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x17, x19, 39
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -1
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x20, x17, -2013
slt x19, x17, x15
divu x20, x19, x20
div x19, x20, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 9(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x14
fence iorw, ir
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x18
sltiu x20, x14, -1348
fence.i
fltq.d x20, f20, f16
csrrs x13, fflags, x0
c.lui x17, 0x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919061
lw x19, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f13, x16
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x20
sll x16, x13, x20
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4679012405178858344 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
bexti x13, x18, 32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x17
slt x20, x20, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x19, x14, 533
fence.i
fmadd.d f15, f13, f16, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x17, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x13, (x10)
fcvt.lu.s x17, f14, rdn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
and x15, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x17, -1846
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x14, x15, (x8)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
li x12, 2415919032
li x20, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x14, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x18, x13, -1659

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