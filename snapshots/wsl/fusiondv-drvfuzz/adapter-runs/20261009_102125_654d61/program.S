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
li x13, 0xc8b9961e78cdcd19
li x14, 0x3d924448619c6395
li x15, 0xd72f33076eae3663
li x16, 0xb58cf48852a6160b
li x17, 0xc8fc9694399267fa
li x18, 0xf417cb11a581cc96
li x19, 0xc50a1af815f7da51
li x20, 0xf0b65bd5aa717a5c
li x8, 0xa824493c998d284c
fmv.d.x f13, x8
li x8, 0xcf66e18b6a030259
fmv.d.x f14, x8
li x8, 0x61ca027239875584
fmv.d.x f15, x8
li x8, 0xd9fc9ca15ec2aafc
fmv.d.x f16, x8
li x8, 0x7d81a694e5d85a94
fmv.d.x f17, x8
li x8, 0xf0ee048fecbd21d7
fmv.d.x f18, x8
li x8, 0xd1845a5bb3574ac3
fmv.d.x f19, x8
li x8, 0xdb464a92f47aaa4b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcdfd8d4b3598d325
sd x10, 0(x9)
li x10, 0x40a2e613298ad3aa
sd x10, 8(x9)
li x10, 0x2b10a4ef8a9584cc
sd x10, 16(x9)
li x10, 0xa03d2dc870e7ebee
sd x10, 24(x9)
li x10, 0xaedf1ceb52a96715
sd x10, 32(x9)
li x10, 0xc5f171d555032a6d
sd x10, 40(x9)
li x10, 0x1fabb7ebfd062bb2
sd x10, 48(x9)
li x10, 0x68e2c02490a90322
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x16, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x20, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x16
fle.s x20, f13, f13
csrrs x17, fflags, x0
li x12, 2415919057
li x16, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x20, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fltq.d x15, f13, f13
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 13(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 43
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x13, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 51
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x20, (x9)
fltq.s x13, f20, f15
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x20, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x17, 13
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x13, 130
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 21
fmaxm.d f14, f20, f18
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x20, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x13, (x12)
fmadd.s f15, f17, f14, f14, rmm
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x18
fltq.d x16, f18, f17
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919072
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x18, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 22
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 27
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x16, x17, (x10)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 11(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4083060180 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2964645104 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x13, f19, f19
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x16, (x12)
c.li x15, -20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x15
c.li x13, 28
fltq.d x18, f17, f15
csrrs x19, fflags, x0
fadd.d f20, f15, f15, rdn
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, rmm
csrrs x20, fflags, x0
fminm.s f19, f13, f13
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x14, x13, -1449
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 5
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f16, f13
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x20, -787
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 14
fmax.s f18, f14, f14
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x15, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x16, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x18
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x16, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x20
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x9)
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x16, 3207814125180947967
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch1, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
or x17, x14, x19
fleq.s x14, f15, f19
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x15, (x12)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 12(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
min x16, x20, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
min x19, x16, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x19, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x13, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 13(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 41
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, dyn
csrrs x13, fflags, x0
fence.tso
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x14, x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x15, x14
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x17, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 36
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x20, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f18, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 28
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 27
fsgnjx.s f13, f20, f20
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x17
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x16
fmsub.d f18, f17, f18, f18, rmm
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x14, (x12)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 10(x9)
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x14
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 7(x9)
csrrs x15, fflags, x0
li x19, 3507329906183831657
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch1, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f20, f15
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x20, 223
fnmsub.d f15, f16, f16, f20, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x13, -460
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rup
csrrs x14, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 34
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x16, x14
fmax.d f18, f20, f20
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x13, x14
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 36
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 16(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x17
fence iorw, w
li x9, 2415919052
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x18
fltq.d x15, f18, f19
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -836
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x18, x13, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x16, 535
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 9(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x19, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 4(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x19, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 83
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 16(x10)
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f17, f19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 14(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x19, f18, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x9)
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 1
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 0(x9)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f16, f15, f16, f16, rup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x14, fflags, x0
fminm.s f13, f19, f13
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 0(x8)
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
min x20, x20, x20
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 10(x10)
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x14, x13, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x16, x20, 25
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 4(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 3(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x15, (x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 12(x11)
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x19, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 6(x9)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x11)
flt.s x14, f18, f18
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x8, 2415919037
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x18, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 58
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
add x20, x15, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 2
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x13, -1742
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 4520003565875332367
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, mscratch, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0xfffe7
li x8, 2415919062
li x16, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x17, (x8)
fence w, io
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x19, x19, 13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x18
fadd.d f15, f20, f20, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x20, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x17, -991
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1926475100 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3864061284 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x17, x19, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x20, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f17, f14
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rne
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, -32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 9(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f13, f17, f17, f16, rup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x15, x14, x13
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x17, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 4(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x13, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x14, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rtz
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x16, x15, x14
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 7(x11)
fmaxm.s f16, f20, f16
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x17, 359
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x17, x18, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
max x18, x17, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 1
fmax.d f16, f20, f20
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 15(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 24
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x20, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1107529996
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 58
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x15, x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x18
c.nop
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 5(x8)
csrrs x18, fflags, x0
fmaxm.d f13, f20, f20
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x15, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x13, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x15
fleq.d x18, f16, f16
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 4(x11)
csrrs x14, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x20, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x8)
li x8, 2415919067
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x18, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 28
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x13, -583
fleq.s x14, f16, f19
csrrs x20, fflags, x0
fmaxm.s f16, f20, f20
csrrs x18, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 16(x12)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x17, x13, 831
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x14, x13, 336
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x15, 1619
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence w, orw
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x15, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x18, (x10)
li x10, 2415919042
li x19, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x18, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x14, x19, x17
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x13, x19
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x17, (x9)
fmadd.s f20, f20, f18, f18, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 51
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x15, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x17, 0x1e
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
min x14, x13, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 36
fsgnjx.s f20, f13, f13
csrrs x17, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x17, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 3(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x18
fence or, iow
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 14(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
lui x13, 77824
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x16
fence.i
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 11(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x17, (x8)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 33
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x17, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x13
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 12(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x18, 41
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f19, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x18, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rdn
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 11(x10)
csrrs x15, fflags, x0
li x11, 2415919037
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x15, (x11)
li x19, -5043746240239819810
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, cycle, x19
fnmsub.d f13, f14, f14, f16, rne
csrrs x20, fflags, x0
li x12, 2415919041
li x15, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x16, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x19, 29
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x8)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x9)
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x15, (x8)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f18, f14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 16(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4043812451 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -508
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 32
fsgnj.d f15, f14, f14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x13, (x9)
fence ior, iorw
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x17, (x8)
fleq.s x16, f18, f19
csrrs x15, fflags, x0
li x8, 2415919061
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x17, (x8)
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rtz
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1560
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x13
csrrsi x19, dpc, 5
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 6(x10)
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x16, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x17, x20, -771
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x19, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x16
fence.i
fence ir, or
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x17
lui x18, 860160
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x14, -1869
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
fdiv.s f16, f18, f18, rmm
csrrs x19, fflags, x0
fence iw, iw
c.lui x19, 0x16
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x17
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 4(x9)
fminm.s f14, f15, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f18, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x13, 60
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 1(x11)
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x20, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x19, x18, 57
fmaxm.d f19, f19, f15
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x17
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 57
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 12
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x15, x18, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x13, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 9(x11)
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
c.ebreak
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 14(x11)
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x16, 1371
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x18
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 12(x11)
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 8(x12)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x16
fmaxm.d f14, f13, f19
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x19, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x13, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x19, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919036
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x16, (x11)
fltq.d x15, f18, f14
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x18, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x14, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f18, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x16
csrrsi x17, dpc, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 10
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x18, (x8)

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