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
li x13, 0xc96451ec6315f30f
li x14, 0xee8484c24b91d44f
li x15, 0xa1c64dd25293ef9
li x16, 0xef5cc7da87b11d32
li x17, 0xde1191e20db50371
li x18, 0xff1254a09dfcef69
li x19, 0xcd53463d48b85935
li x20, 0x718d9316b9364ca
li x8, 0x980458fd5014a989
fmv.d.x f13, x8
li x8, 0x27596a79193c96fd
fmv.d.x f14, x8
li x8, 0x4ad5e733cc1a85ad
fmv.d.x f15, x8
li x8, 0xe37f731b87965290
fmv.d.x f16, x8
li x8, 0x441fe0dcd8f8ca9f
fmv.d.x f17, x8
li x8, 0x5987c77ea5fa4597
fmv.d.x f18, x8
li x8, 0xa56389225d55036
fmv.d.x f19, x8
li x8, 0x2655c2792953cb60
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38793df2961a950
sd x10, 0(x9)
li x10, 0xd689b6ebf3b29c68
sd x10, 8(x9)
li x10, 0xfcee283c552c27e
sd x10, 16(x9)
li x10, 0xa4b7326079515edf
sd x10, 24(x9)
li x10, 0x48d59cd7dde9279b
sd x10, 32(x9)
li x10, 0xb26a6fe44c0d211f
sd x10, 40(x9)
li x10, 0x97ba67c0adcae7b2
sd x10, 48(x9)
li x10, 0xe48a6c62745144ab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x16, x16
fence.tso
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x18
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 6(x10)
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x14, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x13, x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -25
lui x16, 258048
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 2(x9)
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x19, x16
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x17, x15, 382
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x18, x19, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x20, -752
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x13, x16, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rtz
csrrs x15, fflags, x0
fsgnj.s f20, f17, f17
csrrs x18, fflags, x0
fltq.d x20, f19, f17
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x17
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x19, x13, x17
fence.i
fli.d f13, 0.375
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
fmax.s f20, f17, f17
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
fltq.d x20, f18, f18
csrrs x16, fflags, x0
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x15, x17, 1991
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rup
csrrs x13, fflags, x0
c.lui x14, 0xfffec
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x20, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x16, x16
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x19, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919035
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x15, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x17, x20
fence i, ow
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x16, -1097
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 1(x11)
fminm.d f18, f17, f16
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rmm
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 39
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1711856559 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4190951024 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f20, f18, f18, f13, rtz
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x15
fmadd.d f19, f16, f16, f19, dyn
csrrs x15, fflags, x0
fmaxm.d f16, f18, f15
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x16
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 12(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x16, fflags, x0
li x8, 2415919072
li x19, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x17, (x8)
fli.d f14, 0x1.0p-7
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x14
lui x18, 884736
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 13(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x16, 62
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3784482518 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1465025542 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x18, x15, 379
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f19, f13, f14
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x18, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 61
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x18, x14, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x16, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x18, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rup
csrrs x14, fflags, x0
li x20, 23
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x14, 882
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919064
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x19, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x18
fltq.s x17, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5962634982681369234 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3508379525021918126 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x18, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x14, x20, 1840
fminm.d f14, f16, f16
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x19, (x12)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x16, (x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x15, x16, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x13, x19, -562
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7329380645739755901 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x19, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x17, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 23
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x19, -1786
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x16, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x18, x19
li x11, 2415919041
li x17, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x16
fence.tso
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x14, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x16, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x16
fltq.s x17, f15, f19
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x18, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, dyn
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -7
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x14, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
fleq.s x17, f13, f14
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x17
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 8(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 1264
fle.d x20, f16, f16
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x18, x17
c.nop
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x19
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x13, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x14, x17
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x14, x14
lui x18, 630784
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x14, 55
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x13, x13, x17
fence.i
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 16(x9)
csrrs x15, fflags, x0
li x12, 2415919040
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -1355
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x17, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rtz
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 2(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
or x15, x17, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x14, x13, 468
fltq.d x16, f20, f17
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 2(x10)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x15, -6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x15, 36
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 13(x8)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x15, x15, 1035
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
fmaxm.s f20, f20, f15
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x15, 1794
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x8)
fli.s f16, 1.25
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x18, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rmm
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x19, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 7381438225635755146
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, mscratch, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x14, 20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 0(x8)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x13
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x13, (x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x19, fflags, x0
c.lui x15, 0xffffe
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x16, -744
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x18, x14
c.li x15, -27
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 44
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 0(x12)
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fle.s x18, f16, f16
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x19, (x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 4(x12)
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, dyn
csrrs x14, fflags, x0
li x9, 2415919053
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f17, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 525
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x16, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rtz
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x19, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x19, 3763870088482164644
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f13, f20, f14
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919060
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x20, (x12)
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 2(x8)
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, -20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x19, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 19
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 10(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 54
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -1959
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x20, (x12)
li x11, 2415919041
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x16, (x11)
fmsub.s f18, f14, f14, f16, rtz
csrrs x20, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x19, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f20, f15, f15, rup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x19
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 8(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 24
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x16, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rdn
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x18, -228
fltq.s x13, f17, f14
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5438660611789314737 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9194172982064389166 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 12
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x14, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rne
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x17, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x13, x20, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 13(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x18, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x17, x15, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x17, x13, x18
fli.s f19, 1.25
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
lui x13, 868352
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x16, (x9)
fmaxm.d f15, f17, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x18
fminm.d f18, f19, f14
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1161
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, -1314
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 18
li x20, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x19, x17, 1056
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x17, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x18, -1790
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x18, 8
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x18
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x16
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 4(x11)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 1013
fleq.s x18, f13, f16
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x18, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x20
fli.s f16, 0.75
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x13, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x17, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x17
fsgnjx.s f13, f19, f19
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 6(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 28
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rne
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 0(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919040
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x17, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x14, (x9)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x20, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 7
fleq.d x13, f20, f19
csrrs x13, fflags, x0
li x8, 2415919052
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x20, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x15, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x13, x15, (x10)
fltq.d x15, f19, f14
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 57
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 653
fli.d f17, 0.375
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x20, x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x20, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x20, x18, x15
li x20, 3704504612097102281
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval2, x20
fence iorw, or
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x15, f18, f13
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x20
c.li x13, 26
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x15, x13, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x18, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x13, 1479
fnmadd.d f16, f19, f17, f17, rtz
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x14, x13
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 0(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x13, x15, (x10)
fmadd.d f14, f18, f20, f20, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f19, f19, f14
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
min x14, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 5(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x19
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x15, (x8)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x18, -448233732236313746
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x15, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x13, (x11)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x17, (x12)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x20
c.lui x15, 0xffff2
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x19, fflags, x0
fnmsub.d f18, f16, f16, f13, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x19, -1463
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x15, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 36
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 11
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fltq.s x13, f18, f15
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x17
fence iow, ir
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 88
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x20, fcsr, x19
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
fltq.d x13, f20, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 9(x8)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 3(x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x16, 531
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x20, x14, x19
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 2(x8)
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x15, x20
li x11, 2415919039
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x18, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x20, x16, -304
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 31
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x17, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f13, f18, f18, f16, dyn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x15
li x11, 2415919070
li x18, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x17, (x11)
fminm.s f14, f15, f20
csrrs x17, fflags, x0
fltq.s x18, f13, f16
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x16, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 0(x8)
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 15(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x19
fsgnjn.d f19, f13, f13
csrrs x20, fflags, x0
fmul.s f18, f15, f15, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x20, 21
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x19, x18, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x20, x18
fli.d f16, 0.3125
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 35
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x14, (x11)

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