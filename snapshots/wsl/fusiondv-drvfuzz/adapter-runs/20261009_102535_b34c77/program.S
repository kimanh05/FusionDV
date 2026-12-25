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
li x13, 0xc4d0aece1f717d55
li x14, 0x95b4f6ef7f007c
li x15, 0x4b53c50e99450774
li x16, 0x9f8018ebfc59fab7
li x17, 0x3f018d5580b8ac53
li x18, 0x95f5c36d7680b1dc
li x19, 0xbe8bfd71b0a14dd7
li x20, 0x1b8c9890657bdd10
li x8, 0x664b349f1a32decc
fmv.d.x f13, x8
li x8, 0xea93c6820e0300af
fmv.d.x f14, x8
li x8, 0x728f3e260cb67b11
fmv.d.x f15, x8
li x8, 0xa521be2e49c78ea9
fmv.d.x f16, x8
li x8, 0xbf746308b19868b
fmv.d.x f17, x8
li x8, 0x52ca83d41dc11512
fmv.d.x f18, x8
li x8, 0xd49a1444f7c705bd
fmv.d.x f19, x8
li x8, 0x19c5bbf611a599fa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3c4f966daa2539d
sd x10, 0(x9)
li x10, 0xb6ef3595f63db32d
sd x10, 8(x9)
li x10, 0x7482aa2d47a8becd
sd x10, 16(x9)
li x10, 0x2da71bcd7d3e70c4
sd x10, 24(x9)
li x10, 0x332574f5435bbc39
sd x10, 32(x9)
li x10, 0x35b9e08e94d00544
sd x10, 40(x9)
li x10, 0x98ba9a16fb3453fc
sd x10, 48(x9)
li x10, 0xce83133deab0e0d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x13, 39
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x15, (x11)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 4(x12)
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x14, x15
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x13, x19, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
add x14, x20, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x19, x19, x16
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 15(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x17, (x11)
lui x19, 315392
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 2
fence w, iow
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x17
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x17, (x10)
fltq.d x19, f18, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f18, f15, f15
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 19
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x13, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x18, x20, 425
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x19, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -497
fnmsub.d f17, f13, f13, f18, rmm
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2003610593 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3968893664 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x15
csrrci x17, mtval2, 11
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f14, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 16(x9)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x19
fmsub.d f16, f13, f13, f18, dyn
csrrs x16, fflags, x0
fmaxm.d f13, f15, f20
csrrs x13, fflags, x0
fence ior, r
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
and x18, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 14
fmaxm.s f20, f14, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 7(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
c.nop
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x20
fmaxm.d f19, f18, f14
csrrs x16, fflags, x0
li x11, 2415919050
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x13
li x8, 2415919040
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x20, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.d f16, 0.625
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x20, x15, x15
fnmadd.s f17, f17, f17, f14, rmm
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 7(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -11
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 29
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x13, x13
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x18, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x20, x13, -132
fsgnjx.d f15, f17, f17
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x16
fmsub.s f20, f14, f14, f16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919070
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x16, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x17, 10
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x18
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f20, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x15, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x15, x18, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 44
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 855246439 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2496480099 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 63
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x16, (x11)
fli.s f17, 1.25
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 44
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 8
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 7(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x16, x19, 47
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x20
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 16(x8)
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 13
fli.d f19, 256.0
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x15, x20, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x15, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x13
fence.i
fmaxm.s f19, f18, f15
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
fltq.s x15, f13, f18
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x13, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x19, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x20
fence iow, io
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f20, f14, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x18, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
or x19, x20, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 3(x11)
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x20, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x18, x16
fsgnjn.s f20, f14, f14
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x15, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 503928162 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rdn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x13, x19
li x8, 2415919043
li x17, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x8)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x13, x16
fsgnjn.s f16, f16, f16
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x18
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 2(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x20, x15, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x16, (x12)
c.ebreak
li x8, 2415919047
li x13, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x15, (x8)
fsgnjx.s f13, f18, f18
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x13, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x18, x13, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x15, x15
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x20, (x9)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 15(x10)
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x15, 0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 10(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fli.s f13, 2.0
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -479607785962063906 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6745213534466370504 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
max x13, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x15, 77824
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 2(x12)
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
fence.i
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x13, (x10)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 10(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x18, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x16
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x18, x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x19, (x12)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 27
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 5(x9)
csrrs x14, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 8
fltq.s x18, f13, f18
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x19, x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x16
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x16, x17
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 12(x11)
c.li x15, -3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f14, f19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x18, (x10)
li x9, 2415919035
li x14, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x14, (x9)
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 13(x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 13(x8)
fmaxm.s f14, f15, f17
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 6
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x11)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x19, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1883
li x16, -6527897867210011011
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f15, f14, f14, dyn
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x15, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 47
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x14, x15, 720
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 4
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x17, -137
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f14, f18
csrrs x19, fflags, x0
fmaxm.d f18, f17, f13
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x20, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x15, x20, x14
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 6(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x20, 2015
li x16, -6526226584212682736
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, time, x16
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x14, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x13, x18, x14
c.li x15, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 45
li x11, 2415919062
li x19, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x14, (x11)
fmadd.s f15, f17, f17, f17, dyn
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, -171
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 13(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x19, x17
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x13, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x19, x16, x14
c.nop
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 3
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x13, x13
fsgnjn.s f19, f14, f14
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f20, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rmm
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rmm
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x19, (x12)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x19
fadd.s f14, f18, f18, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -26
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 2(x12)
csrrs x17, fflags, x0
fli.s f17, 0.3125
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919045
li x17, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x14, (x10)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919071
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x19, (x8)
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x19, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 52
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x18
fminm.d f14, f19, f18
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x18, fflags, x0
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x19, 1501
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x14, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x14
fltq.s x19, f19, f16
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 8(x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x19, 11
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x16, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -8
fli.s f20, 1.75
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f20, f14, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x14, f13, f16
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rmm
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x19, x14, x19
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x17
fmaxm.d f15, f17, f13
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x20
c.li x18, -17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rne
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919063
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x14, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x16, x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x19, x16, 21
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f16, f13, f13
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x14
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 10(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x19, dscratch0, 30
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 39
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x15, 753664
fnmadd.s f16, f18, f14, f14, dyn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 23
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x8, 2415919064
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x17, (x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x14
fence.i
li x10, 2415919037
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x13, fflags, x0
fnmadd.s f18, f20, f18, f18, dyn
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x17
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x16, 1387
li x11, 2415919036
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x17, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -1054
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x13, x14
li x11, 2415919066
li x16, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x19, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x20, x20
fence.i
fli.s f19, 0x1.0p-16
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x17, -27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x15, x18, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x18, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x13, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x16, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x18, 561
fleq.s x18, f17, f13
csrrs x20, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 5(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
or x20, x13, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x19, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x15, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
fmsub.d f17, f16, f16, f16, rdn
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 40
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x16
fsgnjx.s f17, f18, f18
csrrs x19, fflags, x0
fli.s f13, 0.5
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x17, fflags, x0
fence ow, or
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 35
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -1957
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x19, (x8)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x17
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x16, 19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x19
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 0(x11)
csrrs x17, fflags, x0
fnmadd.s f15, f15, f15, f16, dyn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x17
li x8, 2415919042
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x18, (x8)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 12(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x19, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 2
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 10(x10)
lui x17, 589824
fmaxm.s f14, f17, f17
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 612
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x16, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x19, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x18, x18, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x19, x14
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x16
li x8, 2415919041
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x16, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x15, -916
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x16, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 45
li x10, 2415919034
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 580641382730027528 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9047387344630963036 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x17
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x8)
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x19, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x19, x15, -87
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x19, x19
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x20, 26
fsgnjn.s f20, f19, f19
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x13
li x13, 3
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x13
fminm.d f19, f15, f18
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x16, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rmm
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x9, 2415919036
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x17, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x14, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rtz
csrrs x19, fflags, x0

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