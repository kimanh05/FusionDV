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
li x13, 0x91dfc42567113b99
li x14, 0xd6b3f03838e32c3c
li x15, 0x9ae92351526ecddb
li x16, 0x216bc5c7a5c68660
li x17, 0x17300046b2f50565
li x18, 0x7ca142da007f2ef
li x19, 0xbf5acf8b0638a702
li x20, 0x1679bfbc036779d3
li x8, 0xc1fe868d560779b7
fmv.d.x f13, x8
li x8, 0xaa5e6f060e88c178
fmv.d.x f14, x8
li x8, 0x80bfc5712523a870
fmv.d.x f15, x8
li x8, 0xc7a4afcd2d6d4231
fmv.d.x f16, x8
li x8, 0xc4b7ad92ffc4a710
fmv.d.x f17, x8
li x8, 0x40053771b3c76c57
fmv.d.x f18, x8
li x8, 0xd057de9926e330f7
fmv.d.x f19, x8
li x8, 0xf1707a22a20768ad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeabba67f42a56062
sd x10, 0(x9)
li x10, 0x2b997c17f8496062
sd x10, 8(x9)
li x10, 0xd320e9ec216351c5
sd x10, 16(x9)
li x10, 0xd3c7d1c623d31776
sd x10, 24(x9)
li x10, 0x1c57eb4a990ea1dd
sd x10, 32(x9)
li x10, 0xd5a0be198a975474
sd x10, 40(x9)
li x10, 0xfccbd0ea89babaac
sd x10, 48(x9)
li x10, 0x33d94427388816e6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x9)
froundnx.d f18, f17, rdn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rtz
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x17, f17, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x16, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 26
fmaxm.s f16, f14, f14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x19, f17, rtz
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x18, -426
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 10(x8)
csrrs x15, fflags, x0
fcvt.s.l f15, x13, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919037
amominu.w x20, x18, (x8)
fminm.d f20, f19, f18
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x11)
feq.s x15, f19, f15
csrrs x20, fflags, x0
fle.d x18, f14, f20
csrrs x13, fflags, x0
sltiu x14, x15, -1747
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x20, x15, 810
bclr x20, x16, x14
addi x18, x18, -822
divuw x17, x19, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x18
xor x16, x16, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x18
bclri x14, x15, 63
slliw x15, x20, 18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x19, x14
binvi x18, x14, 53
li x20, -5025419692669476054
csrrs x13, dscratch1, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x18, 25
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
bclr x17, x19, x19
mulw x15, x20, x19
c.andi x13, 19
fmadd.s f19, f16, f17, f20, rup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
max x17, x15, x15
c.sub x15, x13
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 5(x12)
csrrs x20, fflags, x0
or x16, x19, x19
div x13, x17, x20
slti x19, x15, 1929
fmadd.d f15, f20, f13, f19, rtz
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x20, fflags, x0
c.subw x14, x13
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x19
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x19, f17, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1627693337 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x11)
li x8, 2415919040
amoand.d.aq x14, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x17
fsgnjx.s f13, f15, f20
csrrs x15, fflags, x0
fdiv.s f17, f17, f14, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
clzw x17, x18
fcvt.d.s f20, f20
csrrs x13, fflags, x0
mulh x17, x19, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x14, x13
fcvt.l.d x15, f17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x13, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x19, x20, x14
fclass.s x15, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x19, x19, 24
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x15, x14, x19
bset x14, x14, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
li x12, 2415919038
amoxor.d.rl x14, x13, (x12)
li x11, 2415919041
amominu.d.aq x16, x14, (x11)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x17, x18, 1791
c.addiw x13, 16
fcvt.s.lu f16, x20, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x17, fflags, x0
c.addiw x15, 15
li x8, 2415919051
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x17, (x8)
cpopw x16, x14
sh1add x19, x20, x18
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f16, f18, f20, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f15, f17
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x18, (x8)
fle.s x20, f14, f13
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x8)
lui x20, 884736
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 8(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919063
sw x14, 10(x8)
fcvt.d.w f13, x19
csrrs x19, fflags, x0
lui x18, 466944
c.li x13, 6
slti x20, x13, -494
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x14, dyn
csrrs x16, fflags, x0
mulw x15, x16, x19
max x17, x15, x17
fmax.s f17, f17, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919034
c.ld x14, 16(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x20, -210
fleq.s x16, f15, f14
csrrs x15, fflags, x0
fnmsub.d f14, f16, f14, f13, rup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x17
xor x17, x16, x15
rem x13, x18, x14
fsgnjn.d f19, f13, f18
csrrs x17, fflags, x0
sll x20, x20, x19
fdiv.d f17, f14, f14, rtz
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x19, fflags, x0
c.or x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rne
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fminm.s f16, f20, f16
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x17, x17
sh1add.uw x16, x14, x16
cpop x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltu x17, x14, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x19, (x9)
ctz x15, x15
fclass.d x17, f18
csrrs x17, fflags, x0
feq.s x15, f16, f18
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x15, 28
fmadd.d f15, f18, f20, f15, dyn
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7887079951288249642 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -8904229937025498597 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add x19, x13, x13
li x8, 2415919070
amomin.w.rl x19, x19, (x8)
c.ebreak
li x2, 2415919062
c.ldsp x18, 16(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f13, f20, f15, f20, rdn
csrrs x15, fflags, x0
c.ebreak
mulhu x14, x20, x16
sh2add.uw x20, x13, x19
fcvt.lu.d x17, f20, rmm
csrrs x18, fflags, x0
srli x20, x16, 36
feq.d x14, f16, f13
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x20, (x9)
li x10, 2415919048
amominu.w.aq x20, x16, (x10)
li x8, 2415919072
amoand.d.aqrl x17, x13, (x8)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 23
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x19, x20, x15
fmaxm.d f15, f16, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f15, f17, f13, dyn
csrrs x20, fflags, x0
fmul.s f20, f13, f14, rdn
csrrs x20, fflags, x0
c.srli x15, 42
sraiw x17, x17, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli.uw x15, x18, 2
li x8, 2415919039
amoor.w x14, x20, (x8)
divu x15, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
bclri x19, x17, 8
c.addi x18, 15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
fmin.d f20, f20, f16
csrrs x14, fflags, x0
and x14, x18, x20
sh1add x16, x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x15, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
sh2add.uw x15, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919071
amomax.w.aqrl x13, x20, (x8)
bexti x15, x16, 47
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919050
amoor.w.aq x19, x13, (x8)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 45
li x8, 2415919072
amomax.w x19, x20, (x8)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 12(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x20
fle.s x19, f20, f19
csrrs x16, fflags, x0
fcvt.s.l f18, x19, dyn
csrrs x17, fflags, x0
divu x18, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x18, (x10)
slliw x13, x17, 14
fltq.d x16, f17, f13
csrrs x13, fflags, x0
li x10, 2415919039
c.sw x15, 12(x10)
fmadd.d f14, f20, f17, f17, rdn
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x20, x20, x19
li x8, 2415919038
fld f18, 4(x8)
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x13, 60
c.mv x13, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x17, x16
csrrci x13, mtval2, 26
fmv.x.d x16, f15
csrrs x14, fflags, x0
c.nop
fminm.d f17, f19, f18
csrrs x15, fflags, x0
c.lui x17, 0xffff2
li x11, 2415919055
amomin.w.aq x20, x18, (x11)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 11(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -11
srliw x20, x13, 23
divu x13, x17, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x18
slli x13, x13, 5
fltq.d x17, f16, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rup
csrrs x13, fflags, x0
li x20, 4
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, frm, x20
max x13, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f15, f20, f15
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f15, f16, f15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
min x18, x14, x20
remu x20, x20, x16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 12(x8)
li x2, 2415919063
c.sdsp x13, 0(sp)
froundnx.s f15, f18, dyn
csrrs x17, fflags, x0
li x11, 2415919038
ld x20, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x16, instret, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4000908504 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2027849341 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x8, 2415919038
amominu.d.aq x15, x13, (x8)
fmv.d.x f13, x14
csrrs x15, fflags, x0
fle.s x20, f19, f19
csrrs x15, fflags, x0
add.uw x16, x18, x15
fnmadd.d f18, f13, f13, f16, rup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x20
fcvt.s.w f14, x14, rmm
csrrs x18, fflags, x0
c.srai x14, 43
li x10, 2415919069
amoor.w.rl x18, x16, (x10)
fmaxm.d f13, f14, f16
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2218999292655597625 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f13, f19, f20
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x14
fmin.s f13, f18, f13
csrrs x20, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, 4
fmul.d f14, f19, f13, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x14, (x12)
fmax.s f19, f16, f17
csrrs x19, fflags, x0
li x10, 2415919072
amoswap.w.aq x16, x15, (x10)
divu x13, x18, x14
fltq.d x18, f20, f17
csrrs x17, fflags, x0
li x2, 2415919048
c.lwsp x17, 0(sp)
maxu x20, x15, x14
fcvt.d.s f17, f13
csrrs x15, fflags, x0
c.slli x17, 49
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x14, 997
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
fence.i
remu x19, x17, x15
bclr x20, x14, x16
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
mulw x17, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
and x16, x19, x13
li x8, 2415919069
amomaxu.d.rl x18, x20, (x8)
min x17, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x20, x18, x15
fsub.s f15, f13, f17, rup
csrrs x17, fflags, x0
sraw x13, x18, x19
fence.tso
fminm.d f19, f20, f15
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1295
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 12(x12)
csrrs x20, fflags, x0
fcvt.w.s x15, f14, dyn
csrrs x20, fflags, x0
li x10, 2415919051
amoxor.w.aq x18, x13, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x20
fmsub.d f19, f17, f16, f15, rne
csrrs x20, fflags, x0
fli.s f13, -1.0
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bclr x15, x19, x14
fsgnjn.s f17, f16, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 38
li x11, 2415919037
fld f17, 7(x11)
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x12)
fence.i
fcvt.l.s x14, f19, rtz
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x13, x13, 386
max x17, x16, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x19, f16, f16
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x8)
xor x17, x20, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x20, x18, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
lui x19, 45056
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1078
fmax.s f16, f20, f20
csrrs x20, fflags, x0
fcvt.s.w f17, x13, rdn
csrrs x15, fflags, x0
fcvt.s.l f18, x13, rne
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x13, x14, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rup
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
fcvt.s.w f19, x19, rdn
csrrs x19, fflags, x0
mulh x14, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence ow, iow
ori x19, x16, 1918
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x16, x19
li x12, 2415919034
amominu.d.aq x13, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.h x19, x20
sra x17, x13, x16
li x8, 2415919062
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x8)
c.subw x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f16, f18
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
mul x17, x13, x15
sll x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srlw x16, x16, x20
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033
c.sw x15, 8(x12)
li x8, 2415919058
amomin.d x19, x16, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x14, x15, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
clz x18, x14
fence.i
fcvt.s.l f20, x18, dyn
csrrs x20, fflags, x0
c.sub x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f14, f13, rmm
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 0(x9)
fence.i
li x11, 2415919071
amomax.d.aq x15, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x13
fmul.s f18, f14, f18, rmm
csrrs x14, fflags, x0
addi x13, x19, -1350
li x12, 2415919067
c.sw x13, 12(x12)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
fence ir, i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x17, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x17, -1728
fcvt.lu.d x13, f13, rdn
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 9(x10)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x16, x13, 1439
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x14, (x12)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x8)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 16(x11)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x16, x13, 22
slt x15, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
clzw x16, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
froundnx.d f15, f17, dyn
csrrs x17, fflags, x0
srl x19, x15, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x16, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x16, x20, x20
maxu x18, x19, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x14, x19, x14
sh3add x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919043
li x15, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x14, x15, -1535
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x19, (x9)
li x8, 2415919065
amoswap.w.rl x19, x15, (x8)
sh3add.uw x17, x20, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x17, x15
fnmsub.d f14, f14, f19, f13, rtz
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 9
li x9, 2415919052
lw x19, 6(x9)
or x13, x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x17, 2014
fadd.d f20, f20, f14, rmm
csrrs x15, fflags, x0
sh1add x16, x17, x19
ctz x20, x15
lui x15, 294912
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 10(x10)
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x20, 0xfffef
slli x16, x13, 11
sh3add x20, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
max x19, x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -27
fsgnj.d f16, f16, f16
csrrs x13, fflags, x0
divu x15, x14, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x19, -147
mul x15, x16, x15
fence.tso
li x17, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x13, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x15, x16
c.xor x14, x15
sllw x15, x17, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x13, x17
li x9, 2415919044
flw f13, 9(x9)
csrrs x20, fflags, x0
sh3add.uw x13, x20, x18
bclr x14, x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 4
li x11, 2415919045
amoand.w.aq x18, x16, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x14, x16
li x10, 2415919042
lh x14, 8(x10)
fence.i
clz x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f18, x20
csrrs x14, fflags, x0
sext.b x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 5
sh2add.uw x13, x16, x16
fltq.s x13, f17, f14
csrrs x15, fflags, x0
li x11, 2415919045
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x15, (x11)
min x19, x14, x14
li x2, 2415919036
c.lwsp x16, 16(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f17, rtz
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x13
fsgnj.d f15, f20, f20
csrrs x19, fflags, x0
feq.s x18, f18, f19
csrrs x17, fflags, x0
fleq.s x17, f20, f17
csrrs x15, fflags, x0
remu x14, x14, x15
li x9, 2415919041
amoadd.w.rl x14, x16, (x9)
fsgnjx.s f15, f19, f19
csrrs x19, fflags, x0
fmax.s f18, f14, f14
csrrs x19, fflags, x0
fmin.d f17, f19, f19
csrrs x19, fflags, x0
add.uw x19, x15, x13
li x8, 2415919047
sb x20, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x15, f14, f14
csrrs x15, fflags, x0
li x18, 21
csrrc x19, mcause, x18
fltq.d x14, f15, f17
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f20, f18, f14
csrrs x15, fflags, x0
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x15, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x14, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x18
fence rw, r
srlw x18, x16, x13
li x10, 2415919043
amoor.w.rl x14, x15, (x10)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x18, (x12)
li x9, 2415919048
c.lw x13, 0(x9)
fmin.s f13, f13, f13
csrrs x16, fflags, x0
li x8, 2415919072
fsd f14, 5(x8)
csrrs x19, fflags, x0
fsgnj.s f16, f14, f13
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x17, (x12)
li x15, -9009064182084298273
csrrc x18, time, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
fleq.d x18, f20, f17
csrrs x15, fflags, x0
fmsub.s f18, f13, f16, f15, rdn
csrrs x19, fflags, x0
srai x13, x16, 45
fcvt.l.d x16, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919071
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x17, (x10)
froundnx.s f14, f16, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x17
divw x18, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
or x14, x14, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
fnmadd.d f17, f19, f14, f15, rup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f18, rtz
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 13(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x20, x20
feq.d x13, f14, f20
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x19, (x10)
fround.d f14, f18, dyn
csrrs x16, fflags, x0
fmaxm.s f13, f14, f19
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x11)
li x10, 2415919049
lwu x19, 11(x10)
fmax.d f14, f20, f15
csrrs x14, fflags, x0
c.sub x14, x13
fadd.s f18, f14, f20, rdn
csrrs x14, fflags, x0
fleq.s x20, f14, f16
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 591
c.lui x17, 0x5
fence.tso
rem x20, x17, x13
mul x20, x14, x16
sub x18, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 30
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x13, x16, x19
li x10, 2415919062
amoand.d.aqrl x14, x16, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x18, x18
fltq.s x15, f13, f13
csrrs x16, fflags, x0
fcvt.wu.s x18, f13, rdn
csrrs x15, fflags, x0
srliw x19, x15, 10
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x18, (x11)
addiw x16, x20, 1891
li x20, -8248587841924872259
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, instret, x20
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x14
sltu x14, x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x19, (x9)
fence.tso
fli.d f14, 0x1.0p-8
csrrs x15, fflags, x0
li x9, 2415919039
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x19, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1287
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x15, (x8)
mulh x16, x16, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 53
fnmsub.d f15, f19, f13, f14, rup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 54
fnmadd.s f14, f15, f19, f16, rtz
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x16, (x9)
li x11, 2415919062
amoadd.d x17, x16, (x11)
feq.d x15, f19, f19
csrrs x19, fflags, x0
slt x15, x19, x16
xor x15, x14, x19
mulw x13, x15, x15
li x18, 15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, fcsr, x18
fcvt.d.l f19, x18, rdn
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
divu x20, x20, x15
fmaxm.s f14, f14, f14
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x15, x20
fle.s x14, f13, f20
csrrs x15, fflags, x0
addw x15, x15, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x13, x15, x20
c.slli x20, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
minu x15, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 15
fmadd.s f17, f15, f13, f20, dyn
csrrs x16, fflags, x0
li x11, 2415919032
flw f20, 0(x11)
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
fclass.s x14, f13
csrrs x15, fflags, x0
li x12, 2415919045
amoadd.d x19, x18, (x12)
li x10, 2415919042
lbu x14, 12(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x17
fence orw, iow
fcvt.l.d x15, f20, rmm
csrrs x14, fflags, x0
fmul.s f19, f18, f13, rdn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
fmaxm.d f16, f19, f13
csrrs x13, fflags, x0
fnmsub.s f18, f18, f15, f16, rne
csrrs x19, fflags, x0
srlw x17, x14, x19
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x16, x18, x15
fnmadd.s f13, f18, f14, f16, rne
csrrs x15, fflags, x0
cpopw x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f18, inf
csrrs x13, fflags, x0
li x9, 2415919066
amoswap.w.aq x19, x18, (x9)
fence.i
fsub.d f14, f20, f14, rmm
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x18, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence.tso
fsqrt.d f20, f18, rtz
csrrs x15, fflags, x0
fence.tso
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 10(x9)
csrrs x16, fflags, x0
c.subw x13, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x13
fcvt.d.wu f19, x20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x17, f18, f18
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x16, x15, (x9)
fcvt.wu.d x14, f17, rup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x17
remuw x18, x17, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x20
slli.uw x18, x18, 37
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
c.addi x14, 5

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